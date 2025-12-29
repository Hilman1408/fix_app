import 'package:flutter/material.dart';
import '../constant/theme.dart';
import '../data/models/word_verse.dart' as wordverse;
import '../modules/settings/controllers/settings_controller.dart';

class InteractiveVerseWidget extends StatefulWidget {
  final wordverse.WordVerse verse;
  final SettingsController settingsController;

  const InteractiveVerseWidget({
    super.key,
    required this.verse,
    required this.settingsController,
  });

  @override
  State<InteractiveVerseWidget> createState() => _InteractiveVerseWidgetState();
}

class _InteractiveVerseWidgetState extends State<InteractiveVerseWidget> {
  int? hoveredWordIndex;
  int? selectedWordIndex;

  String getArabicText() {
    switch (widget.settingsController.indexSelectedStyle) {
      case 0:
        return widget.verse.text?.textUthmani ?? "";
      case 1:
        return widget.verse.text?.textUthmaniSimple ?? "";
      case 2:
        return widget.verse.text?.textImlaei ?? "";
      case 3:
        return widget.verse.text?.textImlaeiSimple ?? "";
      case 4:
        return widget.verse.text?.textIndopak ?? "";
      default:
        return widget.verse.text?.textUthmani ?? "";
    }
  }

  String getWordText(wordverse.Words word) {
    switch (widget.settingsController.indexSelectedStyle) {
      case 0:
        return word.textUthmani ?? "";
      case 1:
        return word.textUthmaniSimple ?? "";
      case 2:
        return word.textImlaei ?? "";
      case 3:
        return word.textImlaeiSimple ?? "";
      case 4:
        return word.textIndopak ?? "";
      default:
        return word.textUthmani ?? "";
    }
  }

  void showWordTranslation(wordverse.Words word) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  getWordText(word),
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: appGreenDark,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                if (word.transliteration != null)
                  Text(
                    word.transliteration!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: appGreenLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    word.wordTranslations?.text ?? "Tidak ada terjemahan",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appGreen,
                    foregroundColor: appWhite,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text("Tutup"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.verse.words == null || widget.verse.words!.isEmpty) {
      // Fallback jika tidak ada data kata-kata
      return Text(
        getArabicText(),
        style: const TextStyle(
          fontSize: 30,
        ),
        textAlign: TextAlign.right,
      );
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Wrap(
        alignment: WrapAlignment.end,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 2,
        runSpacing: 2,
        children: widget.verse.words!.asMap().entries.map((entry) {
          int index = entry.key;
          wordverse.Words word = entry.value;
          String wordText = getWordText(word);
          // Jika wordText kosong, gunakan fallback dari text property lain atau spasi
          if (wordText.isEmpty) {
            wordText = word.textUthmani ?? word.textUthmaniSimple ?? word.textImlaei ?? word.textImlaeiSimple ?? word.textIndopak ?? " ";
          }
          
          bool isHovered = hoveredWordIndex == index;
          bool isSelected = selectedWordIndex == index;

          return InkWell(
            key: ValueKey('word_${word.id}_${word.number}_$index'),
            onTap: () {
              setState(() {
                selectedWordIndex = index;
              });
              showWordTranslation(word);
            },
            onTapDown: (_) {
              setState(() {
                hoveredWordIndex = index;
              });
            },
            onTapCancel: () {
              setState(() {
                hoveredWordIndex = null;
              });
            },
            borderRadius: BorderRadius.circular(8),
            child: MouseRegion(
              onEnter: (_) {
                setState(() {
                  hoveredWordIndex = index;
                });
              },
              onExit: (_) {
                setState(() {
                  hoveredWordIndex = null;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(
                  horizontal: isHovered || isSelected ? 8 : 2,
                  vertical: isHovered || isSelected ? 6 : 2,
                ),
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: isHovered || isSelected
                      ? appGreen
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  wordText,
                  style: TextStyle(
                    fontSize: 30,
                    color: isHovered || isSelected
                        ? appWhite
                        : Colors.black,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

