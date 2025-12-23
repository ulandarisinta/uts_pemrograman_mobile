import 'package:flutter/material.dart';
import 'result_page.dart';

class FeedbackForm extends StatefulWidget {
  const FeedbackForm({super.key});

  @override
  State<FeedbackForm> createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {
  final _formKey = GlobalKey<FormState>();
  String? fasilitas;
  String? layanan;
  String komentar = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Kuesioner')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text(
                'Penilaian Fasilitas Kampus:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              DropdownButtonFormField<String>(
                value: fasilitas,
                items: ['Sangat Baik', 'Baik', 'Cukup', 'Kurang']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) => setState(() => fasilitas = value),
                validator: (value) => value == null ? 'Pilih salah satu' : null,
              ),
              const SizedBox(height: 16),
              const Text(
                'Penilaian Layanan Kampus:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              DropdownButtonFormField<String>(
                value: layanan,
                items: ['Sangat Puas', 'Puas', 'Cukup', 'Tidak Puas']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) => setState(() => layanan = value),
                validator: (value) => value == null ? 'Pilih salah satu' : null,
              ),
              const SizedBox(height: 16),
              const Text(
                'Komentar / Saran:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextFormField(
                maxLines: 3,
                onChanged: (value) => komentar = value,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Tuliskan saran Anda...',
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultPage(
                          fasilitas: fasilitas!,
                          layanan: layanan!,
                          komentar: komentar,
                        ),
                      ),
                    );
                  }
                },
                child: const Text('Kirim Feedback'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
