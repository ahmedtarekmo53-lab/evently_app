import 'package:easy_localization/easy_localization.dart';
import 'package:evently_app/core/Image_app.dart';
import 'package:evently_app/core/StringApp.dart';
import 'package:evently_app/core/app_provider.dart';
import 'package:evently_app/core/style_app.dart';
import 'package:evently_app/screens/onbording_screen/onboredingScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LocalizeScreen extends StatelessWidget {
  static const String routeName = '/localize';

  const LocalizeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppProvider>(context);
    bool isArabic = context.locale == const Locale('ar', 'EG');
    bool isEnglish = context.locale == const Locale('en', 'US');
    bool isDarkMode = provider.isDarkMode();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Image.asset(ImageApp.logo, height: 40),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: Image.asset(ImageApp.creative, fit: BoxFit.contain)),
            const SizedBox(height: 20),
            Text(
              "onboardTitle".tr(),
              style: StyleApp.titleStyleLocalize.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "onboardText".tr(),
              style: StyleApp.descriptionStyleLocalize.copyWith(
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 30),
            _buildSelectionRow(
              context,
              title: "lung".tr(),
              options: [
                _buildOption(
                  context,
                  label: StringApp.en,
                  isSelected: isEnglish,
                  onTap: () => context.setLocale(const Locale('en', 'US')),
                ),
                _buildOption(
                  context,
                  label: StringApp.ar,
                  isSelected: isArabic,
                  onTap: () => context.setLocale(const Locale('ar', 'EG')),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildSelectionRow(
              context,
              title: "theme".tr(),
              options: [
                _buildIconOption(
                  context,
                  icon: ImageApp.lightMode,
                  isSelected: !isDarkMode,
                  onTap: () => provider.changeTheme(ThemeMode.light),
                ),
                _buildIconOption(
                  context,
                  icon: ImageApp.darkMode,
                  isSelected: isDarkMode,
                  onTap: () => provider.changeTheme(ThemeMode.dark),
                ),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, OnboardingScreen.routeName);
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Theme.of(context).colorScheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "letsGo".tr(),
                style: StyleApp.titleStyleLocalize.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionRow(BuildContext context, {required String title, required List<Widget> options}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: StyleApp.titleStyleLocalize.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 20,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: options.expand((widget) => [widget, const SizedBox(width: 8)]).toList()..removeLast(),
        ),
      ],
    );
  }

  Widget _buildOption(BuildContext context, {required String label, required bool isSelected, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
          border: Border.all(color: Theme.of(context).colorScheme.primary),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: StyleApp.titleStyleLocalize.copyWith(
            color: isSelected ? Colors.white : Theme.of(context).colorScheme.primary,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildIconOption(BuildContext context, {required String icon, required bool isSelected, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
          border: Border.all(color: Theme.of(context).colorScheme.primary),
          borderRadius: BorderRadius.circular(10),
        ),
        child: ImageIcon(
          AssetImage(icon),
          color: isSelected ? Colors.white : Theme.of(context).colorScheme.primary,
          size: 24,
        ),
      ),
    );
  }
}
