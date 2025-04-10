import 'package:flutter/material.dart';

class SearchBarWithChips extends StatelessWidget {
  final String label;
  final TextEditingController textCtrl;
  final List<String> chipList;
  final VoidCallback onAdd;

  const SearchBarWithChips({
    Key? key,
    required this.label,
    required this.textCtrl,
    required this.chipList,
    required this.onAdd,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: textCtrl,
                decoration: InputDecoration(
                  hintText: 'Search or type $label...',
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: onAdd,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF15415F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: chipList.map((val) {
            return ActionChip(
              label: Text(val),
              onPressed: () {
                textCtrl.text = val;
              },
              backgroundColor: const Color(0xFFE0E0E0),
              labelStyle: const TextStyle(color: Colors.black),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
} 