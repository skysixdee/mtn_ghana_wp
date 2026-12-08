import 'package:mtn_ghana_wp/files/api_calls/get_music_box_category_api.dart';
import 'package:mtn_ghana_wp/files/api_calls/get_music_box_content_api.dart';
import 'package:mtn_ghana_wp/files/model/music_box_content_model.dart';
import 'package:mtn_ghana_wp/files/model/music_box_mw_model.dart';
import 'package:mtn_ghana_wp/files/model/music_box_sc_model.dart';
import 'package:mtn_ghana_wp/files/model/tune_info.dart';
import 'package:mtn_ghana_wp/files/reusable_widgets/print_custom.dart';
import 'package:get/get.dart';

class MusicBoxController extends GetxController {
  RxInt selectedTab = 0.obs;

  RxBool isLoadingContent = false.obs;
  List<TuneInfo> musicBoxContentList = [];

  RxBool isLoadingGold = false.obs;
  RxBool isLoadingSilver = false.obs;
  RxBool isLoadingBronze = false.obs;

  RxList<MusicBoxList> goldMusicBoxContentList = <MusicBoxList>[].obs;
  RxList<MusicBoxList> silverMusicBoxContentList = <MusicBoxList>[].obs;
  RxList<MusicBoxList> bronzeMusicBoxContentList = <MusicBoxList>[].obs;

  bool _goldLoaded = false;
  bool _silverLoaded = false;
  bool _bronzeLoaded = false;

  @override
  void onInit() {
    super.onInit();
    customPrint("MusicBoxController onInit");
    getCategoryMusicBox();
  }

  getCategoryMusicBox() {
    _getGoldMusicBoxContent();
    _getSilverMusicBoxContent();
    _getBronzeMusicBoxContent();
  }

  getMusicBoxContent(String id) async {
    isLoadingContent.value = true;
    try {
      MusicBoxContentModel model = await getMusicBoxContentApi(id);
      musicBoxContentList = model.responseMap?.tonelist ?? [];
    } catch (e) {
      customPrint("getMusicBoxContent error: $e");
    } finally {
      isLoadingContent.value = false;
    }
  }

  _getGoldMusicBoxContent() async {
    if (_goldLoaded || isLoadingGold.value) return;

    isLoadingGold.value = true;
    // placeholders so Skeletonizer has something to draw
    goldMusicBoxContentList.assignAll(List.generate(5, (_) => MusicBoxList()));
    try {
      MusicBoxScModel model =
          await getMusicBoxCategroyApi(pageNo: 0, category: "GOLD");
      goldMusicBoxContentList.assignAll(model.musicBoxList ?? []);
      _goldLoaded = true;
    } catch (e) {
      customPrint("gold music box error: $e");
      goldMusicBoxContentList.clear();
    } finally {
      isLoadingGold.value = false;
    }
  }

  _getSilverMusicBoxContent() async {
    if (_silverLoaded || isLoadingSilver.value) return;

    isLoadingSilver.value = true;
    silverMusicBoxContentList
        .assignAll(List.generate(5, (_) => MusicBoxList()));
    try {
      MusicBoxScModel model =
          await getMusicBoxCategroyApi(pageNo: 0, category: "SILVER");
      silverMusicBoxContentList.assignAll(model.musicBoxList ?? []);
      _silverLoaded = true;
    } catch (e) {
      customPrint("silver music box error: $e");
      silverMusicBoxContentList.clear();
    } finally {
      isLoadingSilver.value = false;
    }
  }

  _getBronzeMusicBoxContent() async {
    if (_bronzeLoaded || isLoadingBronze.value) return;

    isLoadingBronze.value = true;
    bronzeMusicBoxContentList
        .assignAll(List.generate(5, (_) => MusicBoxList()));
    try {
      MusicBoxScModel model =
          await getMusicBoxCategroyApi(pageNo: 0, category: "BRONZE");
      bronzeMusicBoxContentList.assignAll(model.musicBoxList ?? []);
      _bronzeLoaded = true;
    } catch (e) {
      customPrint("bronze music box error: $e");
      bronzeMusicBoxContentList.clear();
    } finally {
      isLoadingBronze.value = false;
    }
  }

  /// Only (re)triggers a load for the tab (e.g. retry after a failure).
  /// The screen reads the lists directly, so nothing is copied here.
  onTabSelection(int index) {
    if (index == 1) {
      _getSilverMusicBoxContent();
    } else if (index == 2) {
      _getBronzeMusicBoxContent();
    } else {
      _getGoldMusicBoxContent();
    }
  }
}
