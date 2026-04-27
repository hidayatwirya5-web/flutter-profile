import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final String currentSummary;
  final String currentExperience;
  final Function(String, String) onUpdate;

  const BerandaPage({
    super.key,
    required this.currentSummary,
    required this.currentExperience,
    required this.onUpdate,
  });

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final TextEditingController _summaryController = TextEditingController();
  final TextEditingController _expController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Pertemuan 4"),
      ),
      body: SingleChildScrollView( // Agar tidak error saat keyboard muncul
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // --- TAMBAHAN FORM INPUT ---
              TextField(
                controller: _summaryController,
                decoration: InputDecoration(
                  labelText: "Update Summary",
                  hintText: widget.currentSummary,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _expController,
                decoration: InputDecoration(
                  labelText: "Update Experience",
                  hintText: widget.currentExperience,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // --- TOMBOL SUBMIT ASLI (DENGAN LOGIKA UPDATE) ---
              InkWell(
                onTap: () {
                  SimpleAlertDialog.show(
                    context,
                    assetImagepath: AnimatedImage.confirm,
                    buttonsColor: Colors.green,
                    title: AlertTitleText("Apakah kamu yakin?"),
                    content: AlertContentText("Apakah kamu ingin memperbarui data profil?"),
                    onConfirmButtonPressed: (ctx) {
                      // Logika tetap simpan data lama jika input kosong
                      String finalSummary = _summaryController.text.isEmpty ? widget.currentSummary : _summaryController.text;
                      String finalExp = _expController.text.isEmpty ? widget.currentExperience : _expController.text;

                      widget.onUpdate(finalSummary, finalExp);

                      CherryToast.success(
                        inheritThemeColors: true,
                        title: const Text("Berhasil memperbarui data!"),
                        borderRadius: 0,
                      ).show(context);
                      
                      Navigator.pop(context);
                      _summaryController.clear();
                      _expController.clear();
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(
                    child: Text("Submit Update", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // --- TOMBOL HAPUS ASLI ---
              InkWell(
                onTap: () {
                  SimpleAlertDialog.show(
                    context,
                    assetImagepath: AnimatedImage.warning,
                    buttonsColor: Colors.red,
                    title: AlertTitleText("Hapus Data?"),
                    content: AlertContentText("Data input akan dibersihkan"),
                    onConfirmButtonPressed: (ctx) {
                      _summaryController.clear();
                      _expController.clear();
                      Navigator.pop(context);
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(
                    child: Text("Hapus Input", style: TextStyle(color: Colors.white)),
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