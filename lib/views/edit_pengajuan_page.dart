import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/todo_controller.dart';
import '../models/pengajuan_seminar.dart';

class EditPengajuanPage extends StatefulWidget {
  final PengajuanSeminar pengajuan;
  final int index;

  const EditPengajuanPage({
    super.key,
    required this.pengajuan,
    required this.index,
  });

  @override
  State<EditPengajuanPage> createState() => _EditPengajuanPageState();
}

class _EditPengajuanPageState extends State<EditPengajuanPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController namaCtrl;
  late TextEditingController nimCtrl;
  late TextEditingController judulCtrl;
  late TextEditingController dosenCtrl;
  late TextEditingController ruanganCtrl;

  late DateTime tanggalSeminar;
  late bool berkasLengkap;

  @override
  void initState() {
    super.initState();

    namaCtrl = TextEditingController(text: widget.pengajuan.nama);
    nimCtrl = TextEditingController(text: widget.pengajuan.nim);
    judulCtrl = TextEditingController(text: widget.pengajuan.judul);
    dosenCtrl =
        TextEditingController(text: widget.pengajuan.dosenPembimbing);
    ruanganCtrl =
        TextEditingController(text: widget.pengajuan.ruangan);

    tanggalSeminar = widget.pengajuan.tanggalSeminar;
    berkasLengkap = widget.pengajuan.berkasLengkap;
  }

  Future<void> pilihTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: tanggalSeminar,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        tanggalSeminar = picked;
      });
    }
  }

  void simpanData() {
    if (!_formKey.currentState!.validate()) return;

    final dataBaru = PengajuanSeminar(
      nama: namaCtrl.text,
      nim: nimCtrl.text,
      judul: judulCtrl.text,
      dosenPembimbing: dosenCtrl.text,
      tanggalSeminar: tanggalSeminar,
      ruangan: ruanganCtrl.text,
      berkasLengkap: berkasLengkap,
    );

    context.read<TodoController>().updatePengajuan(
          widget.index,
          dataBaru,
        );

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data berhasil diperbarui'),
      ),
    );
  }

  Widget inputField(
      String label,
      TextEditingController controller,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        validator: (value) =>
            value!.isEmpty ? 'Tidak boleh kosong' : null,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Pengajuan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              inputField("Nama", namaCtrl),
              inputField("NIM", nimCtrl),
              inputField("Judul TA", judulCtrl),
              inputField("Dosen Pembimbing", dosenCtrl),
              inputField("Ruangan", ruanganCtrl),

              ListTile(
                title: Text(
                  tanggalSeminar
                      .toString()
                      .split(' ')[0],
                ),
                trailing: const Icon(Icons.calendar_month),
                onTap: pilihTanggal,
              ),

              SwitchListTile(
                title: const Text("Berkas Lengkap"),
                value: berkasLengkap,
                onChanged: (v) {
                  setState(() {
                    berkasLengkap = v;
                  });
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: simpanData,
                child: const Text("Update Data"),
              )
            ],
          ),
        ),
      ),
    );
  }
}