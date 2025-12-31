import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  static final GenerativeModel _model = GenerativeModel(
    model: 'gemini-3-flash-preview',
    apiKey: dotenv.env['GEMINI_API_KEY'] ?? ''

  );

  static Future<String> generateRecipe(String prompt) async {
    try {
      final content = Content.text(
        'Berikan resep makanan dengan detail berikut:\n'
        '1. Judul resep\n'
        '2. Waktu persiapan dan memasak\n'
        '3. Porsi\n'
        '4. Bahan-bahan\n'
        '5. Langkah-langkah memasak\n'
        '6. Tips (opsional)\n\n'
        'Permintaan: $prompt\n\n'
        'Format dalam markdown dan gunakan bahasa Indonesia.'
      );

      final response = await _model.generateContent([content]);
      return response.text ?? 'Maaf, tidak dapat menghasilkan resep saat ini.';
    } catch (e) {
      return 'Error: $e\n\nPastikan API key Gemini sudah benar.';
    }
  }

  static Future<String> generateRecipeFromIngredients(List<String> ingredients) async {
    try {
      final ingredientsText = ingredients.join(', ');
      final content = Content.text(
        'Buatkan resep makanan menggunakan bahan-bahan berikut:\n'
        'Bahan: $ingredientsText\n\n'
        'Format resep:\n'
        '1. Judul resep\n'
        '2. Waktu persiapan dan memasak\n'
        '3. Porsi\n'
        '4. Bahan-bahan (tambahkan bahan lain jika perlu)\n'
        '5. Langkah-langkah memasak\n'
        '6. Tips\n\n'
        'Gunakan bahasa Indonesia dan format markdown.'
      );

      final response = await _model.generateContent([content]);
      return response.text ?? 'Maaf, tidak dapat menghasilkan resep.';
    } catch (e) {
      return 'Error: $e';
    }
  }
}