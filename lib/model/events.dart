import 'package:cloud_firestore/cloud_firestore.dart';

/// data class
class Events {
  /// 1- Collection Name
  static const String collectionName = 'Events';

  /// 2- Attributes
  String eventId;
  int categoryId;
  String title;
  String description;
  String eventImage;
  String darkEventImage;
  String eventCategory;
  DateTime eventDate;
  String eventTime;
  List<String> usersFavorite;

  /// 3- Constructor
  Events({
    this.eventId = '',
    required this.categoryId,
    required this.title,
    required this.description,
    required this.eventImage,
    required this.darkEventImage,
    required this.eventCategory,
    required this.eventDate,
    required this.eventTime,
    this.usersFavorite = const [],
  });

  /// 4- json => object
  Events.fromJson(Map<String, dynamic> json)
    : this(
        eventId: json['eventId'],
        categoryId: json['categoryId'],
        title: json['title'],
        description: json['description'],
        eventImage: json['eventImage'],
        darkEventImage: json['darkEventImage'],
        eventCategory: json['eventCategory'],
        eventDate: (json['eventDate'] as Timestamp).toDate(),
        eventTime: json['eventTime'],
        usersFavorite:
            (json['usersFavorite']?.map<String>((e) {
              return e.toString();
            }).toList()) ??
            [],
      );

  /// 5- object => json
  Map<String, dynamic> toJson() {
    return {
      'eventId': eventId,
      'categoryId': categoryId,
      'title': title,
      'description': description,
      'eventImage': eventImage,
      'darkEventImage': darkEventImage,
      'eventCategory': eventCategory,
      'eventDate': eventDate,
      'eventTime': eventTime,
      'usersFavorite': usersFavorite,
    };
  }
}
