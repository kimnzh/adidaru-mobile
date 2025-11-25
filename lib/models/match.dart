// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

List<MatchEntry> welcomeFromJson(String str) =>
    List<MatchEntry>.from(json.decode(str).map((x) => MatchEntry.fromJson(x)));

String welcomeToJson(List<MatchEntry> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class MatchEntry {
  String id;
  String name;

  MatchEntry({required this.id, required this.name});

  factory MatchEntry.fromJson(Map<String, dynamic> json) =>
      MatchEntry(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
