import 'package:evently/core/app_utils.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/model/events.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventItem extends StatelessWidget {
  final Events event;
  late UserProvider userProvider;

  EventItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);
    userProvider = Provider.of<UserProvider>(context);
    bool isFavorite = event.usersFavorite.contains(
      userProvider.currentUser!.id,
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor, width: 2),
        image: DecorationImage(
          image: AssetImage(
            event.eventImage,
            // themeProvider.isDark
            //     ? AppAssets.darkBirthDay
            //     : AppAssets.lightBirthDay,
          ),
          fit: BoxFit.cover,
        ),
      ),
      height: height * 0.26,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.01,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.01,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).highlightColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).dividerColor,
                width: 2,
              ),
            ),
            child: Text(
              DateFormat("MMM dd, yyyy").format(event.eventDate),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),

          Container(
            margin: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.01,
            ),
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            decoration: BoxDecoration(
              color: Theme.of(context).highlightColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).dividerColor,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    event.title,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                Text(event.usersFavorite.length.toString()),
                IconButton(
                  onPressed: () {
                    // TODO: add to favorite
                    toggleFavorite(event);
                  },
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_outline,
                    size: 24,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void toggleFavorite(Events event) async {
    // FirebaseAuth.instance.currentUser!.uid;
    var eventCollection = FirebaseUtils.getEventsCollection();
    String userId = userProvider.currentUser!.id;
    if (event.usersFavorite.contains(userId)) {
      event.usersFavorite.remove(userId);
    } else {
      event.usersFavorite.add(userId);
    }

    await eventCollection.doc(event.eventId).update(event.toJson());
  }
}
