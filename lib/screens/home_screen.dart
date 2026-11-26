
import 'package:flutter/material.dart';
import '../models/target.dart';
import '../services/target_service.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final void Function(String, bool) onSettingsChanged;

  const HomeScreen({
    super.key,
    required this.userName,
    required this.onSettingsChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TargetService _targetService = TargetService();

  List<Target> _targets = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTargets();
  }

  Future<void> _loadTargets() async {
    final targets = await _targetService.getTargets();

    if (!mounted) return;

    setState(() {
      _targets = targets;
      _isLoading = false;
    });
  }

  Future<void> _addTarget() async {
    final controller = TextEditingController();
    DateTime? deadline;

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Tambah Target Belajar'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: 'Judul Target',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: dialogContext,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                      );

                      if (picked != null) {
                        setDialogState(() {
                          deadline = picked;
                        });
                      }
                    },
                    icon: const Icon(Icons.calendar_today),
                    label: Text(
                      deadline == null
                          ? 'Pilih Tenggat'
                          : '${deadline!.day}/${deadline!.month}/${deadline!.year}',
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (controller.text.trim().isNotEmpty) {
                      Navigator.pop(
                        dialogContext,
                        controller.text.trim(),
                      );
                    }
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );

    if (!mounted) {
      controller.dispose();
      return;
    }

    if (result != null) {
      final target = Target(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        judul: result,
        tenggat: deadline,
      );

      await _targetService.addTarget(target);
      await _loadTargets();
    }

    controller.dispose();
  }

  Future<void> _toggleTarget(Target target, bool? value) async {
    target.selesai = value ?? false;

    await _targetService.updateTarget(target);
    await _loadTargets();
  }

  Future<void> _deleteTarget(Target target) async {
    await _targetService.deleteTarget(target.id);
    await _loadTargets();
  }

  Future<void> _openSettings() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SettingsScreen(
          onSettingsChanged: widget.onSettingsChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final completedCount =
        _targets.where((target) => target.selesai).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('TargetBelajar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _openSettings,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTarget,
        child: const Icon(Icons.add),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Halo, ${widget.userName}!',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Target selesai: $completedCount dari ${_targets.length}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Daftar Target Belajar',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: _targets.isEmpty
                        ? const Center(
                            child: Text(
                              'Belum ada target belajar.\nTekan tombol + untuk menambahkan.',
                              textAlign: TextAlign.center,
                            ),
                          )
                        : ListView.builder(
                            itemCount: _targets.length,
                            itemBuilder: (context, index) {
                              final target = _targets[index];

                              return Card(
                                child: ListTile(
                                  leading: Checkbox(
                                    value: target.selesai,
                                    onChanged: (value) {
                                      _toggleTarget(target, value);
                                    },
                                  ),
                                  title: Text(
                                    target.judul,
                                    style: TextStyle(
                                      decoration: target.selesai
                                          ? TextDecoration.lineThrough
                                          : TextDecoration.none,
                                    ),
                                  ),
                                  subtitle: Text(
                                    target.tenggat == null
                                        ? 'Tanpa tenggat'
                                        : 'Tenggat: ${target.tenggat!.day}/${target.tenggat!.month}/${target.tenggat!.year}',
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                    ),
                                    onPressed: () {
                                      _deleteTarget(target);
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}
