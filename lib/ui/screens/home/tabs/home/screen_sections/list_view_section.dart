import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/model/events.dart';
import 'package:evently/providers/home_tab_provider.dart';
import 'package:evently/ui/screens/home/tabs/widgets/event_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListViewSection extends StatelessWidget {
  ListViewSection({super.key});

  final List<Events> eventsList = [];

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    HomeTabProvider homeTabProvider = Provider.of<HomeTabProvider>(context);

    return Expanded(
      child: StreamBuilder(
        stream: getEventsStream(homeTabProvider.tabIndex),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else {
            var eventsList = snapshot.data ?? [];
            if (eventsList.isEmpty) {
              return Center(child: Text("No Event..."));
            }
            return ListView.separated(
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    // TODO: Navigator Event details screen
                    Navigator.of(context).pushNamed(
                      AppRoutes.eventDetailsRouteName,
                      arguments: eventsList[index],
                    );
                  },
                  child: EventItem(event: eventsList[index]),
                );
              },
              separatorBuilder: (context, index) =>
                  SizedBox(height: height * 0.01),
              itemCount: eventsList.length,
            );
          }
        },
      ),
    );
  }

  // Future<void> getEvents0ld() async {
  //   try {
  //     var collection = FirebaseUtils.getEventsCollection();
  //     var data = await collection.get();
  //     for (var event in data.docs) {
  //       eventsList.add(event.data());
  //     }
  //     // setState(() {);
  //   } catch (e) {
  //     // DialogUtils.showMessage(context: context, message: e.toString());
  //   }
  // }

  Future<List<Events>> getEvents(int categoryId) async {
    eventsList.clear();
    var collection = FirebaseUtils.getEventsCollection();
    QuerySnapshot<Events>? data;
    if (categoryId == 0) {
      data = await collection.get();
    } else {
      data = await collection.where('categoryId', isEqualTo: categoryId).get();
    }
    data = await collection.where('categoryId', isEqualTo: categoryId).get();
    for (var event in data.docs) {
      eventsList.add(event.data());
    }
    return eventsList;
  }

  Stream<List<Events>> getEventsStream(int categoryId) {
    var eventCollection = FirebaseUtils.getEventsCollection();
    Stream<QuerySnapshot<Events>>? stream;
    if (categoryId == 0) {
      stream = eventCollection.snapshots();
    } else {
      stream = eventCollection
          .where('categoryId', isEqualTo: categoryId)
          .snapshots();
    }
    return stream.map((event) {
      return event.docs.map((e) => e.data()).toList();
    });
  }
}
/**/

/*FutureBuilder(

        future: getEvents(homeTabProvider.tabIndex),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else {
            var eventsList = snapshot.data ?? [];
            if (eventsList.isEmpty) {
              return Center(child: Text("No Event..."));
            }
            return ListView.separated(
              itemBuilder: (context, index) {
                return EventItem(event: eventsList[index]);
              },
              separatorBuilder: (context, index) =>
                  SizedBox(height: height * 0.01),
              itemCount: eventsList.length,
            );
          }
        },
      )*/
