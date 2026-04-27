import 'package:cherry_toast/cherry_toast.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';
import 'package:flutter/material.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPage();

  static String savedSummary = "Belum ada summary.";
  static String savedExperience = "Belum ada pengalaman.";
}

class _BerandaPage extends State<BerandaPage> {
  final TextEditingController summaryController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        title: const Text(
          "Pertemuan 4",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: const BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Halo, Developer!",
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Update ringkasan dan pengalaman kerja Anda.",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Card Input
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Summary"),
                        _buildStyledTextField(
                          controller: summaryController,
                          hint: "Jelaskan singkat tentang dirimu...",
                          icon: Icons.person_search_rounded,
                        ),
                        const SizedBox(height: 25),
                        _buildLabel("Experience"),
                        _buildStyledTextField(
                          controller: experienceController,
                          hint: "Sebutkan pengalaman organisasimu...",
                          icon: Icons.auto_awesome_rounded,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Submit
                  InkWell(
                    onTap: () {
                      SimpleAlertDialog.show(
                        context,
                        assetImagepath: AnimatedImage.confirm,
                        buttonsColor: Colors.blueAccent,
                        title: AlertTitleText("Apakah kamu yakin?"),
                        content: AlertContentText("Simpan data ke profile?"),
                        onConfirmButtonPressed: (ctx) {
                          setState(() {
                            BerandaPage.savedSummary = summaryController.text;
                            BerandaPage.savedExperience = experienceController.text;
                          });
                          CherryToast.success(
                            title: const Text("Data Berhasil Disimpan!"),
                            borderRadius: 10,
                          ).show(context);
                          Navigator.pop(context); // Tutup dialog
                        },
                      );
                    },
                    child: _buildActionButton(
                      label: "Submit",
                      isGradient: true,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Delete
                  InkWell(
                    onTap: () {
                      SimpleAlertDialog.show(
                        context,
                        assetImagepath: AnimatedImage.confirm,
                        buttonsColor: Colors.redAccent,
                        title: AlertTitleText("Hapus Data?"),
                        content: AlertContentText("Data di form dan profile akan dikosongkan."),
                        onConfirmButtonPressed: (ctx) {
                          setState(() {
                            summaryController.clear();
                            experienceController.clear();
                            BerandaPage.savedSummary = "Belum ada summary.";
                            BerandaPage.savedExperience = "Belum ada pengalaman.";
                          });
                          CherryToast.success(
                            title: const Text("Data Berhasil Dihapus!"),
                            borderRadius: 10,
                          ).show(context);
                          Navigator.pop(context); 
                        },
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.redAccent.withOpacity(0.5)),
                      ),
                      child: const Center(
                        child: Text(
                          "Delete",
                          style: TextStyle(fontSize: 16, color: Colors.redAccent, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Show Dialog
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Info"),
                          content: const Text("Isi data pada form untuk memperbarui tampilan di halaman Profile."),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK")),
                          ],
                        ),
                      );
                    },
                    child: _buildActionButton(
                      label: "Show Dialog",
                      isGradient: false,
                      color: Colors.grey.shade200,
                      textColor: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
    );
  }

  Widget _buildStyledTextField({required TextEditingController controller, required String hint, required IconData icon}) {
    return TextField(
      controller: controller,
      maxLines: 3,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        filled: true,
        fillColor: const Color(0xFFF8FAFF),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blueAccent.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.blueAccent),
        ),
      ),
    );
  }

  Widget _buildActionButton({required String label, required bool isGradient, Color? color, Color? textColor}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: isGradient ? null : color,
        gradient: isGradient
            ? const LinearGradient(colors: [Colors.blueAccent, Colors.lightBlue])
            : null,
        borderRadius: BorderRadius.circular(15),
        boxShadow: isGradient
            ? [BoxShadow(color: Colors.blueAccent.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))]
            : null,
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            color: isGradient ? Colors.white : textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}