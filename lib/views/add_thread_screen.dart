import 'package:cuitanku/controllers/add_thread_provider.dart';
import 'package:cuitanku/controllers/get_thread_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddThreadScreen extends StatefulWidget {
  const AddThreadScreen({super.key});

  @override
  State<AddThreadScreen> createState() => _AddThreadScreenState();
}

class _AddThreadScreenState extends State<AddThreadScreen> {
  final titleCtrl = TextEditingController();
  final bodyCtrl = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    titleCtrl.dispose();
    bodyCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final addThreadProvider = context.watch<AddThreadProvider>();

    // listener snackbar (gunakan addPostFrameCallback supaya tidak rebuild loop)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (addThreadProvider.data != null) {
        // tampil pesan sukses
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${addThreadProvider.data}'),
            backgroundColor: Colors.green,
          ),
        );

        // panggil get thread
        context.read<GetThreadProvider>().getThreads();

        // kembali
        Navigator.pop(context);
      }

      if (addThreadProvider.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${addThreadProvider.error}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text('Add Thread')),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        children: [
          Text('Title'),
          SizedBox(height: 4),
          TextField(
            controller: titleCtrl,
            decoration: InputDecoration(
              hintText: 'Masukan title',
              border: OutlineInputBorder(),
            ),
            maxLength: 50,
          ),
          SizedBox(height: 16),

          Text('Body'),
          SizedBox(height: 4),
          TextField(
            controller: bodyCtrl,
            decoration: InputDecoration(
              hintText: 'Masukan title',
              border: OutlineInputBorder(),
            ),
            minLines: 3,
            maxLines: 5,
            maxLength: 300,
          ),
          SizedBox(height: 32),
          FilledButton(
            child: Text('Create Thread'),
            onPressed: () {
              final title = titleCtrl.text;
              final body = bodyCtrl.text;
              if (title.isEmpty || body.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Form tak boleh kosong')),
                );
                return;
              }
              context.read<AddThreadProvider>().addThread(title, body);
            },
          ),
        ],
      ),
    );
  }
}
