
import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/skill.dart';

class SkillDetailScreen extends StatelessWidget {
  final Skill skill;

  const SkillDetailScreen({
    super.key,
    required this.skill,
  });

  Widget buildDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
          const SizedBox(height: 4),
          Text(value),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skill Detail'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            buildDetail('ID', skill.id ?? '-'),
            buildDetail('Name', skill.name),
            buildDetail('Category', skill.category),
            buildDetail('Level', skill.level),
            buildDetail('Description', skill.description),
            buildDetail('Star Count', skill.starCount.toString()),
            buildDetail('Is Starred', skill.isStarred ? 'Yes' : 'No'),
          ],
        ),
      ),
    );
  }
}
