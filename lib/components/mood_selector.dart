import "package:flutter/material.dart";

class MoodItem {
  final String emotion;
  final Color color;

  const MoodItem({
    required this.emotion,
    required this.color,
  });
}

class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  // declare the List of MoodItems
  final List<MoodItem> _moods = const [
    MoodItem(emotion: "happy", color: Colors.greenAccent),
    MoodItem(color: Colors.blueAccent, emotion: "Sad"),
  ];

  // the index of the currently selected mood, null when nothing is picked
  int? _selectedIndex;

  void _selectMood(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _clearMood() {
    setState(() {
      _selectedIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          "How are you feeling?",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: List.generate(_moods.length, (int index) {
            final MoodItem mood = _moods[index];
            final bool isSelected = _selectedIndex == index;

            return GestureDetector(
              onTap: () => {_selectMood(index)},
              child: ChoiceChip(
                label: Text(mood.emotion),
                selected: isSelected,

                labelStyle: TextStyle(
                  color: isSelected ? Colors.black : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w900,
                ),
                side: BorderSide(
                  color: isSelected ? mood.color : Colors.grey,
                  width: isSelected ? 2.0 : 1.0,
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 20),
        if (_selectedIndex != null) ...[
          TextButton(
            onPressed: _clearMood,
            child: const Text("Clear selection"),
          ),
        ] else
          const Text(
            "Tap a mood to select it",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
      ],
    );
  }
}
