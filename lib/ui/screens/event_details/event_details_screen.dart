import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_routes.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/model/events.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/ui/common/widget/dialog_utils.dart';
import 'package:evently/ui/common/widget/leading_container.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late Events event;
  bool isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!isInitialized) {
      event = ModalRoute.of(context)!.settings.arguments as Events;
      isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;

    AppThemeProvider themeProvider = Provider.of<AppThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        leading: LeadingContainer(),
        title: Text(
          'Event details',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        actions: [
          // Edit Button
          Container(
            margin: EdgeInsetsDirectional.only(
              start: width * 0.04,
              top: height * 0.01,
              bottom: height * 0.01,
            ),
            child: IconButton(
              onPressed: () async {
                final result = await Navigator.of(context)
                    .pushNamed(AppRoutes.editEventRouteName, arguments: event);

                if (!mounted) return;

                if (result is Events) {
                  setState(() {
                    event = result;
                  });
                }
              },

              style: IconButton.styleFrom(
                backgroundColor: Theme.of(context).highlightColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                side: BorderSide(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),

              icon: Icon(
                Icons.edit,
                size: 24,
                color: themeProvider.isDark
                    ? AppColors.whiteColor
                    : AppColors.mainLightColor,
              ),
            ),
          ),

          // Delete Button
          Container(
            margin: EdgeInsetsDirectional.only(
              top: height * 0.01,
              bottom: height * 0.01,
            ),
            child: IconButton(
              onPressed: () {
                deleteEvent(context, event);
              },

              style: IconButton.styleFrom(
                backgroundColor: Theme.of(context).highlightColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                side: BorderSide(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),

              icon: Icon(
                Icons.delete_outline_outlined,
                size: 24,
                color: AppColors.redColor,
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),

        child: Column(
          spacing: height * 0.02,
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            // Event Image
            Container(
              height: height * 0.25,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
                image: DecorationImage(
                  image: AssetImage(
                    themeProvider.isDark
                        ? event.darkEventImage
                        : event.eventImage,
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Event Title
            Text(
              event.title,
              style: Theme.of(context).textTheme.headlineMedium!
                  .copyWith(fontWeight: FontWeight.w500, fontSize: 18),
            ),

            // Event Date And Time
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),

              padding: EdgeInsets.symmetric(
                horizontal: width * 0.04,
                vertical: height * 0.02,
              ),

              child: Row(
                spacing: width * 0.02,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).highlightColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Theme.of(context).dividerColor,
                        width: 2,
                      ),
                    ),

                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.02,
                      vertical: height * 0.01,
                    ),

                    child: Icon(
                      Icons.date_range_outlined,
                      size: 24,
                      color: Theme.of(context).dividerColor,
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(DateFormat('dd MMMM').format(event.eventDate)),

                      Text(
                        event.eventTime,
                        style: Theme.of(context).textTheme.headlineMedium!
                            .copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Description Title
            Text(
              'Description',
              style: Theme.of(context).textTheme.headlineMedium!
                  .copyWith(fontWeight: FontWeight.w500, fontSize: 18),
            ),

            // Event Description
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),

              padding: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.02,
              ),

              child: Text(
                event.description,
                style: Theme.of(context).textTheme.headlineMedium!
                    .copyWith(fontWeight: FontWeight.w400, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Delete Event
  Future<void> deleteEvent(BuildContext context, Events event) async {
    bool? confirmDelete = await showDialog<bool>(
      context: context,

      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkBgColor,

        title: Text(
          'Delete Event',
          style: TextStyle(color: AppColors.redColor),
        ),

        content: Text(
          'Are you sure you want to delete this event?',
          style: TextStyle(color: AppColors.whiteColor),
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: Text(
              'Cancel',
              style: TextStyle(color: AppColors.greenColor),
            ),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: Text('Delete', style: TextStyle(color: AppColors.redColor)),
          ),
        ],
      ),
    );

    if (confirmDelete != true || !context.mounted) return;

    try {
      DialogUtils.showLoading(
        context: context,
        loadingMessage: 'Deleting Event...',
      );

      var eventCollection = FirebaseUtils.getEventsCollection();

      await eventCollection.doc(event.eventId).delete();

      if (!context.mounted) return;

      DialogUtils.hideLoading(context: context);

      Navigator.pop(context);
    } catch (e) {
      if (!context.mounted) return;

      DialogUtils.hideLoading(context: context);

      DialogUtils.showMessage(
        context: context,
        message: e.toString(),
        title: 'Error',
        posActionName: 'OK',
      );
    }
  }
}
