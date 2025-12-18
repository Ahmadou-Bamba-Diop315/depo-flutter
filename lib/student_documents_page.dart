import 'package:flutter/material.dart';
import 'student_experience_page.dart';
class StudentDocumentsPage extends StatefulWidget {
  const StudentDocumentsPage({super.key});

  @override
  State<StudentDocumentsPage> createState() => _StudentDocumentsPageState();
}

class _StudentDocumentsPageState extends State<StudentDocumentsPage> {
  String? idCard; // Carte d'identité
  String? cv;     // CV
  final List<String> diplomas = []; // Diplômes (plusieurs)

  void _pickIdCard() {
    // TODO: ici tu brancheras file_picker
    setState(() => idCard = "ma-carte.pdf");
  }

  void _pickCv() {
    // TODO: ici tu brancheras file_picker
    setState(() => cv = "mon-cv.pdf");
  }

  void _addDiploma() {
    // TODO: ici tu brancheras file_picker (multi)
    setState(() {
      // exemple
      diplomas.addAll(["mon-cfee.pdf", "mon-bfem.pdf", "mon-de.pdf"]);
    });
  }

  void _removeDiploma(String name) {
    setState(() => diplomas.remove(name));
  }

  void _next() {
    // Validation minimale (obligatoires: id + cv)
    if (idCard == null || cv == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Carte d'identité et CV sont obligatoires.")),
      );
      return;
    }

        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const StudentExperiencePage()),
        );

    // TODO: Navigator.push(...) vers l'étape suivante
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
                "Vos documents pour valider votre profil",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Nous avons besoin de quelques pièces pour\n"
                    "confirmer votre identité et vos qualifications.",
                style: TextStyle(
                  fontSize: 12.5,
                  color: Colors.black54,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 18),

              // Carte d'identité *
              const _LabelRequired(label: "Carte d'identité", requiredField: true),
              const SizedBox(height: 8),
              _UploadBox(
                fileName: idCard,
                onPick: _pickIdCard,
                onRemove: idCard == null ? null : () => setState(() => idCard = null),
              ),

              const SizedBox(height: 18),

              // CV *
              const _LabelRequired(label: "Cirriculum Vitae(CV)", requiredField: true),
              const SizedBox(height: 8),
              _UploadBox(
                fileName: cv,
                onPick: _pickCv,
                onRemove: cv == null ? null : () => setState(() => cv = null),
              ),

              const SizedBox(height: 18),

              // Diplômes
              const _LabelRequired(label: "Diplome (s):", requiredField: false),
              const SizedBox(height: 8),
              _UploadBox(
                fileName: null,
                chips: diplomas,
                onPick: _addDiploma,
                onRemoveChip: _removeDiploma,
              ),

              const SizedBox(height: 28),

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
            ],
          ),
        ),
      ),
    );
  }
}

class _LabelRequired extends StatelessWidget {
  final String label;
  final bool requiredField;

  const _LabelRequired({required this.label, required this.requiredField});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 12.5,
          color: Colors.black54,
          fontWeight: FontWeight.w600,
        ),
        children: [
          TextSpan(text: label),
          if (requiredField)
            const TextSpan(
              text: " *",
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w800),
            ),
        ],
      ),
    );
  }
}

class _UploadBox extends StatelessWidget {
  final String? fileName;                 // pour un seul fichier
  final VoidCallback onPick;              // bouton upload
  final VoidCallback? onRemove;           // supprimer fichier unique

  final List<String>? chips;              // pour plusieurs fichiers (diplômes)
  final void Function(String)? onRemoveChip;

  const _UploadBox({
    required this.fileName,
    required this.onPick,
    this.onRemove,
    this.chips,
    this.onRemoveChip,
  });

  @override
  Widget build(BuildContext context) {
    final hasSingle = fileName != null;
    final hasChips = (chips != null && chips!.isNotEmpty);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFBDBDBD)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: hasSingle
                ? _FileChip(name: fileName!, onRemove: onRemove)
                : (hasChips
                ? Wrap(
              spacing: 8,
              runSpacing: 8,
              children: chips!
                  .map((e) => _FileChip(
                name: e,
                onRemove: onRemoveChip == null
                    ? null
                    : () => onRemoveChip!(e),
              ))
                  .toList(),
            )
                : const SizedBox.shrink()),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: onPick,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFBDBDBD)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.upload, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

class _FileChip extends StatelessWidget {
  final String name;
  final VoidCallback? onRemove;

  const _FileChip({required this.name, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            name,
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: onRemove,
            child: const Icon(Icons.close, size: 16, color: Colors.red),
          )
        ],
      ),
    );
  }
}