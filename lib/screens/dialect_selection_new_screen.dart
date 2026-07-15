import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../models/dialect.dart';
import '../models/language_origin.dart';
import 'category_selection_screen.dart'; // Direct import to link screens cleanly

class DialectSelectionNewScreen extends StatelessWidget {
  final String originId;

  const DialectSelectionNewScreen({
    super.key,
    required this.originId,
  });

  @override
  Widget build(BuildContext context) {
    final origin = LanguageOrigin.getById(originId);
    if (origin == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Invalid origin selected')),
      );
    }

    final allDialects = Dialect.all();
    final selectedDialects = allDialects
        .where((d) => origin.dialects.contains(d.id))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Select ${origin.name} Dialect',
          style: const TextStyle(
            color: Color(0xFF3C3C3C),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF3C3C3C)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Available dialects from ${origin.name}',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: selectedDialects.length,
                itemBuilder: (context, index) {
                  final dialect = selectedDialects[index];
                  return _buildDialectCard(context, dialect);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDialectCard(BuildContext context, Dialect dialect) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E5E5),
          width: 2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {
            // 1. Save dialect selection
            context.read<AppState>().selectDialect(dialect.id);
            
            // 2. FIXED: Pure direct route bypassing the broken named route cache
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => CategorySelectionScreen(
                  dialectId: dialect.id,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Icon
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFF58CC02).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      dialect.icon,
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Title & Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dialect.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3C3C3C),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${dialect.nativeName} • ${dialect.region}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                // Arrow
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF58CC02),
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
