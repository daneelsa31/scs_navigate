import 'package:flutter/material.dart';

import '../models/student_insight.dart';
import '../services/student_insight_service.dart';
import '../widgets/student_insight_card.dart';

class AllStudentInsightsPage extends StatefulWidget {
  const AllStudentInsightsPage({super.key});

  @override
  State<AllStudentInsightsPage> createState() =>
      _AllStudentInsightsPageState();
}

class _AllStudentInsightsPageState extends State<AllStudentInsightsPage> {
  static const Color navy = Color(0xFF071E4B);
  static const Color pink = Color(0xFFF55D95);

  final StudentInsightService _service = StudentInsightService();
  String _selectedFilter = 'All';

  static const List<String> _filters = [
    'All',
    'Web Development',
    'Mobile App Development',
    'Cybersecurity',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: navy,
        elevation: 0,
        title: const Text(
          'Student Insights',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Learn from fellow SCS students',
                  style: TextStyle(
                    color: navy,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Explore their experiences, advice, and perspectives on each specialization.',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filters.map((filter) {
                      final selected = _selectedFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(filter),
                          selected: selected,
                          onSelected: (_) {
                            setState(() => _selectedFilter = filter);
                          },
                          selectedColor: pink.withValues(alpha: 0.16),
                          checkmarkColor: pink,
                          labelStyle: TextStyle(
                            color: selected ? navy : const Color(0xFF64748B),
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w500,
                          ),
                          side: BorderSide(
                            color: selected
                                ? pink.withValues(alpha: 0.65)
                                : const Color(0xFFDCE5EF),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: StreamBuilder<List<StudentInsight>>(
                    stream: _service.getPublishedInsights(
                      specialization:
                          _selectedFilter == 'All' ? null : _selectedFilter,
                    ),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(color: pink),
                        );
                      }

                      if (snapshot.hasError) {
                        return const Center(
                          child: Text(
                            'Student insights could not be loaded. Please try again later.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFF64748B)),
                          ),
                        );
                      }

                      final insights = snapshot.data ?? <StudentInsight>[];
                      if (insights.isEmpty) {
                        return Center(
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFDCE5EF),
                              ),
                            ),
                            child: Text(
                              _selectedFilter == 'All'
                                  ? 'No student insights have been published yet.'
                                  : 'No published insights are available for $_selectedFilter yet.',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                height: 1.5,
                              ),
                            ),
                          ),
                        );
                      }

                      return LayoutBuilder(
                        builder: (context, constraints) {
                          final crossAxisCount =
                              constraints.maxWidth >= 850 ? 2 : 1;
                          return GridView.builder(
                            itemCount: insights.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                              mainAxisExtent: 220,
                            ),
                            itemBuilder: (context, index) {
                              return StudentInsightCard(
                                insight: insights[index],
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
