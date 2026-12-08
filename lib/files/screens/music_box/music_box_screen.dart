import 'package:mtn_ghana_wp/files/controllers/music_box_controller.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/buttons/generic_button.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/custom_scroll_view/generic_scroll_view.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/get_navigation_view.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/music_box_card.dart';
import 'package:mtn_ghana_wp/files/utility/colors.dart';
import 'package:mtn_ghana_wp/files/utility/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MusicBoxScreen extends StatelessWidget {
  MusicBoxScreen({super.key});
  final MusicBoxController con = Get.find();

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, si) {
        return newMusicBox(si);
      },
    );
  }

  Widget newMusicBox(SizingInformation si) {
    return Column(
      children: [
        getNavigationView(musicBoxStr),
        const SizedBox(height: 4),
        musicBoxTab(si),
        Expanded(child: musicBoxTabContent(si)),
      ],
    );
  }

  Widget musicBoxTab(SizingInformation si) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: si.isMobile ? 15 : 50),
      child: Obx(
        () => Row(
          spacing: si.isMobile ? 10 : 20,
          children: [
            Expanded(
              child: GenericButton(
                radius: 4,
                fontSize: si.isMobile ? 13 : 14,
                bgColor: con.selectedTab.value == 0 ? yellow : white,
                title: goldStr,
                borderColor: con.selectedTab.value == 0 ? transparent : grey,
                onTap: () {
                  con.selectedTab.value = 0;
                  con.onTabSelection(0);
                },
              ),
            ),
            Expanded(
              child: GenericButton(
                title: silverStr,
                radius: 4,
                fontSize: si.isMobile ? 13 : 14,
                borderColor: con.selectedTab.value == 1 ? transparent : grey,
                bgColor: con.selectedTab.value == 1 ? yellow : white,
                onTap: () {
                  con.selectedTab.value = 1;
                  con.onTabSelection(1);
                },
              ),
            ),
            Expanded(
              child: GenericButton(
                title: bronzeStr,
                radius: 4,
                fontSize: si.isMobile ? 13 : 14,
                borderColor: con.selectedTab.value == 2 ? transparent : grey,
                bgColor: con.selectedTab.value == 2 ? yellow : white,
                onTap: () {
                  con.selectedTab.value = 2;
                  con.onTabSelection(2);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget musicBoxTabContent(SizingInformation si) {
    return Obx(() {
      final tab = con.selectedTab.value;
      final list = tab == 1
          ? con.silverMusicBoxContentList
          : (tab == 2
              ? con.bronzeMusicBoxContentList
              : con.goldMusicBoxContentList);
      final isLoading = tab == 1
          ? con.isLoadingSilver.value
          : (tab == 2 ? con.isLoadingBronze.value : con.isLoadingGold.value);

      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.1),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        // Key must be on the DIRECT child of AnimatedSwitcher
        child: Skeletonizer(
          key: ValueKey<int>(tab),
          enabled: isLoading,
          child: GenericScrollView(
            physics: const NeverScrollableScrollPhysics(),
            onlyGrid: si.isMobile,
            itemCount: list.length,
            builder: (p0) {
              return MusicBoxCard(
                info: list[p0],
                index: p0,
              );
            },
          ),
        ),
      );
    });
  }
}
