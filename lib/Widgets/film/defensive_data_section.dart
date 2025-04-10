import 'package:flutter/material.dart';
import '/Controllers/film_controller.dart';
import '/Widgets/film/search_bar_with_chips.dart';

class DefensiveDataSection extends StatelessWidget {
  final FilmController controller;

  const DefensiveDataSection({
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
                'Defensive Data',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF15415F),
                ),
              ),
              const SizedBox(height: 12),
              SearchBarWithChips(
                label: 'Scheme',
                textCtrl: controller.schemeCtrl,
                chipList: controller.schemeRecent,
                onAdd: controller.addScheme,
              ),
              SearchBarWithChips(
                label: 'Box',
                textCtrl: controller.boxCtrl,
                chipList: controller.boxRecent,
                onAdd: controller.addBox,
              ),
              SearchBarWithChips(
                label: 'Front',
                textCtrl: controller.frontCtrl,
                chipList: controller.frontRecent,
                onAdd: controller.addFront,
              ),
              SearchBarWithChips(
                label: 'Stunt',
                textCtrl: controller.stuntCtrl,
                chipList: controller.stuntRecent,
                onAdd: controller.addStunt,
              ),
              SearchBarWithChips(
                label: 'Blitz',
                textCtrl: controller.blitzCtrl,
                chipList: controller.blitzRecent,
                onAdd: controller.addBlitz,
              ),
              SearchBarWithChips(
                label: 'Coverage',
                textCtrl: controller.coverageCtrl,
                chipList: controller.coverageRecent,
                onAdd: controller.addCoverage,
              ),
              SearchBarWithChips(
                label: 'Special Defense',
                textCtrl: controller.specialDefenseCtrl,
                chipList: controller.specialDefenseRecent,
                onAdd: controller.addSpecialDefense,
              ),
            ],
          ),
        ),
      ),
    );
  }
} 