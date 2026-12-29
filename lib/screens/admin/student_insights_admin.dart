import 'package:flutter/material.dart';

import '../../models/student_insight.dart';
import '../../services/student_insight_service.dart';

class StudentInsightsAdmin extends StatefulWidget {
  const StudentInsightsAdmin({super.key});

  @override
  State<StudentInsightsAdmin> createState() => _StudentInsightsAdminState();
}

class _StudentInsightsAdminState extends State<StudentInsightsAdmin> {
  static const navy = Color(0xFF00184D);
  static const pink = Color(0xFFF55D95);
  static const lightText = Color(0xFF64748B);
  static const borderColor = Color(0xFFE2E8F0);

  final StudentInsightService _service = StudentInsightService();
  String _filter = 'All';

  Future<void> _openForm({StudentInsight? insight}) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => StudentInsightForm(insight: insight),
      ),
    );
  }

  Future<void> _deleteInsight(StudentInsight insight) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete student insight?'),
        content: Text(
          'Are you sure you want to permanently delete the insight from ${insight.studentName}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await _service.deleteInsight(insight.id);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to delete insight: $error')),
      );
    }
  }

  Future<void> _toggleFeatured(StudentInsight insight) async {
    try {
      await _service.setFeatured(insight, !insight.isFeatured);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(insight.isFeatured
              ? 'Removed from GUIDE highlights.'
              : 'Featured on the GUIDE page.'),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to update featured insight: $error')),
      );
    }
  }

  Future<void> _togglePublished(StudentInsight insight) async {
    try {
      await _service.setPublished(insight.id, !insight.isPublished);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to update publication status: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFCFD),
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text(
          'Manage Student Insights',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: StreamBuilder<List<StudentInsight>>(
        stream: _service.getAllInsights(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: pink),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Unable to load student insights.\n${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final allInsights = snapshot.data ?? <StudentInsight>[];
          final insights = allInsights.where((insight) {
            switch (_filter) {
              case 'Published':
                return insight.isPublished;
              case 'Drafts':
                return !insight.isPublished;
              default:
                return true;
            }
          }).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final header = const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Student Insights',
                              style: TextStyle(
                                color: navy,
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Add senior experiences and manage what students can see.',
                              style: TextStyle(color: lightText, fontSize: 14),
                            ),
                          ],
                        );
                        final button = FilledButton.icon(
                          onPressed: () => _openForm(),
                          style: FilledButton.styleFrom(
                            backgroundColor: pink,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 16,
                            ),
                          ),
                          icon: const Icon(Icons.add_rounded),
                          label: const Text(
                            'ADD INSIGHT',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                        );

                        if (constraints.maxWidth < 650) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [header, const SizedBox(height: 16), button],
                          );
                        }
                        return Row(
                          children: [
                            Expanded(child: header),
                            const SizedBox(width: 20),
                            button,
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 8,
                      children: ['All', 'Published', 'Drafts'].map((filter) {
                        final selected = _filter == filter;
                        return ChoiceChip(
                          label: Text(filter),
                          selected: selected,
                          selectedColor: pink,
                          labelStyle: TextStyle(
                            color: selected ? Colors.white : navy,
                            fontWeight: FontWeight.w700,
                          ),
                          onSelected: (_) => setState(() => _filter = filter),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      '${insights.length} ${insights.length == 1 ? 'insight' : 'insights'}',
                      style: const TextStyle(
                        color: lightText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (insights.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(40),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: borderColor),
                        ),
                        child: const Column(
                          children: [
                            Icon(Icons.chat_bubble_outline, color: pink, size: 38),
                            SizedBox(height: 12),
                            Text(
                              'No student insights here yet.',
                              style: TextStyle(
                                color: navy,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      ...insights.map(_insightCard),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _insightCard(StudentInsight insight) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _statusBadge(insight.specialization, const Color(0xFFFFF1F6), pink),
              if (insight.isFeatured)
                _statusBadge('Featured on GUIDE', const Color(0xFFEFF6FF), const Color(0xFF1D4ED8)),
              _statusBadge(
                insight.isPublished ? 'Published' : 'Draft',
                insight.isPublished
                    ? const Color(0xFFECFDF5)
                    : const Color(0xFFFFF7ED),
                insight.isPublished
                    ? const Color(0xFF047857)
                    : const Color(0xFFC2410C),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            insight.studentName,
            style: const TextStyle(
              color: navy,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            insight.shortInsight,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Color(0xFF334155), height: 1.5),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => _openForm(insight: insight),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Edit'),
              ),
              if (insight.isPublished)
                OutlinedButton.icon(
                  onPressed: () => _toggleFeatured(insight),
                  icon: Icon(insight.isFeatured ? Icons.star_rounded : Icons.star_border_rounded),
                  label: Text(insight.isFeatured ? 'Unfeature' : 'Feature on GUIDE'),
                ),
              OutlinedButton.icon(
                onPressed: () => _togglePublished(insight),
                icon: Icon(
                  insight.isPublished
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                label: Text(insight.isPublished ? 'Unpublish' : 'Publish'),
              ),
              IconButton(
                tooltip: 'Delete insight',
                onPressed: () => _deleteInsight(insight),
                color: Colors.redAccent,
                icon: const Icon(Icons.delete_outline_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String label, Color background, Color foreground) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class StudentInsightForm extends StatefulWidget {
  final StudentInsight? insight;

  const StudentInsightForm({super.key, this.insight});

  @override
  State<StudentInsightForm> createState() => _StudentInsightFormState();
}

class _StudentInsightFormState extends State<StudentInsightForm> {
  static const navy = Color(0xFF00184D);
  static const pink = Color(0xFFF55D95);

  final _formKey = GlobalKey<FormState>();
  final StudentInsightService _service = StudentInsightService();
  late final TextEditingController _nameController;
  late final TextEditingController _shortController;
  late final TextEditingController _fullController;
  String _specialization = 'Web Development';
  bool _published = false;
  bool _saving = false;

  bool get _isEditing => widget.insight != null;

  @override
  void initState() {
    super.initState();
    final insight = widget.insight;
    _nameController = TextEditingController(text: insight?.studentName ?? '');
    _shortController = TextEditingController(text: insight?.shortInsight ?? '');
    _fullController = TextEditingController(text: insight?.fullInsight ?? '');
    if (insight != null) {
      _specialization = insight.specialization;
      _published = insight.isPublished;
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final insight = StudentInsight(
      id: widget.insight?.id ?? '',
      studentName: _nameController.text.trim(),
      specialization: _specialization,
      shortInsight: _shortController.text.trim(),
      fullInsight: _fullController.text.trim(),
      isPublished: _published,
      createdAt: widget.insight?.createdAt,
    );

    try {
      if (_isEditing) {
        await _service.updateInsight(insight);
      } else {
        await _service.addInsight(insight);
      }
      if (!mounted) return;
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to save insight: $error')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _shortController.dispose();
    _fullController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFCFD),
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: Text(_isEditing ? 'Edit Student Insight' : 'Add Student Insight'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _field(
                    controller: _nameController,
                    label: 'Student name',
                    hint: 'e.g. Name or Anonymous',
                  ),
                  const SizedBox(height: 18),
                  DropdownButtonFormField<String>(
                    initialValue: _specialization,
                    decoration: const InputDecoration(
                      labelText: 'Specialization',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Web Development', child: Text('Web Development')),
                      DropdownMenuItem(value: 'Mobile App Development', child: Text('Mobile App Development')),
                      DropdownMenuItem(value: 'Cybersecurity', child: Text('Cybersecurity')),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => _specialization = value);
                    },
                  ),
                  const SizedBox(height: 18),
                  _field(
                    controller: _shortController,
                    label: 'Short insight / preview',
                    hint: 'A concise summary shown on the card before Read more.',
                    maxLines: 4,
                  ),
                  const SizedBox(height: 18),
                  _field(
                    controller: _fullController,
                    label: 'Full student response',
                    hint: 'Paste the complete response here. Keep paragraph breaks where needed.',
                    maxLines: 14,
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: pink,
                    title: const Text('Publish this insight'),
                    subtitle: const Text('Published insights are visible to students.'),
                    value: _published,
                    onChanged: (value) => setState(() => _published = value),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: pink,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    icon: _saving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.save_outlined),
                    label: Text(_saving ? 'Saving...' : 'Save Insight'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      minLines: maxLines == 1 ? 1 : null,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        alignLabelWithHint: maxLines > 1,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'This field is required.';
        }
        return null;
      },
    );
  }
}
