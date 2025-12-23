import 'package:flutter_test/flutter_test.dart';
import 'package:uts_pemrograman_mobile/main.dart'; // import app utamamu

void main() {
  testWidgets('App loads and shows HomePage', (WidgetTester tester) async {
    // Jalankan aplikasi utama
    await tester.pumpWidget(const FlutterCampusFeedbackApp());

    // Tunggu hingga seluruh widget selesai di-render
    await tester.pumpAndSettle();

    // Uji apakah teks "Campus Feedback" atau elemen penting lainnya muncul
    expect(find.text('Campus Feedback'), findsOneWidget);

    // Jika di HomePage kamu ada tombol atau teks tertentu, bisa dicek juga, misal:
    // expect(find.text('Submit Feedback'), findsOneWidget);
  });
}
