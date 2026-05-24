import 'package:flutter/material.dart';
import 'package:qodwa/classes/persons.dart';
import 'package:qodwa/components/browsing_screen_body.dart';
import 'package:qodwa/components/custom_text.dart';
import 'package:qodwa/components/filter_card.dart';
import 'package:qodwa/components/headers_custom_text.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/providers/base_person_provider.dart';
import 'package:qodwa/values/constants.dart';
import 'package:qodwa/screens/home_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Displays a browsable list of persons with a male/female toggle.
///
/// - [malesProvider]  → queries the males table (e.g. Sa7aba)
/// - [femalesProvider] → queries the females table (e.g. Sa7abiat)
///
/// Males are fetched eagerly on init.
/// Females are fetched lazily the first time the females tab is tapped.
class BrowsingScreen extends StatefulWidget {
  const BrowsingScreen({
    super.key,
    required this.title,
    required this.malesProvider,
    required this.femalesProvider,
  });

  static String id = 'Browsing Screen';
  final String title;
  final BasePersonProvider malesProvider;
  final BasePersonProvider femalesProvider;

  @override
  State<BrowsingScreen> createState() => _BrowsingScreenState();
}

class _BrowsingScreenState extends State<BrowsingScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _isSearching = false;
  bool _isMaleSelected = true;

  // ── lifecycle ──────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    widget.malesProvider.addListener(_rebuild);
    widget.femalesProvider.addListener(_rebuild);
    // Eagerly load males; females load lazily when the tab is tapped.
    widget.malesProvider.fetchIfNeeded();
  }

  @override
  void dispose() {
    widget.malesProvider.removeListener(_rebuild);
    widget.femalesProvider.removeListener(_rebuild);
    _searchController.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  // ── tab switching ──────────────────────────────────────────────────────────

  void _selectMales() {
    setState(() => _isMaleSelected = true);
    widget.malesProvider.fetchIfNeeded();
  }

  void _selectFemales() {
    setState(() => _isMaleSelected = false);
    // Lazy-load from Sa7abiat only when the females tab is first selected.
    widget.femalesProvider.fetchIfNeeded();
  }

  // ── build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final activeProvider =
        _isMaleSelected ? widget.malesProvider : widget.femalesProvider;

    final List<Person> displayList = activeProvider.persons
        .where(
          (p) =>
              p.nickname.toLowerCase().contains(_searchQuery) ||
              p.name.toLowerCase().contains(_searchQuery),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
                (route) => false);
          },
        ),
        centerTitle: true,
        title: HeadersCustomText(text: widget.title, fontSize: 35),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios),
            onPressed: () => Navigator.pop(context),
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              activeProvider.refresh();
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: 8.0,
              horizontal: 16.0,
            ),
            child:
                _isSearching ? _buildSearchField() : _buildSearchPlaceholder(),
          ),
        ),
      ),
      body: ThemeModeBackground(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: CustomScrollView(
              slivers: [
                FilterCard(
                  isMaleSelected: _isMaleSelected,
                  screenContent: widget.title,
                  selectMalesFunction: _selectMales,
                  selectFemalesFunction: _selectFemales,
                ),
                if (activeProvider.isLoading)
                  Skeletonizer.sliver(
                    enabled: true,
                    child: BrowsingScreenBody(
                      list: List.generate(
                        6,
                        (index) => Person(
                          id: index,
                          name: 'اسم تجريبي',
                          nickname: 'لقب تجريبي',
                          lineage: '',
                          looks: '',
                          name_ui: '',
                          sons: '',
                          death: '',
                          stories: {},
                          resources: {},
                          videos: {},
                        ),
                      ),
                    ),
                  )
                else if (activeProvider.persons.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: CustomText(
                        text: 'تأكد من إتصال الإنترنت',
                        color: Colors.white,
                      ),
                    ),
                  )
                else
                  BrowsingScreenBody(list: displayList),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── search widgets ─────────────────────────────────────────────────────────

  Widget _buildSearchField() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: TextField(
        controller: _searchController,
        autofocus: true,
        onChanged: (value) =>
            setState(() => _searchQuery = value.trim().toLowerCase()),
        decoration: InputDecoration(
          hintText: '... ابحث هنا',
          fillColor: Colors.white10,
          filled: true,
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: kLightPrimaryColor),
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.white),
            borderRadius: BorderRadius.circular(12),
          ),
          prefixIcon: Icon(Icons.search, color: kLightPrimaryColor),
          suffixIcon: IconButton(
            icon: Icon(Icons.close, color: kLightPrimaryColor),
            onPressed: () => setState(() {
              _searchController.clear();
              _searchQuery = '';
              _isSearching = false;
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchPlaceholder() {
    return InkWell(
      onTap: () => setState(() => _isSearching = true),
      child: Container(
        width: 150,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search, color: kLightPrimaryColor),
            const SizedBox(width: 10),
            Text(
              '... ابحث هنا',
              style: TextStyle(color: kLightPrimaryColor),
            ),
          ],
        ),
      ),
    );
  }
}
