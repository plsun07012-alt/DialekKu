import 'package:flutter/material.dart';
import '../models/learning_category.dart';
import 'pronunciation_lesson_screen.dart'; 

class CategorySelectionScreen extends StatelessWidget {
  final String dialectId;

  const CategorySelectionScreen({
    super.key,
    required this.dialectId,
  });

  @override
  Widget build(BuildContext context) {
    final categories = LearningCategory.all();
    
    // THIS FIXES THE BUG: Forces lowercase so "Foochow" and "foochow" both work
    final isFoochow = dialectId.toLowerCase() == 'foochow';

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Learning Categories',
          style: TextStyle(color: Color(0xFF3C3C3C), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF3C3C3C)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      
      // If it is NOT Foochow, show the coming soon message
      body: !isFoochow
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🔒', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 16),
                  Text(
                    'Lessons for this dialect are coming soon!',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
            )
          
          // If it IS Foochow, show the clickable categories
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE5E5E5), width: 2),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: const Color(0xFF58CC02).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(category.emoji, style: const TextStyle(fontSize: 28)),
                      ),
                    ),
                    title: Text(
                      category.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Text(category.description),
                    trailing: const Icon(Icons.arrow_forward_ios, color: Color(0xFF58CC02)),
                    
                    // DIRECT, FAIL-PROOF NAVIGATION
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PronunciationLessonScreen(
                            dialectId: dialectId,
                            categoryId: category.id,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}