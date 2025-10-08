import 'package:cuitanku/controllers/delete_thread_provider.dart';
import 'package:cuitanku/views/add_thread_screen.dart';
import 'package:cuitanku/views/edit_thread_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/get_thread_provider.dart';

class ThreadScreen extends StatefulWidget {
  const ThreadScreen({super.key});

  @override
  State<ThreadScreen> createState() => _ThreadScreenState();
}

class _ThreadScreenState extends State<ThreadScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<GetThreadProvider>(context, listen: false).getThreads();
    });
  }

  @override
  Widget build(BuildContext context) {
    final deleteThreadProvider = context.watch<DeleteThreadProvider>();

    // listener snackbar (gunakan addPostFrameCallback supaya tidak rebuild loop)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (deleteThreadProvider.data != null) {
        // tampil pesan sukses
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${deleteThreadProvider.data}'),
            backgroundColor: Colors.green,
          ),
        );

        // panggil get thread
        context.read<GetThreadProvider>().getThreads();
      }

      if (deleteThreadProvider.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${deleteThreadProvider.error}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Threads'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              context.read<GetThreadProvider>().getThreads();
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddThreadScreen()),
          );
        },
      ),
      body: Consumer<GetThreadProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (provider.error != null) {
            return Center(child: Text('Error: ${provider.error}'));
          }
          if (provider.data.isEmpty) {
            return Center(child: Text('Threads lagi kosong nich!'));
          }
          if (provider.data.isNotEmpty) {
            return ListView.builder(
              itemCount: provider.data.length,
              itemBuilder: (context, index) {
                final item = provider.data[index];
                return ListTile(
                  title: Text(item.title),
                  subtitle: Text(item.body),
                  leading: IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditThreadScreen(thread: item),
                        ),
                      );
                    },
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      context.read<DeleteThreadProvider>().deleteThread(
                        item.id,
                      );
                    },
                  ),
                );
              },
            );
          }

          return SizedBox();
        },
      ),
    );
  }
}
