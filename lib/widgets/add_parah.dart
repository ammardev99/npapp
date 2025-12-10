// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:npapp/controllers/parah_controller.dart';

Future<void> showAddParahDialog(
  BuildContext context,
  ParahController controller,
) async {
  final eng = TextEditingController();
  final arab = TextEditingController();
  final type = TextEditingController();
  final parahNo = TextEditingController();
  final parahId = TextEditingController();
  final pageCount = TextEditingController();
  final ayatCount = TextEditingController();

  return showDialog(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        title: const Text("Add Parah"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: parahId,
                decoration: const InputDecoration(labelText: "Parah ID"),
              ),
              TextField(
                controller: eng,
                decoration: const InputDecoration(labelText: "English Name"),
              ),
              TextField(
                controller: arab,
                decoration: const InputDecoration(labelText: "Arabic Name"),
              ),
              TextField(
                controller: type,
                decoration: const InputDecoration(labelText: "Makki / Madni"),
              ),
              TextField(
                controller: parahNo,
                decoration: const InputDecoration(labelText: "Parah No"),
              ),
              TextField(
                controller: pageCount,
                decoration: const InputDecoration(labelText: "Page Count"),
              ),
              TextField(
                controller: ayatCount,
                decoration: const InputDecoration(labelText: "Ayat Count"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              // Test Firestore connection first
              try {
                await FirebaseFirestore.instance.collection("pdf_parah").get();
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Error connecting to Firestore: $e")),
                );
                debugPrint('Error connecting to Firestore: $e');

                return;
              }

              var res = await controller.addParah(
                parahId: int.tryParse(parahId.text) ?? 0,
                engName: eng.text,
                arabicName: arab.text,
                typeArea: type.text,
                parahNo: int.tryParse(parahNo.text) ?? 0,
                pageCount: int.tryParse(pageCount.text) ?? 0,
                ayatCount: int.tryParse(ayatCount.text) ?? 0,
                pdfParah: "",
              );

              if (res["status"] == true) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Parah added successfully")),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(res["message"] ?? "Failed to add Parah"),
                  ),
                );
              }
            },
            child: const Text("Add"),
          ),
        ],
      );
    },
  );
}
