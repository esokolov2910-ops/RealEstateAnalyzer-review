import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobile/providers/document_provider.dart';
import 'package:mobile/presentation/widgets/app_drawer.dart';
import 'dart:async';
import 'package:mobile/data/network/network_info.dart';

class DocumentListPage extends StatefulWidget {
  const DocumentListPage({super.key});

  @override
  State<DocumentListPage> createState() => _DocumentListPageState();
}

class _DocumentListPageState extends State<DocumentListPage> {
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _checkInternet();
    _loadDocuments();
  }

  Future<void> _loadDocuments() async {
    await Future.delayed(Duration.zero);

    if (!mounted) return;

    Provider.of<DocumentProvider>(
      context,
      listen: false,
    ).loadDocuments();
  }

  void _checkInternet() async {
    final hasInternet = await NetworkInfo().isConnected;

    if (!hasInternet && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Нет интернета. Показаны сохранённые документы.'),
        ),
      );
    }
  }

  String mapStatus(String status) {
    switch (status) {
      case 'done':
        return 'Завершено';
      case 'risk_found':
        return 'Обнаружен риск';
      case 'processing':
        return 'В обработке';
      default:
        return status;
    }
  }

  Color statusColor(String status) {
    switch (status) {
      case 'done':
        return Colors.black;
      case 'risk_found':
        return Colors.red;
      case 'processing':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DocumentProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF121216),
      drawer: const AppDrawer(current: DrawerSection.documents),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6F6F72),
        title: const Text('Документы'),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                const SizedBox(height: 10),

                // 🔍 ПОИСК
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      onChanged: (value) {
                        if (_debounce?.isActive ?? false) _debounce!.cancel();

                        _debounce =
                            Timer(const Duration(milliseconds: 500), () {
                          provider.setSearch(value);
                        });
                      },
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Поиск',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 📄 ТАБЛИЦА
                if (provider.documents.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'Нет документов',
                      style: TextStyle(color: Colors.white),
                    ),
                  )
                else
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6C6C6C),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        children: [
                          // HEADER
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: Colors.white24),
                              ),
                            ),
                            child: const Row(
                              children: [
                                Expanded(
                                    flex: 5,
                                    child: Text('Название',
                                        style:
                                            TextStyle(color: Colors.white70))),
                                Expanded(
                                    flex: 2,
                                    child: Text('Дата',
                                        style:
                                            TextStyle(color: Colors.white70))),
                                Expanded(
                                    flex: 3,
                                    child: Text('Статус',
                                        style:
                                            TextStyle(color: Colors.white70))),
                              ],
                            ),
                          ),

                          Expanded(
                            child: ListView.builder(
                              itemCount: provider.documents.length,
                              itemBuilder: (context, index) {
                                final doc = provider.documents[index];

                                return Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(color: Colors.white12),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.description,
                                          color: Colors.white70, size: 16),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        flex: 5,
                                        child: Text(
                                          doc['filename'],
                                          style: const TextStyle(
                                              color: Colors.white),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Text(
                                          doc['created_at'],
                                          style: const TextStyle(
                                              color: Colors.white),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: statusColor(doc['status']),
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                          child: Text(
                                            mapStatus(doc['status']),
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 10),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // 📊 ПАГИНАЦИЯ
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Показано ${provider.documents.length} из ${provider.total}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed:
                                provider.offset == 0 ? null : provider.prevPage,
                            child: const Text('Назад'),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: (provider.offset + provider.limit) >=
                                    provider.total
                                ? null
                                : provider.nextPage,
                            child: const Text('Вперёд'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
