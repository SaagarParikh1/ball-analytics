import 'package:flutter/material.dart';
import '/Controllers/film_controller.dart';
import '/Widgets/film/search_bar_with_chips.dart';

class OffensiveDataSection extends StatelessWidget {
  final FilmController controller;

  const OffensiveDataSection({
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Offensive Data',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF15415F),
                ),
              ),
              const SizedBox(height: 12),
              SearchBarWithChips(
                label: 'Personnel',
                textCtrl: controller.personnelCtrl,
                chipList: controller.personnelRecent,
                onAdd: controller.addPersonnel,
              ),
              SearchBarWithChips(
                label: 'Formation',
                textCtrl: controller.formationCtrl,
                chipList: controller.formationRecent,
                onAdd: controller.addFormation,
              ),
              SearchBarWithChips(
                label: 'Adjustment',
                textCtrl: controller.adjustmentCtrl,
                chipList: controller.adjustmentRecent,
                onAdd: controller.addAdjustment,
              ),
              SearchBarWithChips(
                label: 'Shift',
                textCtrl: controller.shiftCtrl,
                chipList: controller.shiftRecent,
                onAdd: controller.addShift,
              ),
              SearchBarWithChips(
                label: 'Motion',
                textCtrl: controller.motionCtrl,
                chipList: controller.motionRecent,
                onAdd: controller.addMotion,
              ),
              SearchBarWithChips(
                label: 'Run',
                textCtrl: controller.runCtrl,
                chipList: controller.runRecent,
                onAdd: controller.addRun,
              ),
              SearchBarWithChips(
                label: 'Protection',
                textCtrl: controller.protectionCtrl,
                chipList: controller.protectionRecent,
                onAdd: controller.addProtection,
              ),
              SearchBarWithChips(
                label: 'Pass',
                textCtrl: controller.passCtrl,
                chipList: controller.passRecent,
                onAdd: controller.addPass,
              ),
              SearchBarWithChips(
                label: 'Special Offense',
                textCtrl: controller.specialOffenseCtrl,
                chipList: controller.specialOffenseRecent,
                onAdd: controller.addSpecialOffense,
              ),
              const SizedBox(height: 12),
              _buildPassCompletedSwitch(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPassCompletedSwitch() {
    return Row(
      children: [
        const Text('Pass Completed?'),
        Switch(
          value: controller.passCompletedValue,
          onChanged: (val) {
            controller.passCompletedValue = val;
            controller.notifyListeners();
          },
          activeColor: const Color(0xFF15415F),
        ),
      ],
    );
  }
} 