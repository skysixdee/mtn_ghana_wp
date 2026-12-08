import 'package:mtn_ghana_wp/files/enums/fonts.dart';
import 'package:mtn_ghana_wp/files/model/music_box_sc_model.dart';
import 'package:mtn_ghana_wp/files/model/tune_info.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/buttons/buy_button.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/buttons/generic_button.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/custom_image.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/custom_text.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/is_dark_theme.dart';
import 'package:mtn_ghana_wp/files/router/route_name.dart';
import 'package:mtn_ghana_wp/files/screens/home_screen/widget/home_banner_view/home_banner_view.dart';
import 'package:mtn_ghana_wp/files/utility/colors.dart';
import 'package:mtn_ghana_wp/files/utility/images.dart';
import 'package:mtn_ghana_wp/files/utility/strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mtn_ghana_wp/main.dart';

class MusicBoxCard extends StatelessWidget {
  const MusicBoxCard(
      {super.key,
      required this.info,
      this.rightButton,
      this.leftButton,
      this.width,
      this.isMyMusicBox = false,
      required this.index});
  final int index;
  final MusicBoxList info;
  final Widget? rightButton;
  final Widget? leftButton;
  final bool isMyMusicBox;
  final double? width;
  @override
  Widget build(BuildContext context) {
    String imageName = "";
    try {
      imageName = (info.musicBoxName ?? '').replaceAll(RegExp(r'\s+'), '');
    } catch (e) {
      print("error in music box card = $e");
      //return Container();
    }

    return InkWell(
      onTap: () {
        print("Music bix tapped");
        context.goNamed(
            isMyMusicBox ? myMusicBoxContentRoute : musicBoxContentRoute,
            queryParameters: {
              'id': info.musicBoxId,
              'boxName': info.musicBoxName,
              'boxImage': info.musicBoxIdpreviewImageUrl
            });
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Container(
          width: width ?? 240,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: isDarkTheme(context) ? blackD : white,
              boxShadow: [
                BoxShadow(
                    color: isDarkTheme(context) ? darkGrey : lightGrey,
                    blurRadius: 3,
                    spreadRadius: 1)
              ]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              musicBoxImage(context),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      title: info.musicBoxName ?? '',
                      fontName: FontName.bold,
                      maxLine: 1,
                      fontSize: 16,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          height: 36,
                          child: InkWell(
                            hoverColor: Colors.transparent,
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () {
                              print(
                                  "info.musicBoxName == ${info.musicBoxName}");
                              context.goNamed(
                                  isMyMusicBox
                                      ? myMusicBoxContentRoute
                                      : musicBoxContentRoute,
                                  queryParameters: {
                                    'id': info.musicBoxId,
                                    'boxName': info.musicBoxName,
                                    'boxImage': info.musicBoxIdpreviewImageUrl
                                  }
                                  //});
                                  // queryParameters: {
                                  //   'id': info.musicBoxId,
                                  //   'boxName': info.musicBoxName,
                                  //   'boxImage': info.musicBoxIdpreviewImageUrl
                                  // },
                                  );
                              print("view all tune in music box");
                            },
                            child: leftButton ??
                                OutlinedButton.icon(
                                  onPressed: null,
                                  label: Icon(
                                    Icons.visibility_outlined,
                                    color: appCont.isDarkTheme.value
                                        ? whiteD
                                        : black,
                                  ),
                                  // CustomText(
                                  //   isSelectable: false,
                                  //   maxLine: 1,
                                  //   title: previewStr,
                                  //   fontName: FontName.bold,
                                  //   //si.isMobile ? FontName.bold:FontName.regular :
                                  //   //fontName: FontName.bold,
                                  // ),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 0),
                                    side: BorderSide(
                                        color: isDarkTheme(context)
                                            ? whiteD
                                            : black),
                                    foregroundColor: black,
                                  ),
                                ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Flexible(
                          child: SizedBox(
                            height: 36,
                            //width: 80,
                            child: rightButton ??
                                // GenericButton(
                                //   title: "Buy",
                                //   onTap: () {
                                //     print("implemnt buy music box here ");
                                //   },
                                // )
                                buyButton(
                                    TuneInfo(
                                        localImgName:
                                            'assets/music_box_pngs/$imageName.png',
                                        toneId: info.musicBoxId,
                                        toneName: info.musicBoxName,
                                        toneIdpreviewImageUrl:
                                            info.musicBoxIdpreviewImageUrl,
                                        previewImageUrl:
                                            info.musicBoxIdpreviewImageUrl),
                                    isMusicBox: true,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 0, vertical: 0)),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Expanded musicBoxImage(BuildContext context) {
    String imageName =
        (info.musicBoxName ?? '').replaceAll(RegExp(r'\s+'), '').toLowerCase();
    return Expanded(
        child: Container(
            //color: isDarkTheme(context) ? blackD : transparent,
            child: customImage(
                gredientColor:
                    isDarkTheme(context) ? gredientColor : transparent,
                imageName: 'assets/music_box_pngs/$imageName.png',
                url: info.musicBoxIdpreviewImageUrl)));
  }
}
