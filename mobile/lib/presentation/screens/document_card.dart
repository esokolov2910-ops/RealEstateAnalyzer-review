import 'package:flutter/material.dart';
import '../../domain/models/document.dart';

class DocumentCard extends StatelessWidget {
  final RealEstateDocument doc;
  final VoidCallback onDelete;

  const DocumentCard({
    super.key,
    required this.doc,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(doc.title),
        subtitle: Text(doc.address),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
