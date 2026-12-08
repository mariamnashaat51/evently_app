import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/model/events.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/ui/common/widget/custom_text_field.dart';
import 'package:evently/ui/screens/home/tabs/widgets/event_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteTab extends StatelessWidget {
  FavoriteTab({super.key});

  late UserProvider userProvider;

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    userProvider = Provider.of<UserProvider>(context);
    return Column(
      spacing: height * 0.02,
      children: [
        CustomTextField(
          hintText: AppLocalizations.of(context)!.search_event,
          hintStyle: Theme.of(context).textTheme.bodyLarge,
          radius: 16,
          suffixIcon: Icon(
            Icons.search,
            size: 24,
            color: Theme.of(context).primaryColor,
          ),
        ),
        Expanded(
          child: StreamBuilder(
            stream: getFavoriteStream(),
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
                  return Center(child: Text("No Favorite Event..."));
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
        ),
      ],
    );
  }

  Stream<List<Events>> getFavoriteStream() {
    var eventCollection = FirebaseUtils.getEventsCollection();
    String userId = userProvider.currentUser!.id;
    Stream<QuerySnapshot<Events>>? stream = eventCollection
        .where('usersFavorite', arrayContains: userId)
        .snapshots();

    return stream.map((event) {
      return event.docs.map((e) => e.data()).toList();
    });
  }
}
