import 'package:flutter/material.dart';
import '/Controllers/film_controller.dart';

class GameDataSection extends StatelessWidget {
  final FilmController controller;

  const GameDataSection({
    Key? key,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Game Data',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF15415F),
              ),
            ),
            const SizedBox(height: 12),
            _buildPlayDriveNumbers(),
            const SizedBox(height: 12),
            _buildQuarterChips(),
            const SizedBox(height: 12),
            _buildYardlineButtons(),
            const SizedBox(height: 12),
            _buildDownChips(),
            const SizedBox(height: 12),
            _buildDistanceChips(),
            const SizedBox(height: 12),
            _buildFlagSwitch(),
            const SizedBox(height: 12),
            _buildResultDropdown(),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayDriveNumbers() {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: controller.playNumberCtrl,
            decoration: const InputDecoration(
              labelText: 'Play #',
              isDense: true,
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextFormField(
            controller: controller.driveNumberCtrl,
            decoration: const InputDecoration(
              labelText: 'Drive #',
              isDense: true,
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
        ),
      ],
    );
  }

  Widget _buildQuarterChips() {
    final quarters = [1, 2, 3, 4];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quarter', style: TextStyle(fontWeight: FontWeight.bold)),
        Wrap(
          spacing: 8,
          children: quarters.map((q) {
            return ChoiceChip(
              label: Text(q.toString()),
              selected: controller.quarterCtrl.text == q.toString(),
              onSelected: (_) {
                controller.quarterCtrl.text = q.toString();
                controller.notifyListeners();
              },
              selectedColor: const Color(0xFF15415F),
              labelStyle: TextStyle(
                color: controller.quarterCtrl.text == q.toString() ? Colors.white : Colors.black,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildYardlineButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Yardline', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                ChoiceChip(
                  label: const Text('+'),
                  selected: controller.yardlinePlus,
                  onSelected: (val) {
                    controller.yardlinePlus = true;
                    controller.notifyListeners();
                  },
                  selectedColor: const Color.fromARGB(255, 36, 109, 177),
                  labelStyle: TextStyle(
                    color: controller.yardlinePlus ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                ChoiceChip(
                  label: const Text('-'),
                  selected: !controller.yardlinePlus,
                  onSelected: (val) {
                    controller.yardlinePlus = false;
                    controller.notifyListeners();
                  },
                  selectedColor: const Color.fromARGB(255, 36, 109, 177),
                  labelStyle: TextStyle(
                    color: !controller.yardlinePlus ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            Column(
              children: [
                Row(
                  children: [0, 1, 2, 3, 4, 5].map((num) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: ChoiceChip(
                        label: Text(num.toString()),
                        selected: controller.yardlineNumber ~/ 10 == num,
                        onSelected: (selected) {
                          controller.yardlineNumber = (num * 10) + (controller.yardlineNumber % 10);
                          controller.notifyListeners();
                        },
                        selectedColor: const Color(0xFF15415F),
                        labelStyle: TextStyle(
                          color: (controller.yardlineNumber ~/ 10 == num)
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [0, 1, 2, 3, 4, 5].map((num) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: ChoiceChip(
                        label: Text(num.toString()),
                        selected: controller.yardlineNumber % 10 == num,
                        onSelected: (selected) {
                          controller.yardlineNumber = (controller.yardlineNumber ~/ 10) * 10 + num;
                          controller.notifyListeners();
                        },
                        selectedColor: const Color(0xFF15415F),
                        labelStyle: TextStyle(
                          color: (controller.yardlineNumber % 10 == num)
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDownChips() {
    final downs = [1, 2, 3, 4];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Down', style: TextStyle(fontWeight: FontWeight.bold)),
        Wrap(
          spacing: 8,
          children: downs.map((d) {
            return ChoiceChip(
              label: Text(d.toString()),
              selected: controller.downCtrl.text == d.toString(),
              onSelected: (val) {
                controller.downCtrl.text = d.toString();
                controller.notifyListeners();
              },
              selectedColor: const Color(0xFF15415F),
              labelStyle: TextStyle(
                color: controller.downCtrl.text == d.toString() ? Colors.white : Colors.black,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDistanceChips() {
    final distances = List.generate(15, (i) => i + 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Distance', style: TextStyle(fontWeight: FontWeight.bold)),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: distances.map((dist) {
            return ChoiceChip(
              label: Text(dist.toString()),
              selected: controller.distanceCtrl.text == dist.toString(),
              onSelected: (val) {
                controller.distanceCtrl.text = dist.toString();
                controller.notifyListeners();
              },
              selectedColor: const Color(0xFF15415F),
              labelStyle: TextStyle(
                color: controller.distanceCtrl.text == dist.toString() ? Colors.white : Colors.black,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller.distanceCustomCtrl,
          decoration: const InputDecoration(
            labelText: 'Custom Distance >15?',
            isDense: true,
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
          onChanged: (_) {
            controller.distanceCtrl.text = controller.distanceCustomCtrl.text;
            controller.notifyListeners();
          },
        ),
      ],
    );
  }

  Widget _buildFlagSwitch() {
    return Row(
      children: [
        const Text('Flag? ', style: TextStyle(fontWeight: FontWeight.bold)),
        Switch(
          value: controller.flagValue,
          onChanged: (val) {
            controller.flagValue = val;
            controller.notifyListeners();
          },
          activeColor: const Color(0xFF15415F),
        ),
      ],
    );
  }

  Widget _buildResultDropdown() {
    return DropdownButtonFormField<String>(
      isDense: true,
      decoration: const InputDecoration(
        labelText: 'Result',
        border: OutlineInputBorder(),
      ),
      value: controller.selectedResult,
      items: const [
        DropdownMenuItem(value: 'Touchdown', child: Text('Touchdown')),
        DropdownMenuItem(value: 'Sack', child: Text('Sack')),
        DropdownMenuItem(value: 'Fumble', child: Text('Fumble')),
        DropdownMenuItem(value: 'Interception', child: Text('Interception')),
        DropdownMenuItem(value: 'First-Down', child: Text('First-Down')),
      ],
      onChanged: (val) {
        controller.selectedResult = val;
        controller.notifyListeners();
      },
    );
  }
} 