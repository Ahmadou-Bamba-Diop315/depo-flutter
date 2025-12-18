import 'package:flutter/material.dart';
import 'student_documents_page.dart';

class StudentInfoPage extends StatefulWidget {
  const StudentInfoPage({super.key});

  @override
  State<StudentInfoPage> createState() => _StudentInfoPageState();
}

class _StudentInfoPageState extends State<StudentInfoPage> {
  final _prenomCtrl = TextEditingController(text: 'Joe');
  final _nomCtrl = TextEditingController(text: 'Doué');
  final _adresseCtrl = TextEditingController(text: 'Av. des Champs-Élysées');
  final _emailCtrl = TextEditingController(text: 'joe.doe@gmail.com');
  final _telCtrl = TextEditingController(text: '+33 7 89 44 55 02');

  @override
  void dispose() {
    _prenomCtrl.dispose();
    _nomCtrl.dispose();
    _adresseCtrl.dispose();
    _emailCtrl.dispose();
    _telCtrl.dispose();
    super.dispose();
  }

  void _next() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const StudentDocumentsPage()),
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
          'Connexion',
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
                "Commencez par nous dire qui vous êtes ?",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Ces informations nous aideront à mieux vous\nconnaître et à créer votre compte.",
                style: TextStyle(
                  fontSize: 12.5,
                  color: Colors.black54,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 18),

              Row(
                children: [
                  Expanded(
                    child: _Field(
                      label: "Prénom",
                      controller: _prenomCtrl,
                      hint: "Prénom",
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _Field(
                      label: "Nom",
                      controller: _nomCtrl,
                      hint: "Nom",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              _Field(
                label: "Adresse Complet",
                controller: _adresseCtrl,
                hint: "Adresse",
              ),

              const SizedBox(height: 14),

              _Field(
                label: "Email",
                controller: _emailCtrl,
                hint: "exemple@email.com",
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 14),

              _Field(
                label: "Numero de téléphone",
                controller: _telCtrl,
                hint: "+221 ...",
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 26),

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
                  onPressed: _next,
                  child: const Text(
                    "SUIVANT",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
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

class _Field extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const _Field({
    required this.label,
    required this.controller,
    required this.hint,
    this.keyboardType,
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
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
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