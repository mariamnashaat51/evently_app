import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_styles.dart';
import 'package:evently/core/app_utils.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/model/category_data.dart';
import 'package:evently/model/events.dart';
import 'package:evently/providers/app_language_provider.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/ui/common/widget/custom_elevated_button.dart';
import 'package:evently/ui/common/widget/custom_text_field.dart';
import 'package:evently/ui/common/widget/dialog_utils.dart';
import 'package:evently/ui/screens/add_event/widgets/custom_date_time_widget.dart';
import 'package:evently/ui/screens/home/tabs/widgets/category_item.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final List<CategoryData> categoriesList = CategoryData.getCategories();
  int selectedIndex = 0;
  DateTime? selectedDate;

  String formatDate = '';
  TimeOfDay? selectedTime;

  String formatTime = '';
  String title = '';
  String description = '';
  late AppLanguageProvider languageProvider;
  late AppThemeProvider themeProvider;

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;
    themeProvider = Provider.of<AppThemeProvider>(context);
    languageProvider = Provider.of<AppLanguageProvider>(context);
    var local = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: EdgeInsetsDirectional.only(
            start: width * 0.04,
            top: height * 0.01,
            bottom: height * 0.01,
          ),
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).highlightColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              side: BorderSide(color: Theme.of(context).dividerColor, width: 2),
            ),
            icon: Icon(
              Icons.arrow_back_ios_outlined,
              size: 24,
              color: themeProvider.isDark
                  ? AppColors.whiteColor
                  : AppColors.mainLightColor,
            ),
          ),
        ),
        title: Text(
          local!.add_event,
          style: Theme.of(context).textTheme.titleSmall,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.012,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: height * 0.02,
              children: [
                Container(
                  height: height * 0.25,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      width: 2,
                      color: Theme.of(context).dividerColor,
                    ),
                    image: DecorationImage(
                      image: AssetImage(
                        categoriesList[selectedIndex].getCategoryImage(
                          themeProvider.isDark,
                        ),
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(
                  height: height * 0.06,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          selectedIndex = index;
                          setState(() {});
                        },
                        child: CategoryItem(
                          isSelected: selectedIndex == index,
                          categoryData: categoriesList[index],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        SizedBox(width: width * 0.02),
                    itemCount: categoriesList.length,
                  ),
                ),
                Text(
                  local.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                CustomTextField(
                  hintText: local.event_title,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  onChanged: (text) {
                    title = text;
                  },
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter Event Title';
                    }
                    return null;
                  },
                ),
                Text(
                  local.description,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                CustomTextField(
                  hintText: local.event_description,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  maxLines: 6,
                  onChanged: (text) {
                    description = text;
                  },
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter Event Description';
                    }
                    return null;
                  },
                ),
                CustomDateTimeWidget(
                  icon: Icons.date_range_outlined,
                  eventDateOrTime: local.event_date,
                  chooseDateOrTime: selectedDate == null
                      ? local.choose_date
                      : formatDate,
                  onPressed: chooseDate,
                ),
                CustomDateTimeWidget(
                  icon: Icons.timer_outlined,
                  eventDateOrTime: local.event_time,
                  chooseDateOrTime: selectedTime == null
                      ? local.choose_time
                      : formatTime,
                  onPressed: chooseTime,
                ),
                CustomElevatedButton(
                  onPressed: addEvent,
                  verticalPadding: height * 0.01,
                  child: Text(local.add_event, style: AppStyles.medium20White),
                ),
                SizedBox(height: height * 0.014),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void addEvent() async {
    if (formKey.currentState!.validate() == true) {
      // TODO: add Event to database
      Events event = Events(
        categoryId: categoriesList[selectedIndex].id,
        title: title,
        description: description,
        eventImage: categoriesList[selectedIndex].getCategoryImage(
          themeProvider.isDark,
        ),
        eventCategory: categoriesList[selectedIndex].getCategoryName(
          languageProvider.appLanguage,
        ),
        eventDate: selectedDate!,
        eventTime: selectedTime!.format(context),
      );
      try {
        DialogUtils.showLoading(
          context: context,
          loadingMessage: 'Add Event Loading...',
        );
        var eventCollection = FirebaseUtils.getEventsCollection();
        var doc = eventCollection.doc();
        event.eventId = doc.id;
        await doc.set(event);

        // await eventCollection.doc().set(event);
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(
          context: context,
          message: 'Event added',
          posActionName: 'OK',
        );
      } catch (e) {
        DialogUtils.showMessage(context: context, message: e.toString());
        DialogUtils.showMessage(
          context: context,
          message: e.toString(),
          title: 'Error',
          posActionName: 'OK',
        );
      }
    }
  }

  void chooseDate() async {
    var chooseDate = await showDatePicker(
      context: context,
      locale: Locale(languageProvider.appLanguage),
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (chooseDate != null) {
      selectedDate = chooseDate;
    }
    formatDate = DateFormat(
      'dd/MM/yyyy',
      languageProvider.appLanguage,
    ).format(selectedDate!);
    setState(() {});
  }

  void chooseTime() async {
    var chooseTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (chooseTime != null) {
      selectedTime = chooseTime;
    }
    formatTime = selectedTime!.format(context);
    setState(() {});
  }
}
