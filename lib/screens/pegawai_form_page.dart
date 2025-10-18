import 'package:flutter/material.dart';
import 'package:uts_microservices_raysha/models/ModelPegawai.dart';
import '../api/pegawai_api.dart';

class PegawaiFormPage extends StatefulWidget {
  final Datum? pegawai;
  const PegawaiFormPage({super.key, this.pegawai});

  @override
  State<PegawaiFormPage> createState() => _PegawaiFormPageState();
}

class _PegawaiFormPageState extends State<PegawaiFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameC;
  late TextEditingController roleC;
  late TextEditingController phoneC;
  late TextEditingController emailC;
  late TextEditingController departmentC;

  bool isEdit = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    isEdit = widget.pegawai != null;

    nameC = TextEditingController(text: widget.pegawai?.name ?? '');
    roleC = TextEditingController(text: widget.pegawai?.role ?? '');
    phoneC = TextEditingController(text: widget.pegawai?.phone ?? '');
    emailC = TextEditingController(text: widget.pegawai?.email ?? '');
    departmentC = TextEditingController(text: widget.pegawai?.department ?? '');
  }

  Future<void> savePegawai() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final name = nameC.text;
    final role = roleC.text;
    final phone = phoneC.text;
    final email = emailC.text;
    final department = departmentC.text;

    bool success;
    if (isEdit) {
      success = await PegawaiApi.updatePegawai(
        id: widget.pegawai!.id,
        name: name,
        role: role,
        phone: phone,
        email: email,
        department: department,
      );
    } else {
      success = await PegawaiApi.addPegawai(
        name: name,
        role: role,
        phone: phone,
        email: email,
        department: department,
      );
    }

    setState(() => isLoading = false);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text(isEdit
                  ? "Pegawai berhasil diupdate"
                  : "Pegawai berhasil ditambahkan"),
            ],
          ),
          backgroundColor: Color(0xFF00C851),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text("Gagal menyimpan data pegawai"),
            ],
          ),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.grey[600]),
      hintText: "Masukkan $label",
      hintStyle: TextStyle(color: Colors.grey[400]),
      prefixIcon: Container(
        margin: EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(color: Colors.grey[300]!, width: 1),
          ),
        ),
        child: Icon(icon, color: Color(0xFF667eea)),
      ),
      filled: true,
      fillColor: Colors.grey[50],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Color(0xFF667eea), width: 2),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;

    return Scaffold(
      backgroundColor: Color(0xFFF7FAFC),
      appBar: AppBar(
        title: Text(
          isEdit ? "Edit Pegawai" : "Tambah Pegawai",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF667eea),
        elevation: 0,
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isSmallScreen ? 500 : 600,
            ),
            child: Column(
              children: [
                // Header Card
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  shadowColor: Colors.black.withOpacity(0.1),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isEdit ? Icons.edit_rounded : Icons.person_add_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isEdit ? "Edit Data Pegawai" : "Tambah Pegawai Baru",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  isEdit
                                      ? "Perbarui informasi pegawai yang dipilih"
                                      : "Isi form berikut untuk menambah pegawai baru",
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),

                // Form Card
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  shadowColor: Colors.black.withOpacity(0.1),
                  child: Padding(
                    padding: EdgeInsets.all(isSmallScreen ? 20 : 32),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          // Name Field
                          TextFormField(
                            controller: nameC,
                            style: TextStyle(fontSize: 16),
                            decoration: inputDecoration("Nama Lengkap", Icons.person_outline_rounded),
                            validator: (val) => val!.isEmpty ? "Nama wajib diisi" : null,
                          ),
                          SizedBox(height: 20),

                          // Role Field
                          TextFormField(
                            controller: roleC,
                            style: TextStyle(fontSize: 16),
                            decoration: inputDecoration("Jabatan", Icons.work_outline_rounded),
                            validator: (val) => val!.isEmpty ? "Jabatan wajib diisi" : null,
                          ),
                          SizedBox(height: 20),

                          // Phone Field
                          TextFormField(
                            controller: phoneC,
                            style: TextStyle(fontSize: 16),
                            decoration: inputDecoration("Nomor Telepon", Icons.phone_rounded),
                            keyboardType: TextInputType.phone,
                          ),
                          SizedBox(height: 20),

                          // Email Field
                          TextFormField(
                            controller: emailC,
                            style: TextStyle(fontSize: 16),
                            decoration: inputDecoration("Email", Icons.email_rounded),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          SizedBox(height: 20),

                          // Department Field
                          TextFormField(
                            controller: departmentC,
                            style: TextStyle(fontSize: 16),
                            decoration: inputDecoration("Departemen", Icons.business_rounded),
                          ),
                          SizedBox(height: 32),

                          // Save Button
                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF667eea),
                                foregroundColor: Colors.white,
                                elevation: 4,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                shadowColor: Colors.black.withOpacity(0.3),
                              ),
                              onPressed: isLoading ? null : savePegawai,
                              child: isLoading
                                  ? SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                              )
                                  : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isEdit ? Icons.save_as_rounded : Icons.save_rounded,
                                    size: 22,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    isEdit ? "Simpan Perubahan" : "Simpan Pegawai",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Cancel Button
                          if (!isLoading) ...[
                            SizedBox(height: 16),
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.grey[600],
                                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: Text("Batalkan"),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}