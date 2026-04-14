import 'package:flutter/material.dart';

class AnalysisResultScreen extends StatelessWidget {
  final Map<String, dynamic> data;

  const AnalysisResultScreen({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final entities = data['entities'] ?? {};

    return Scaffold(
      backgroundColor: const Color(0xFF121216),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6B6B6B),
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text(
          'Данные о документе',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.person, color: Colors.white),
          )
        ],
      ),
      body: data['entities'] == null
          ? const Center(
              child: Text(
                'Ошибка анализа',
                style: TextStyle(color: Colors.white),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  // 📄 Карточка файла
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFBFBFBF),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white70),
                    ),
                    child: Column(
                      children: const [
                        Icon(Icons.description_outlined, size: 54, color: Colors.white),
                        SizedBox(height: 12),
                        Text(
                          'Документ загружен',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Статус: ЗАВЕРШЕНО',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // 📊 Данные OCR
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF121216),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white, width: 1.2),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                              child: Text(
                                'Извлеченные данные',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),

                            const SizedBox(height: 14),

                            const Text(
                              'Информация о недвижимости',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              'Адрес: ${entities['ADDRESS'] ?? 'не найдено'}',
                              style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              'Кадастровый номер:\n${entities['CADASTRAL_NUMBER'] ?? 'не найдено'}',
                              style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              'Площадь: ${entities['AREA'] ?? 'не найдено'}',
                              style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              'Тип: ${entities['PROPERTY_TYPE'] ?? 'не найдено'}',
                              style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              'Владелец: ${entities['BUYER_NAME'] ?? 'не найдено'}',
                              style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              'Стоимость: ${entities['PRICE'] ?? 'не найдено'}',
                              style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // 🔘 Кнопки
                  Row(
                    children: [
                      _ActionButton(title: 'редактировать'),
                      _ActionButton(title: 'скачать'),
                      _ActionButton(title: 'заново'),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String title;

  const _ActionButton({required this.title});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Colors.white),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ),
    );
  }
}