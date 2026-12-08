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
import 'package:evently/ui/common/widget/leading_container.dart';
import 'package:evently/ui/screens/add_event/widgets/custom_date_time_widget.dart';
import 'package:evently/ui/screens/home/tabs/widgets/category_item.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EditEventScreen extends StatefulWidget {
  final Events event;

  const EditEventScreen({super.key, required this.event});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  final List<CategoryData> categoriesList = CategoryData.getCategories();

  int selectedIndex = 0;

  DateTime? selectedDate;
  String formatDate = '';

  TimeOfDay? selectedTime;
  String formatTime = '';

  late TextEditingController titleController;
  late TextEditingController descriptionController;

  late AppLanguageProvider languageProvider;
  late AppThemeProvider themeProvider;

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    // Initialize controllers with old event data
    titleController = TextEditingController(text: widget.event.title);

    descriptionController = TextEditingController(
      text: widget.event.description,
    );

    // Initialize date
    selectedDate = widget.event.eventDate;

    formatDate = DateFormat('dd/MM/yyyy').format(selectedDate!);

    // Initialize time
    selectedTime = _parseEventTime(widget.event.eventTime);
    formatTime = widget.event.eventTime;

    // Select old category
    selectedIndex = categoriesList.indexWhere(
      (category) => category.id == widget.event.categoryId,
    );

    if (selectedIndex == -1) {
      selectedIndex = 0;
    }
  }

  TimeOfDay _parseEventTime(String time) {
    try {
      final parsedTime = DateFormat.jm().parse(time);
      return TimeOfDay.fromDateTime(parsedTime);
    } catch (e) {
      return TimeOfDay.now();
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = context.width;
    double height = context.height;

    themeProvider = Provider.of<AppThemeProvider>(context);
    languageProvider = Provider.of<AppLanguageProvider>(context);

    var local = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: LeadingContainer(),
        title: Text(
          'Edit event',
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
                // Event image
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

                // Categories
                SizedBox(
                  height: height * 0.06,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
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

                // Title
                Text(
                  local!.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),

                CustomTextField(
                  controller: titleController,
                  hintText: local.event_title,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter Event Title';
                    }
                    return null;
                  },
                ),

                // Description
                Text(
                  local.description,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),

                CustomTextField(
                  controller: descriptionController,
                  hintText: local.event_description,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  maxLines: 6,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter Event Description';
                    }
                    return null;
                  },
                ),

                // Date
                CustomDateTimeWidget(
                  icon: Icons.date_range_outlined,
                  eventDateOrTime: local.event_date,
                  chooseDateOrTime: formatDate,
                  onPressed: chooseDate,
                ),

                // Time
                CustomDateTimeWidget(
                  icon: Icons.timer_outlined,
                  eventDateOrTime: local.event_time,
                  chooseDateOrTime: formatTime,
                  onPressed: chooseTime,
                ),

                // Update button
                CustomElevatedButton(
                  onPressed: updateEvent,
                  verticalPadding: height * 0.01,
                  child: Text('Update event', style: AppStyles.medium20White),
                ),

                SizedBox(height: height * 0.014),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void updateEvent() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (selectedDate == null || selectedTime == null) {
      DialogUtils.showMessage(
        context: context,
        message: 'Please select event date and time',
        title: 'Error',
        posActionName: 'OK',
      );
      return;
    }

    Events updatedEvent = Events(
      eventId: widget.event.eventId,
      categoryId: categoriesList[selectedIndex].id,
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      eventImage: categoriesList[selectedIndex].getCategoryImage(false),
      darkEventImage: categoriesList[selectedIndex].getCategoryImage(true),
      eventCategory: categoriesList[selectedIndex].getCategoryName(
        languageProvider.appLanguage,
      ),
      eventDate: selectedDate!,
      eventTime: selectedTime!.format(context),
      usersFavorite: widget.event.usersFavorite,
    );

    try {
      DialogUtils.showLoading(
        context: context,
        loadingMessage: 'Update Event Loading...',
      );

      await FirebaseUtils.getEventsCollection()
          .doc(widget.event.eventId)
          .update(updatedEvent.toJson());

      if (!mounted) return;

      DialogUtils.hideLoading(context: context);

      DialogUtils.showMessage(
        context: context,
        message: 'Event updated successfully',
        posActionName: 'OK',
        onPosAction: () {
          Navigator.pop(context); // Close message dialog
          Navigator.pop(context, updatedEvent); // Return updated event
        },
      );
    } catch (e) {
      if (!mounted) return;

      DialogUtils.hideLoading(context: context);

      DialogUtils.showMessage(
        context: context,
        message: e.toString(),
        title: 'Error',
        posActionName: 'OK',
      );
    }
  }

  void chooseDate() async {
    DateTime now = DateTime.now();

    var chooseDate = await showDatePicker(
      context: context,
      locale: Locale(languageProvider.appLanguage),
      initialDate: selectedDate!,
      firstDate: selectedDate!.isBefore(now) ? selectedDate! : now,
      lastDate: now.add(const Duration(days: 365)),
    );

    if (chooseDate != null) {
      setState(() {
        selectedDate = chooseDate;

        formatDate = DateFormat(
          'dd/MM/yyyy',
          languageProvider.appLanguage,
        ).format(selectedDate!);
      });
    }
  }

  void chooseTime() async {
    var chooseTime = await showTimePicker(
      context: context,
      initialTime: selectedTime!,
    );

    if (chooseTime != null) {
      setState(() {
        selectedTime = chooseTime;
        formatTime = selectedTime!.format(context);
      });
    }
  }
}
