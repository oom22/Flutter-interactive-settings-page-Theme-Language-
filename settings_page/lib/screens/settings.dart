import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:language_picker/language_picker.dart';
import 'package:language_picker/languages.dart';
import 'package:easy_localization/easy_localization.dart';

class Settings extends StatefulWidget {
  const Settings({super.key, required this.isDarkMode, required this.onToggle});

  final bool isDarkMode;
  final ValueChanged<bool> onToggle;

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  List<Language> _supportedLangs = [Languages.english, Languages.arabic];
  late Language _selectedLanguage;
  bool _initDone = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initDone) return;
    final code = context.locale.languageCode.toLowerCase();
    _selectedLanguage = code == 'ar' ? Languages.arabic : Languages.english;
    _initDone = true;
  }

  Widget _buildDropdownItem(Language language) {
    final label =
        language.isoCode.toLowerCase() == 'ar' ? tr('lang.ar') : tr('lang.en');
    return Row(
      children: [const SizedBox(width: 8), Flexible(child: Text(label))],
    );
  }

  Future<void> _onLanguagePicked(Language language) async {
    final code = language.isoCode.toLowerCase();
    await context.setLocale(Locale(code));
    setState(() => _selectedLanguage = language);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('settings.title'), style: const TextStyle(fontSize: 45)),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(
              CupertinoIcons.person_fill,
              color: Colors.grey,
              size: 120,
            ),
            title: Text(
              "Jim Kein",
              style: Theme.of(context).textTheme.displayMedium,
            ),
            subtitle: const Text("+8 902 21 00 00"),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
          ),
          const SizedBox(height: 80),

          ListTile(
            leading: const Icon(
              CupertinoIcons.moon_circle_fill,
              color: Color.fromARGB(255, 124, 32, 253),
              size: 40,
            ),
            title: Text(
              tr('settings.dark_mode'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            trailing: Switch.adaptive(
              value: widget.isDarkMode,
              onChanged: widget.onToggle,
            ),
          ),

          ListTile(
            leading: const Icon(
              CupertinoIcons.bell_circle_fill,
              color: Color.fromARGB(255, 245, 111, 103),
              size: 40,
            ),
            title: Text(
              tr('settings.notifications'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
          ),

          ListTile(
            leading: const Icon(
              CupertinoIcons.lock_circle_fill,
              color: Color.fromARGB(255, 243, 187, 64),
              size: 40,
            ),
            title: Text(
              tr('settings.privacy'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
          ),

          ListTile(
            leading: const Icon(
              CupertinoIcons.shield_fill,
              color: Color.fromARGB(255, 28, 187, 210),
              size: 40,
            ),
            title: Text(
              tr('settings.security'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
          ),

          ListTile(
            leading: const Icon(
              CupertinoIcons.gear_solid,
              color: Color.fromARGB(255, 111, 204, 114),
              size: 40,
            ),
            title: Text(
              tr('settings.main'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
          ),

          ListTile(
            leading: const Icon(
              CupertinoIcons.paintbrush_fill,
              color: Color.fromARGB(255, 117, 24, 235),
              size: 40,
            ),
            title: Text(
              tr('settings.appearance'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
          ),

          ListTile(
            leading: const Icon(
              Icons.language_sharp,
              color: Color.fromARGB(255, 243, 187, 64),
              size: 40,
            ),
            title: Text(
              tr('settings.language'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: LanguagePickerDropdown(
                languages: _supportedLangs,
                initialValue: _selectedLanguage,
                itemBuilder: _buildDropdownItem,
                onValuePicked: _onLanguagePicked,
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
          ),

          ListTile(
            leading: const Icon(
              CupertinoIcons.chat_bubble_fill,
              color: Color.fromARGB(255, 239, 142, 137),
              size: 40,
            ),
            title: Text(
              tr('settings.ask_question'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
          ),

          ListTile(
            leading: const Icon(
              CupertinoIcons.book_circle_fill,
              color: Color.fromARGB(255, 28, 187, 210),
              size: 40,
            ),
            title: Text(
              tr('settings.faq'),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
          ),
        ],
      ),
    );
  }
}
