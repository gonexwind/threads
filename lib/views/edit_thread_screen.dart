import 'package:cuitanku/controllers/edit_thread_provider.dart';
import 'package:cuitanku/models/thread_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/get_thread_provider.dart';

class EditThreadScreen extends StatefulWidget {
  const EditThreadScreen({super.key, required this.thread});
  final ThreadModel thread;

  @override
  State<EditThreadScreen> createState() => _EditThreadScreenState();
}

class _EditThreadScreenState extends State<EditThreadScreen> {
  final titleCtrl = TextEditingController();
  final bodyCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    titleCtrl.text = widget.thread.title;
    bodyCtrl.text = widget.thread.body;
  }

  @override
  Widget build(BuildContext context) {
    final editThreadProvider = context.watch<EditThreadProvider>();

    // listener snackbar (gunakan addPostFrameCallback supaya tidak rebuild loop)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (editThreadProvider.data != null) {
        // tampil pesan sukses
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${editThreadProvider.data}'),
            backgroundColor: Colors.green,
          ),
        );

        // panggil get thread
        context.read<GetThreadProvider>().getThreads();

        // kembali
        Navigator.pop(context);
      }

      if (editThreadProvider.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${editThreadProvider.error}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text('Edit Thread')),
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
              context.read<EditThreadProvider>().editThread(
                ThreadModel(id: widget.thread.id, title: title, body: body),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    bodyCtrl.dispose();
    super.dispose();
  }
}
