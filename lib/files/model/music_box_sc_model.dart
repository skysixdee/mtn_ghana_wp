import 'dart:convert';

// To parse this JSON data, do
//
//     final musicBoxScModel = musicBoxScModelFromJson(jsonString);

MusicBoxScModel musicBoxScModelFromJson(String str) =>
    MusicBoxScModel.fromJson(json.decode(str));

String musicBoxScModelToJson(MusicBoxScModel data) =>
    json.encode(data.toJson());

class MusicBoxScModel {
  String? respCode;
  String? message;
  DateTime? respTime;
  List<MusicBoxList>? musicBoxList;

  MusicBoxScModel({
    this.respCode,
    this.message,
    this.respTime,
    this.musicBoxList,
  });

  factory MusicBoxScModel.fromJson(Map<String, dynamic> json) =>
      MusicBoxScModel(
        respCode: "${json["respCode"]}",
        message: json["message"],
        respTime:
            json["respTime"] == null ? null : DateTime.parse(json["respTime"]),
        musicBoxList: json["musicBoxList"] == null
            ? []
            : List<MusicBoxList>.from(
                json["musicBoxList"]!.map((x) => MusicBoxList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "respCode": respCode,
        "message": message,
        "respTime": respTime?.toIso8601String(),
        "musicBoxList": musicBoxList == null
            ? []
            : List<dynamic>.from(musicBoxList!.map((x) => x.toJson())),
      };
}

class MusicBoxList {
  String? musicBoxId;
  String? musicBoxName;
  String? contentName;
  String? contentId;
  String? musicBoxIdpreviewImageUrl;

  MusicBoxList({
    this.musicBoxId,
    this.musicBoxName,
    this.contentName,
    this.contentId,
    this.musicBoxIdpreviewImageUrl,
  });

  factory MusicBoxList.fromJson(Map<String, dynamic> json) => MusicBoxList(
        musicBoxId: json["musicBoxId"] ?? json["musicboxId"],
        musicBoxName: json["musicBoxName"] ?? json["musicboxName"],
        contentName: json["contentName"],
        contentId: json["contentId"],
        musicBoxIdpreviewImageUrl: json["musicBoxIdpreviewImageUrl"] ??
            json["musicBoxpreviewImageUrl"],
      );

  Map<String, dynamic> toJson() => {
        "musicBoxId": musicBoxId,
        "musicBoxName": musicBoxName,
        "contentName": contentName,
        "contentId": contentId,
        "musicBoxIdpreviewImageUrl": musicBoxIdpreviewImageUrl,
      };
}

/*
MusicBoxScModel musicBoxModelScFromJson(String str) =>
    MusicBoxScModel.fromJson(json.decode(str));

String musicBoxModelScToJson(MusicBoxScModel data) =>
    json.encode(data.toJson());

class MusicBoxScModel {
  int? respCode;
  String? message;
  List<TuneInfo>? tonelist;

  MusicBoxScModel({
    this.respCode,
    this.message,
    this.tonelist,
  });

  factory MusicBoxScModel.fromJson(Map<String, dynamic> json) => MusicBoxScModel(
        respCode: json["respCode"],
        message: json["message"],
        tonelist: json["tonelist"] == null
            ? []
            : List<TuneInfo>.from(
                json["tonelist"].map((x) => TuneInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "respCode": respCode,
        "message": message,
        "tonelist":
            tonelist?.map((x) => x.toJson()).toList() ?? [],
      };
}
*/
