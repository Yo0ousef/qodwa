import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qodwaa/features/persons/domain/entities/person.dart';
import 'package:qodwaa/features/persons/presentation/widgets/browsing_screen_body.dart';
import 'package:qodwaa/core/widgets/custom_text.dart';
import 'package:qodwaa/features/persons/presentation/widgets/filter_card.dart';
import 'package:qodwaa/core/widgets/headers_custom_text.dart';
import 'package:qodwaa/core/widgets/theme_mode_background.dart';
import 'package:qodwaa/features/persons/presentation/cubit/persons_cubit.dart';
import 'package:qodwaa/core/theme/app_colors.dart';
import 'package:qodwaa/features/home/presentation/screens/home_screen.dart';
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
    required this.malesCubit,
    required this.femalesCubit,
  });

  static String id = 'Browsing Screen';
  final String title;
  final PersonCategoryCubit malesCubit;
  final PersonCategoryCubit femalesCubit;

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
    // Eagerly load males; females load lazily when the tab is tapped.
    widget.malesCubit.fetchIfNeeded();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ── tab switching ──────────────────────────────────────────────────────────

  void _selectMales() {
    setState(() => _isMaleSelected = true);
    widget.malesCubit.fetchIfNeeded();
  }

  void _selectFemales() {
    setState(() => _isMaleSelected = false);
    // Lazy-load from Sa7abiat only when the females tab is first selected.
    widget.femalesCubit.fetchIfNeeded();
  }

  // ── build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final activeCubit = _isMaleSelected ? widget.malesCubit : widget.femalesCubit;

    return BlocBuilder<PersonCategoryCubit, PersonsState>(
      bloc: activeCubit,
      builder: (context, state) {
        final List<Person> displayList = state.persons
            .where(
              (p) =>
                  p.nickname.contains(_searchQuery) ||
                  p.name.contains(_searchQuery),
            )
            .toList();

        return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        surfaceTintColor: Colors.transparent,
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
        title: HeadersCustomText(text: widget.title, fontSize: 24),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios),
            onPressed: () => Navigator.pop(context),
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              activeCubit.refresh();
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
                _isSearching ? buildSearchField() : buildSearchPlaceholder(),
          ),
        ),
      ),
      body: SafeArea(
        child: ThemeModeBackground(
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
                  if (state is PersonsLoading)
                    Skeletonizer.sliver(
                      enabled: true,
                      effect: ShimmerEffect(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                      ),
                      child: BrowsingScreenBody(
                        list: List.generate(
                          6,
                          (index) => Person(
                            id: index,
                            name: 'اسم تجريبي',
                            nickname: 'لقب تجريبي',
                            lineage: '',
                            looks: '',
                            nameUi: '',
                            sons: '',
                            death: '',
                            stories: {},
                            resources: {},
                            videos: {},
                          ),
                        ),
                      ),
                    )
                  else if (state is PersonsError && state.persons.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: CustomText(
                          text: "خطأ في تحميل البيانات , حاول مره أخري",
                          color: Colors.red.shade400,
                        ),
                      ),
                    )
                  else if (state.persons.isEmpty)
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
      ),
    );
      },
    );
  }

  // ── search widgets ─────────────────────────────────────────────────────────

  Widget buildSearchField() {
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

  Widget buildSearchPlaceholder() {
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
