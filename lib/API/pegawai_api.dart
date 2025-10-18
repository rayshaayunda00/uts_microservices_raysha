import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:uts_microservices_raysha/models/ModelPegawai.dart';


class PegawaiApi {
  // ⚡ Ganti IP ini dengan IP server kamu (kalau pakai emulator Android: 10.0.2.2)
  static const String baseUrl = "http://10.126.140.70:8085";

  /// 📌 Ambil semua data pegawai
  static Future<ModelPegawai?> getPegawai() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/getPegawai.php"));
      if (response.statusCode == 200) {
        return modelPegawaiFromJson(response.body);
      } else {
        print("❌ Gagal ambil pegawai: ${response.statusCode}");
      }
    } catch (e) {
      print("⚠️ Error getPegawai: $e");
    }
    return null;
  }

  /// ➕ Tambah pegawai
  static Future<bool> addPegawai({
    required String name,
    required String role,
    String phone = '',
    String email = '',
    String department = '',
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/createPegawai.php"),
        body: {
          "name": name,
          "role": role,
          "phone": phone,
          "email": email,
          "department": department,
        },
      );

      final data = json.decode(response.body);
      print("📩 Response addPegawai: $data");
      return data['isSuccess'] == true;
    } catch (e) {
      print("⚠️ Error addPegawai: $e");
      return false;
    }
  }

  /// 📝 Update pegawai
  static Future<bool> updatePegawai({
    required String id,
    required String name,
    required String role,
    String phone = '',
    String email = '',
    String department = '',
  }) async {
    try {
      final response = await http.put(
        Uri.parse("$baseUrl/updatePegawai.php"),
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "id": id,
          "name": name,
          "role": role,
          "phone": phone,
          "email": email,
          "department": department,
        }),
      );

      final data = json.decode(response.body);
      print("📩 Response updatePegawai: $data");
      return data['isSuccess'] == true;
    } catch (e) {
      print("⚠️ Error updatePegawai: $e");
      return false;
    }
  }

  /// 🗑️ Hapus pegawai
  static Future<bool> deletePegawai(String id) async {
    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/deletePegawai.php"),
        headers: {"Content-Type": "application/json"},
        body: json.encode({"id": id}),
      );

      final data = json.decode(response.body);
      print("📩 Response deletePegawai: $data");
      return data['isSuccess'] == true;
    } catch (e) {
      print("⚠️ Error deletePegawai: $e");
      return false;
    }
  }
}


