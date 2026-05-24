import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qodwa/app/custom_route.dart';
import 'package:qodwa/components/theme_mode_background.dart';
import 'package:qodwa/components/home_screen_card.dart';
import 'package:qodwa/providers/all_persons_providers.dart';
import 'package:qodwa/screens/browsing_screen.dart';
import 'package:qodwa/screens/saved_videos.dart';
import 'package:qodwa/values/constants.dart';
import 'package:qodwa/values/screen_dimensions.dart';
import '../components/drawer_content.dart';
import 'package:flutter_floating_bottom_bar/flutter_floating_bottom_bar.dart';

class HomeScreen extends ConsumerWidget {
  HomeScreen({super.key});

  static String id = "Home Screen";
  final _drawerController = AdvancedDrawerController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final themeMode = ref.watch(themeModeProvider);
    return Directionality(
        textDirection: TextDirection.rtl,
        child: AdvancedDrawer(
          backdrop: ThemeModeBackground(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          controller: _drawerController,
          animationCurve: Curves.easeInOut,
          animationDuration: Duration(
            milliseconds: 350,
          ),
          animateChildDecoration: true,
          rtlOpening: true,
          disabledGestures: false,
          childDecoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 1.0,
              ),
            ],
            borderRadius: BorderRadius.all(
              Radius.circular(
                15,
              ),
            ),
          ),
          drawer: DrawerContent(),
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: _handleMenuButton,
                icon: ValueListenableBuilder<AdvancedDrawerValue>(
                  valueListenable: _drawerController,
                  builder: (_, value, __) {
                    return AnimatedSwitcher(
                      duration: Duration(
                        milliseconds: 100,
                      ),
                      child: Icon(
                        value.visible ? Icons.clear : Icons.menu,
                        key: ValueKey<bool>(value.visible),
                      ),
                    );
                  },
                ),
              ),
            ),
            body: BottomBar(
              child: Container(
                height: 56,
                width: screenWidth(context) * 0.7,
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? kDarkPrimaryColor
                      : kLightPrimaryColor,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.black.withValues(alpha: 0.3)
                          : kLightPrimaryColor.withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(Icons.star_rounded,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white54
                              : Colors.white.withValues(alpha: 0.7)),
                      onPressed: () {
                        Navigator.push(
                          context,
                          FadePageRoute(
                            page: SavedVideosScreen(),
                          ),
                        );
                      },
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: Theme.of(context).brightness == Brightness.dark ? 0.2 : 0.25),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(Icons.home_rounded,
                            color: Colors.white),
                        onPressed: () {},
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.more_horiz_rounded,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white54
                              : Colors.white.withValues(alpha: 0.7)),
                      onPressed: _handleMenuButton,
                    ),
                  ],
                ),
              ),
              body: ThemeModeBackground(
                child: SizedBox(
                  width: double.infinity,
                  child: CustomScrollView(slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: screenHeight(context) * 0.05),
                          Hero(
                            tag: 'app_logo',
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: 250,
                              ),
                              child: Image.asset(
                                'assets/images/logo.png',
                                width: screenWidth(context) * .5,
                              ),
                            ),
                          ),
                          SizedBox(height: screenHeight(context) * 0.05),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 20,
                            runSpacing: 20,
                            children: [
                              HomeScreenCard(
                                text: 'صحابة',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    FadePageRoute(
                                      page: BrowsingScreen(
                                        title: "من الصحابة",
                                        malesProvider: ref.read(sa7abaProvider),
                                        femalesProvider:
                                            ref.read(sa7abiatProvider),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              HomeScreenCard(
                                text: 'تابعين',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    FadePageRoute(
                                      page: BrowsingScreen(
                                        title: "من التابعين",
                                        malesProvider:
                                            ref.read(tab3eenProvider),
                                        femalesProvider:
                                            ref.read(tabe3atProvider),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ]),
                ),
              ),
            ),
          ),
        ));
  }

  void _handleMenuButton() {
    _drawerController.showDrawer();
  }
}
