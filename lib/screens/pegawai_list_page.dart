import 'package:flutter/material.dart';
import 'package:uts_microservices_raysha/models/ModelPegawai.dart';
import 'package:uts_microservices_raysha/screens/pegawai_form_page.dart';
import '../api/pegawai_api.dart';

class PegawaiListPage extends StatefulWidget {
  const PegawaiListPage({super.key});

  @override
  State<PegawaiListPage> createState() => _PegawaiListPageState();
}

class _PegawaiListPageState extends State<PegawaiListPage> {
  List<Datum> pegawaiList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadPegawai();
  }

  Future<void> loadPegawai() async {
    setState(() => isLoading = true);
    final data = await PegawaiApi.getPegawai();
    setState(() {
      pegawaiList = data?.data ?? [];
      isLoading = false;
    });
  }

  Future<void> deletePegawai(String id) async {
    final success = await PegawaiApi.deletePegawai(id);
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('Pegawai berhasil dihapus'),
            ],
          ),
          backgroundColor: Color(0xFF00C851),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      loadPegawai();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 8),
              Text('Gagal menghapus pegawai'),
            ],
          ),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  void confirmDelete(Datum p) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 8,
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.orange),
            SizedBox(width: 8),
            Text("Hapus Pegawai", style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text("Yakin ingin menghapus pegawai \"${p.name}\"? Tindakan ini tidak dapat dibatalkan."),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.grey[600],
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            onPressed: () => Navigator.pop(context),
            child: Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              Navigator.pop(context);
              deletePegawai(p.id);
            },
            child: Text("Hapus"),
          ),
        ],
      ),
    );
  }

  Widget buildPegawaiCard(Datum p) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.1),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFF8FAFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Text(
                p.name.isNotEmpty ? p.name[0].toUpperCase() : '?',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          title: Text(
            p.name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Color(0xFF2D3748),
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.work_outline, size: 14, color: Colors.grey[600]),
                  SizedBox(width: 6),
                  Text(
                    p.role,
                    style: TextStyle(color: Colors.grey[700], fontSize: 14),
                  ),
                ],
              ),
              SizedBox(height: 2),
              Row(
                children: [
                  Icon(Icons.email_outlined, size: 14, color: Colors.grey[600]),
                  SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      p.email,
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              if (p.phone.isNotEmpty) ...[
                SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.phone_outlined, size: 14, color: Colors.grey[600]),
                    SizedBox(width: 6),
                    Text(
                      p.phone,
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ],
                ),
              ],
              if (p.department.isNotEmpty) ...[
                SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.business_outlined, size: 14, color: Colors.grey[600]),
                    SizedBox(width: 6),
                    Text(
                      p.department,
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ],
                ),
              ],
            ],
          ),
          trailing: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit_outlined, size: 20),
                  color: Color(0xFF667eea),
                  onPressed: () async {
                    final refresh = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PegawaiFormPage(pegawai: p),
                      ),
                    );
                    if (refresh == true) loadPegawai();
                  },
                ),
                Container(
                  width: 1,
                  height: 20,
                  color: Colors.grey[300],
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline, size: 20),
                  color: Colors.redAccent,
                  onPressed: () => confirmDelete(p),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7FAFC),
      appBar: AppBar(
        title: Text(
          "Data Pegawai",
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
        actions: [
          IconButton(
            icon: Icon(Icons.refresh_rounded),
            tooltip: "Refresh",
            onPressed: loadPegawai,
          )
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Color(0xFF667eea),
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: () async {
          final refresh = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PegawaiFormPage()),
          );
          if (refresh == true) loadPegawai();
        },
        icon: Icon(Icons.add_rounded, size: 24),
        label: Text("Tambah Pegawai", style: TextStyle(fontWeight: FontWeight.w600)),
      ),
      body: isLoading
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                color: Color(0xFF667eea),
                strokeWidth: 3,
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Memuat data pegawai...",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      )
          : pegawaiList.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.people_outline_rounded,
              size: 80,
              color: Colors.grey[400],
            ),
            SizedBox(height: 16),
            Text(
              "Belum ada data pegawai",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Tambahkan pegawai pertama Anda",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF667eea),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              onPressed: () async {
                final refresh = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PegawaiFormPage()),
                );
                if (refresh == true) loadPegawai();
              },
              child: Text("Tambah Pegawai Pertama"),
            ),
          ],
        ),
      )
          : RefreshIndicator(
        color: Color(0xFF667eea),
        backgroundColor: Colors.white,
        onRefresh: loadPegawai,
        child: ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 16),
          itemCount: pegawaiList.length,
          itemBuilder: (context, index) {
            final p = pegawaiList[index];
            return buildPegawaiCard(p);
          },
        ),
      ),
    );
  }
}