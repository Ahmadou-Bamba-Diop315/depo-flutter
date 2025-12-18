import 'package:flutter/material.dart';

class StudentExperiencePage extends StatefulWidget {
  const StudentExperiencePage({super.key});

  @override
  State<StudentExperiencePage> createState() => _StudentExperiencePageState();
}

class _StudentExperiencePageState extends State<StudentExperiencePage> {
  final List<_ExperienceForm> experiences = [
    _ExperienceForm(
      titleCtrl: TextEditingController(text: "Cuisinier à Itea"),
      startCtrl: TextEditingController(text: "Juin 2020"),
      endCtrl: TextEditingController(text: "Juin 2023"),
    ),
  ];

  @override
  void dispose() {
    for (final e in experiences) {
      e.dispose();
    }
    super.dispose();
  }

  void _addExperience() {
    setState(() {
      experiences.add(
        _ExperienceForm(
          titleCtrl: TextEditingController(),
          startCtrl: TextEditingController(),
          endCtrl: TextEditingController(),
        ),
      );
    });
  }

  void _removeExperience(int index) {
    setState(() {
      experiences[index].dispose();
      experiences.removeAt(index);
    });
  }

  Future<void> _pickMonthYear(TextEditingController ctrl) async {
    // Version simple : on met une valeur "exemple" (comme maquette).
    // Si tu veux, je te branche un vrai month picker après.
    final values = ["Jan 2024", "Fév 2024", "Mar 2024", "Avr 2024", "Mai 2024", "Juin 2024"];
    final picked = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: values
              .map((v) => ListTile(
            title: Text(v),
            onTap: () => Navigator.pop(context, v),
          ))
              .toList(),
        ),
      ),
    );
    if (picked != null) {
      setState(() => ctrl.text = picked);
    }
  }

  void _submit() {
    // TODO: validation + API
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Inscription envoyée")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Retour',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 14),
            child: Center(
              child: Text(
                'ARS',
                style: TextStyle(
                  color: Color(0xFF0A5CA8),
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
            ),
          )
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Parlez-nous de votre parcours",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Avez-vous déjà travaillé en cuisine ou dans une\n"
                    "structure de santé ? Dites-nous tout.",
                style: TextStyle(
                  fontSize: 12.5,
                  color: Colors.black54,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 18),

              // Liste des expériences
              Column(
                children: List.generate(experiences.length, (index) {
                  final exp = experiences[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _ExperienceCard(
                      index: index,
                      exp: exp,
                      onRemove: experiences.length == 1 ? null : () => _removeExperience(index),
                      onPickStart: () => _pickMonthYear(exp.startCtrl),
                      onPickEnd: () => _pickMonthYear(exp.endCtrl),
                    ),
                  );
                }),
              ),

              // Bouton ajouter
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFFEDEDED),
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: _addExperience,
                  icon: const Icon(Icons.add, color: Colors.black),
                  label: const Text(
                    "Ajoutez une expérience",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Bouton inscription
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A5CA8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: _submit,
                  child: const Text(
                    "S'INSCRIRE",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  final int index;
  final _ExperienceForm exp;
  final VoidCallback? onRemove;
  final VoidCallback onPickStart;
  final VoidCallback onPickEnd;

  const _ExperienceCard({
    required this.index,
    required this.exp,
    required this.onRemove,
    required this.onPickStart,
    required this.onPickEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Expérience Professionnelle  ${index + 1}",
              style: const TextStyle(
                fontSize: 12.5,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            if (onRemove != null)
              InkWell(
                onTap: onRemove,
                child: const Icon(Icons.close, size: 18, color: Colors.red),
              ),
          ],
        ),
        const SizedBox(height: 8),

        // Champ expérience
        TextField(
          controller: exp.titleCtrl,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFBDBDBD)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF0A5CA8), width: 1.6),
            ),
          ),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _DateField(
                label: "Date Début",
                controller: exp.startCtrl,
                onTap: onPickStart,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _DateField(
                label: "Date Fin",
                controller: exp.endCtrl,
                onTap: onPickEnd,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DateField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final VoidCallback onTap;

  const _DateField({
    required this.label,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          readOnly: true,
          onTap: onTap,
          decoration: InputDecoration(
            suffixIcon: const Icon(Icons.calendar_month, color: Colors.black),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFBDBDBD)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF0A5CA8), width: 1.6),
            ),
          ),
        ),
      ],
    );
  }
}

class _ExperienceForm {
  final TextEditingController titleCtrl;
  final TextEditingController startCtrl;
  final TextEditingController endCtrl;

  _ExperienceForm({
    required this.titleCtrl,
    required this.startCtrl,
    required this.endCtrl,
  });

  void dispose() {
    titleCtrl.dispose();
    startCtrl.dispose();
    endCtrl.dispose();
  }
}