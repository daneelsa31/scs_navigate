import 'package:flutter/material.dart';
import '../widgets/guide_cards.dart';
import '../models/specialization.dart';
import '../data/specializations_data.dart';
import '../models/student_insight.dart';
import '../services/student_insight_service.dart';
import '../widgets/student_insight_card.dart';
import 'all_student_insights_page.dart';
class GuideView extends StatefulWidget {
  final void Function(Specialization) onSpecializationTap;
  const GuideView({super.key, required this.onSpecializationTap});
  @override
  State<GuideView> createState() => _GuideViewState();
}
class _GuideViewState extends State<GuideView> {
  String _selectedProgram = 'BSIT';
  final Set<int> _expandedFaqs = <int>{};
  bool _showAllFaqs = false;
  bool _showAllComparisonRows = false;

  final GlobalKey _webSpecializationKey = GlobalKey();
  final GlobalKey _mobileSpecializationKey = GlobalKey();
  final GlobalKey _cybersecuritySpecializationKey = GlobalKey();
  final GlobalKey _professionalElectiveKey = GlobalKey();

  void _scrollToKey(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) return;

    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOutCubic,
      alignment: 0.06,
    );
  }

  void _scrollToSpecialization(String specialization) {
    switch (specialization) {
      case 'Web Development':
        _scrollToKey(_webSpecializationKey);
        break;
      case 'Mobile App Development':
        _scrollToKey(_mobileSpecializationKey);
        break;
      case 'Cybersecurity':
        _scrollToKey(_cybersecuritySpecializationKey);
        break;
    }
  }
  @override
Widget build(BuildContext context) {
  return Container(
    width: double.infinity,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFFFF7FA),
          Color(0xFFFFFBFD),
          Color(0xFFFFF4F8),
        ],
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildGuideHeader(),
        const SizedBox(height: 24),
        _buildProgramPathwaySection(),
        const SizedBox(height: 18),
        _buildGuideDisclaimer(),
        const SizedBox(height: 38),
        _buildSpecializationsSection(),
        const SizedBox(height: 22),
        _buildComparisonSection(),
        const SizedBox(height: 38),
        _buildFaqSection(),
        const SizedBox(height: 38),
        _buildStudentInsightsSection(),
        const SizedBox(height: 20),
      ],
    ),
  );
}
  // ============================================================
  // GUIDE HEADER
  // ============================================================
  Widget _buildGuideHeader() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 760;
        return Container(
          width: double.infinity,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFF55D95).withValues(alpha: 0.09),
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/guide_background.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFFFF9FC),
                            Color(0xFFFFE4EF),
                            Color(0xFFFCC5D9),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Colors.white.withValues(alpha: 0.93),
                        Colors.white.withValues(alpha: 0.76),
                        const Color(0xFFF55D95).withValues(alpha: 0.08),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : 36,
                  vertical: isMobile ? 30 : 38,
                ),
                child: isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildGuideHeroText(isMobile: true),
                          const SizedBox(height: 24),
                          _buildGuideInfoCard(),
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 6,
                            child: _buildGuideHeroText(isMobile: false),
                          ),
                          const SizedBox(width: 36),
                          Expanded(flex: 4, child: _buildGuideInfoCard()),
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
  Widget _buildGuideHeroText({required bool isMobile}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 3,
              decoration: BoxDecoration(
                color: const Color(0xFFF55D95),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'SCS GUIDE',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: Color(0xFFF55D95),
                letterSpacing: 1.7,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: isMobile ? 37 : 48,
              fontWeight: FontWeight.w800,
              height: 1.03,
              letterSpacing: -1.4,
              color: const Color(0xFF071E4B),
            ),
            children: const [
              TextSpan(text: 'Understand the Specializations\n'),
              TextSpan(
                text: 'and Your Academic Roadmap',
                style: TextStyle(color: Color(0xFFF55D95)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 650),
          child: Text(
            'Understand your program pathway, explore and compare the different IT specializations, '
            'and prepare for the academic choices that will help you decide which specialization fits you best.',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF64748B),
              height: 1.55,
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildGuideInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.80),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.92)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF55D95).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFFDD9E5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.school_rounded,
              color: Color(0xFFF55D95),
              size: 25,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Did you know?',
                  style: TextStyle(
                    color: Color(0xFF071E4B),
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'During the 2nd semester of your 2nd year, some SCS programs begin '
                  'choosing their specialization or academic pathway.',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  // ============================================================
  // PROGRAM PATHWAY
  // ============================================================
  Widget _buildProgramPathwaySection() {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF071E4B), Color(0xFF0B2A66)],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFF55D95).withValues(alpha: 0.18),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF071E4B).withValues(alpha: 0.14),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -70,
            top: -90,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF55D95).withValues(alpha: 0.09),
              ),
            ),
          ),
          Positioned(
            left: -60,
            bottom: -100,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.035),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isSmall = constraints.maxWidth < 700;
                    final programButtons = Wrap(
                      spacing: 9,
                      runSpacing: 9,
                      children: ['BSIT', 'BSCS', 'BSIS', 'ACT', 'BSGD'].map((
                        program,
                      ) {
                        final isSelected = _selectedProgram == program;
                        return InkWell(
                          onTap: () {
                            setState(() {
                              _selectedProgram = program;
                            });
                          },
                          borderRadius: BorderRadius.circular(22),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 17,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFFF55D95)
                                  : Colors.white.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFFF55D95)
                                    : Colors.white.withValues(alpha: 0.10),
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: const Color(
                                          0xFFF55D95,
                                        ).withValues(alpha: 0.22),
                                        blurRadius: 14,
                                        offset: const Offset(0, 5),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Text(
                              program,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white70,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                    final title = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFF55D95,
                            ).withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: const Icon(
                            Icons.school_rounded,
                            color: Color(0xFFFD73A6),
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 11),
                        const Text(
                          'PROGRAM PATHWAY',
                          style: TextStyle(
                            color: Color(0xFFFD73A6),
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    );
                    if (isSmall) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          title,
                          const SizedBox(height: 18),
                          programButtons,
                        ],
                      );
                    }
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        title,
                        const SizedBox(width: 24),
                        Flexible(child: programButtons),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  _getProgramTitle(_selectedProgram),
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 9),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Text(
                    _getProgramDescription(_selectedProgram),
                    style: const TextStyle(
                      color: Color(0xFFC9D5E8),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.075),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  child: _selectedProgram == 'ACT' || _selectedProgram == 'BSGD'
                      ? _buildNonSpecializationPathway()
                      : _buildSpecializationPathway(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildSpecializationPathway() {
    final specializations = _getProgramSpecializations(_selectedProgram);
    final note = _getProgramNote(_selectedProgram);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'PATHWAY RULE',
          style: TextStyle(
            color: Color.fromARGB(153, 240, 239, 239),
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _getPathwayRule(_selectedProgram),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            height: 1.4,
          ),
        ),
        if (note.isNotEmpty) ...[
          const SizedBox(height: 10),
          Tooltip(
            message: 'Go to Professional Elective',
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: InkWell(
                onTap: () => _scrollToKey(_professionalElectiveKey),
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline,
                        size: 16,
                        color: Color(0xFFF59E0B),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            style: const TextStyle(
                              color: Color(0xFFF59E0B),
                              fontSize: 12,
                              height: 1.4,
                            ),
                            children: _buildProgramNoteSpans(note),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_downward_rounded,
                        size: 15,
                        color: Color(0xFFF59E0B),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 18),
        const Text(
          'AVAILABLE IT SPECIALIZATIONS',
          style: TextStyle(
            color: Colors.white60,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: specializations.map((spec) {
            return Tooltip(
              message: 'Go to $spec',
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: InkWell(
                  onTap: () => _scrollToSpecialization(spec),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF55D95).withValues(alpha: 0.2),
                      border: Border.all(color: const Color(0xFFF55D95)),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '✓ $spec',
                          style: const TextStyle(
                            color: Color(0xFFFD73A6),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.arrow_downward_rounded,
                          size: 14,
                          color: Color(0xFFFD73A6),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
  Widget _buildNonSpecializationPathway() {
    final isAct = _selectedProgram == 'ACT';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'PROGRAM PATHWAY',
          style: TextStyle(
            color: Color.fromARGB(153, 240, 239, 239),
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.check_circle_outline_rounded,
              color: Color(0xFFF55D95),
              size: 18,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                isAct
                    ? 'Follow the prescribed ACT curriculum.'
                    : 'Follow the prescribed Game Development curriculum.',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          'IT SPECIALIZATION',
          style: TextStyle(
            color: Color.fromARGB(153, 240, 239, 239),
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Not required for this program.',
          style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
        ),
        const SizedBox(height: 18),
        const Text(
          'PROFESSIONAL ELECTIVE',
          style: TextStyle(
            color: Color.fromARGB(153, 240, 239, 239),
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Not required for this program.',
          style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
        ),
      ],
    );
  }
  // ============================================================
  // SPECIALIZATIONS
  // ============================================================
  Widget _buildSpecializationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'What do you want to explore?',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Discover SCS specializations, program rules, career outlooks, and student insights.',
          style: TextStyle(fontSize: 14, color: Color(0xFF64748B)),
        ),
        const SizedBox(height: 24),
        const Text(
          'PRIMARY IT SPECIALIZATIONS YOU CAN CHOOSE FROM',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Color(0xFF94A3B8),
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),
        // --------------------------------------------------------
        // PRIMARY SPECIALIZATIONS
        // --------------------------------------------------------
        LayoutBuilder(
          builder: (context, constraints) {
            final isSmall = constraints.maxWidth < 700;
            final card1 = Container(
              key: _webSpecializationKey,
              child: SpecCard(
                icon: webDevelopmentSpec.icon,
                imagePath: 'assets/images/specializations/web_development.png',
                title: webDevelopmentSpec.title,
                description:
                    'Build websites. Build applications. Build solutions.',
                actionText: 'EXPLORE WEB DEVELOPMENT →',
                onTap: () {
                  widget.onSpecializationTap(webDevelopmentSpec);
                },
              ),
            );

            final card2 = Container(
              key: _mobileSpecializationKey,
              child: SpecCard(
                icon: mobileDevelopmentSpec.icon,
                imagePath: 'assets/images/specializations/mobile_development.png',
                title: mobileDevelopmentSpec.title,
                description:
                    'Create cross-platform apps and interactive mobile experiences.',
                actionText: 'EXPLORE MOBILE APP DEVELOPMENT →',
                onTap: () {
                  widget.onSpecializationTap(mobileDevelopmentSpec);
                },
              ),
            );

            final card3 = Container(
              key: _cybersecuritySpecializationKey,
              child: SpecCard(
                icon: cybersecuritySpec.icon,
                imagePath: 'assets/images/specializations/cybersecurity.png',
                title: cybersecuritySpec.title,
                description:
                    'Protect networks, systems, and data from cyber threats.',
                actionText: 'EXPLORE CYBERSECURITY →',
                onTap: () {
                  widget.onSpecializationTap(cybersecuritySpec);
                },
              ),
            );
            if (isSmall) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  card1,
                  const SizedBox(height: 16),
                  card2,
                  const SizedBox(height: 16),
                  card3,
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: card1),
                const SizedBox(width: 16),
                Expanded(child: card2),
                const SizedBox(width: 16),
                Expanded(child: card3),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        // --------------------------------------------------------
        // PROFESSIONAL ELECTIVE
        // --------------------------------------------------------
        Container(
          key: _professionalElectiveKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PROFESSIONAL ELECTIVE',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF94A3B8),
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 16),
              _buildProfessionalElectiveCard(),
            ],
          ),
        ),
      ],
    );
  }
  Widget _buildProfessionalElectiveCard() {
    return Align(
      alignment: Alignment.centerLeft,
      child: InkWell(
        onTap: _showProfessionalElectiveDialog,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 480,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7FA),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFF55D95).withValues(alpha: 0.25),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFDD9E5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'COURSE OPTION',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFF55D95),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Row(
                children: [
                  Icon(
                    Icons.menu_book_outlined,
                    color: Color(0xFFF55D95),
                    size: 24,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Professional Elective',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'An elective course option that may be taken depending on '
                'your program requirements and available SCS offerings.',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF64748B),
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: _showProfessionalElectiveDialog,
                icon: const Icon(Icons.info_outline_rounded, size: 16),
                label: const Text(
                  'View Details',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFFF55D95),
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _showProfessionalElectiveDialog() {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.4),
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDD9E5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.menu_book_outlined,
                            color: Color(0xFFF55D95),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Professional Elective',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // WHAT IS IT?
                    const Text(
                      'What is it?',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'The Professional Elective is an academic course option that '
                      'allows students to explore an additional area of learning '
                      'outside the main IT specializations. Its subject or focus '
                      'may vary depending on the curriculum and the faculty '
                      'offering for a particular academic year or term.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF64748B),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'It serves as another structured learning option within the '
                      'program. It allows students to explore a different area of '
                      'computing while still meeting the academic requirements '
                      'of their degree.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF64748B),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // WHO MAY TAKE IT?
                    const Text(
                      'Who may take it?',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const _ElectiveBullet(
                      text:
                          'BSIT students who choose only one IT specialization',
                    ),
                    const _ElectiveBullet(
                      text:
                          'BSCS and BSIS students who do not choose an IT specialization',
                    ),
                    const SizedBox(height: 20),
                    // CURRENT PROFESSIONAL ELECTIVE OFFERING
                    const Text(
                      'Current Offering: AIoT',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'For the current offering, the Professional Elective focuses on '
                      'AIoT (Artificial Intelligence of Things), which combines '
                      'connected devices with intelligent systems. It explores '
                      'how devices can collect data, communicate with one another, '
                      'and use intelligent processing to support automation, '
                      'monitoring, and smarter decision-making. This is the current '
                      'offering and may change in future curriculum offerings.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF64748B),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // WHY IS IT PART OF THE PROGRAM?
                    const Text(
                      'Why is it part of the program?',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'The Professional Elective gives students another way to '
                      'broaden their technical exposure while completing the '
                      'required academic units of their program. It provides a '
                      'distinct learning experience from the main specialization '
                      'tracks rather than simply acting as a replacement for them.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF64748B),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 18),
                    // NOTE
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF7FA),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Professional Elective requirements are based on the '
                        'student\'s program pathway and the current SCS curriculum.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9D174D),
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
  // ============================================================
  // COMPARISON
  // ============================================================
  Widget _buildComparisonSection() {
    final rows = [
      [
        'Best For Students Who...',
        'Enjoy building websites, working with both design and programming, and connecting pages to databases.',
        'Enjoy creating apps, designing screens, and building features people can use on phones or other devices.',
        'Enjoy investigating problems, learning how systems work, and understanding how attacks can be prevented.',
      ],
      [
        'Main Focus',
        'Building websites and web applications, from the visible interface to the server and database.',
        'Building cross-platform mobile applications using Flutter and connecting them to online services and databases.',
        'Learning how systems and networks are attacked, monitored, protected, and investigated.',
      ],
      [
        'Programming Intensity',
        'High — frequent coding, debugging, and web application projects.',
        'High — frequent Flutter/Dart coding, app logic, testing, and project work.',
        'Medium to High — scripting, technical labs, troubleshooting, and security exercises.',
      ],
      [
        'UI / Design Focus',
        'Medium to High — creating web pages, layouts, forms, and user interfaces.',
        'High — designing app screens, layouts, interactions, and responsive interfaces.',
        'Low — more focused on systems, networks, investigation, and security than interface design.',
      ],
      [
        'Networking / Systems Focus',
        'Medium — includes web servers, databases, and how web applications communicate.',
        'Low to Medium — mostly focused on apps, APIs, databases, maps, and online services.',
        'High — strong focus on networks, Linux, system behavior, monitoring, and security.',
      ],
      [
        'Typical Projects / Activities',
        'Websites, PHP/MySQL systems, database-connected applications, and Laravel projects.',
        'Flutter apps, login systems, maps, database-connected apps, AI-enabled features, and complete mobile projects.',
        'Security labs, network analysis, vulnerability testing, incident investigation, and attack-and-defense exercises.',
      ],
      [
        'Possible Career Directions',
        'Web Developer, Front-End Developer, Back-End Developer, Full-Stack Developer, PHP/Laravel Developer.',
        'Flutter Developer, Mobile App Developer, Cross-Platform Developer, Mobile UI Developer, Software Developer.',
        'Cybersecurity Analyst, SOC Analyst, Junior Penetration Tester, Incident Response Analyst, Digital Forensics Analyst.',
      ],
      [
        'Primary Technologies',
        'HTML, CSS, JavaScript, PHP, MySQL, Laravel, Apache / Nginx.',
        'Flutter, Dart, Git & GitHub, Supabase, REST APIs, Mapbox, Firebase, TensorFlow Lite.',
        'Linux, Kali Linux, Nmap, Wireshark, Burp Suite, Metasploit.',
      ],
    ];
    final visibleRows = _showAllComparisonRows ? rows : rows.take(4).toList();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('⚖️', style: TextStyle(fontSize: 18)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Can't decide? Compare them.",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Compare the specializations based on what students usually want to know before choosing.',
            style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 18),
          // HEADER
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: const BoxDecoration(color: Color(0xFFF8FAFC)),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'CRITERIA',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Web Development',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Mobile App Development',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Cybersecurity',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // ROWS
          ...visibleRows.map((row) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      row[0],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    flex: 3,
                    child: Text(
                      row[1],
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF334155),
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    flex: 3,
                    child: Text(
                      row[2],
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF334155),
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    flex: 3,
                    child: Text(
                      row[3],
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF334155),
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 8),
          Center(
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  _showAllComparisonRows = !_showAllComparisonRows;
                });
              },
              icon: Icon(
                _showAllComparisonRows
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                size: 18,
              ),
              label: Text(
                _showAllComparisonRows ? 'See less' : 'See more',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFFF55D95),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  // ============================================================
  // FAQ
  // ============================================================
  Widget _buildFaqSection() {
    final faqs = [
      {
        'question': 'When do I choose my specialization?',
        'answer':
            'You choose your specialization upon enrollment, which start in 2nd Year, 2nd Semester. Follow the schedule and instructions provided by SCS for the official selection process.',
      },
      {
        'question': 'How many semesters will I take my chosen specialization?',
        'answer':
            'A specialization is taken for 3 semesters. The Professional Elective also runs for 3 semesters.',
      },
      {
        'question':
            'Where can I see the specialization and Professional Elective subjects in my prospectus?',
        'answer':
            'Look for subjects labeled SP-ELEC or Professional Elective. These begin in 2nd Year, 2nd Semester and continue until 3rd Year, 2nd Semester.',
      },
      {
        'question': 'Can I shift to another specialization?',
        'answer':
            'Yes. However, if you shift to another specialization, you will need to start from its first specialization subject, such as SP-ELEC 1.',
      },
      {
        'question': 'Do I have to take a Professional Elective?',
        'answer':
            'It depends on your program and specialization choice. BSIT students who take only one specialization also take the Professional Elective. BSCS and BSIS students take it if they do not choose an IT specialization. BSGD and ACT students do not take it.',
      },
      {
        'question': 'Can I take two specializations?',
        'answer':
            'BSIT students may take up to two IT specializations. BSCS and BSIS students may take up to one. BSGD and ACT students do not take an IT specialization.',
      },
      {
        'question': 'What if I do not choose a specialization?',
        'answer':
            'For BSCS and BSIS, the Professional Elective serves as the alternative. BSIT students are expected to take at least one specialization.',
      },
      {
        'question': 'Do BSGD and ACT students need to choose a specialization?',
        'answer':
            'No. BSGD and ACT follow their prescribed curriculum and do not choose from the Web Development, Mobile App Development, or Cybersecurity tracks.',
      },
      {
        'question': 'Is the Professional Elective another specialization?',
        'answer':
            'No. The Professional Elective is separate from the Web Development, Mobile App Development, and Cybersecurity specialization tracks.',
      },
      {
        'question': 'How many subjects are there in one specialization?',
        'answer':
            'Each specialization consists of three SP-ELEC subjects, taken across three semesters.',
      },
      {
        'question':
            'What if GUIDE and my prospectus show different information?',
        'answer':
            'Follow the latest official prospectus and SCS guidance. GUIDE is intended to help you understand your options, but official academic records and SCS policies remain the final basis.',
      },
    ];
    final visibleCount = _showAllFaqs ? faqs.length : 3;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '❓ Frequently Asked Questions',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Click on a question to view the answer.',
            style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 18),
          ...List.generate(visibleCount, (index) {
            final faq = faqs[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildFaqItem(
                index: index,
                question: faq['question']!,
                answer: faq['answer']!,
              ),
            );
          }),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFFDD9E5)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.help_outline_rounded,
                  color: Color(0xFFF55D95),
                  size: 19,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                        height: 1.45,
                      ),
                      children: [
                        TextSpan(
                          text: 'Have another question? ',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        TextSpan(
                          text:
                              'For questions not covered here, please contact the SCS Office for official guidance.',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  _showAllFaqs = !_showAllFaqs;
                });
              },
              icon: Icon(
                _showAllFaqs
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                size: 18,
              ),
              label: Text(
                _showAllFaqs ? 'See less' : 'See more',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFFF55D95),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildFaqItem({
    required int index,
    required String question,
    required String answer,
  }) {
    final isExpanded = _expandedFaqs.contains(index);
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () {
          setState(() {
            if (isExpanded) {
              _expandedFaqs.remove(index);
            } else {
              _expandedFaqs.add(index);
            }
          });
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: isExpanded ? const Color(0xFFF8FAFC) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isExpanded
                  ? const Color(0xFFFB9DBD)
                  : const Color(0xFFE2E8F0),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      question,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 20,
                    color: const Color(0xFF64748B),
                  ),
                ],
              ),
              if (isExpanded) ...[
                const SizedBox(height: 12),
                Text(
                  answer,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748B),
                    height: 1.5,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
  // ============================================================
  // STUDENT INSIGHTS
  // ============================================================
  

Widget _buildStudentInsightsSection() {
  final insightService = StudentInsightService();

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Expanded(
            child: Text(
              '💬 Student Insights',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AllStudentInsightsPage(),
                ),
              );
            },
            icon: const Icon(Icons.arrow_forward_rounded, size: 16),
            label: const Text('View all'),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFF55D95),
              textStyle: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      const SizedBox(height: 4),
      const Text(
        'What SCS students wish they knew earlier.',
        style: TextStyle(
          fontSize: 13,
          color: Color(0xFF64748B),
        ),
      ),
      const SizedBox(height: 16),
      StreamBuilder<List<StudentInsight>>(
        stream: insightService.getFeaturedInsights(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFF55D95),
                ),
              ),
            );
          }

          if (snapshot.hasError) {
            return _buildInsightsMessage(
              'Student insights could not be loaded right now. Please try again later.',
            );
          }

          final insights = snapshot.data ?? <StudentInsight>[];
          if (insights.isEmpty) {
            return _buildInsightsMessage(
              'Featured student insights will appear here once selected by the GUIDE administrators.',
            );
          }

          final previewInsights = insights.take(3).toList();

          return LayoutBuilder(
            builder: (context, constraints) {
              final isSmall = constraints.maxWidth < 700;
              if (isSmall) {
                return Column(
                  children: previewInsights
                      .map(
                        (insight) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: StudentInsightCard(insight: insight),
                        ),
                      )
                      .toList(),
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: previewInsights
                    .map(
                      (insight) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: StudentInsightCard(insight: insight),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          );
        },
      ),
    ],
  );
}

Widget _buildGuideDisclaimer() {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.symmetric(horizontal: 2),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF7FA),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFF3C5D5)),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.info_outline_rounded, color: Color(0xFFF55D95), size: 19),
            SizedBox(width: 8),
            Text(
              'A Note About This Guide',
              style: TextStyle(
                color: Color(0xFF071E4B),
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        SizedBox(height: 9),
        Text(
          'The information presented in GUIDE is intended to serve as a supplementary reference for SCS students exploring their specialization options. It is based on available and reliable sources, as well as the accumulated knowledge, experiences, and insights shared by senior students from previous academic years. While efforts have been made to provide accurate and helpful information, some details may change depending on curriculum updates and departmental guidelines. Students are encouraged to consult the SCS Department and its authorized faculty representatives for official and up-to-date information before making their specialization decisions.',
          style: TextStyle(
            color: Color(0xFF64748B),
            fontSize: 12,
            height: 1.55,
          ),
        ),
      ],
    ),
  );
}

Widget _buildInsightsMessage(String message) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF7FA),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFDCE5EF)),
    ),
    child: Text(
      message,
      style: const TextStyle(
        fontSize: 13,
        color: Color(0xFF64748B),
        height: 1.5,
      ),
    ),
  );
}

  // ============================================================
  // PROGRAM INFORMATION
  // ============================================================
  String _getProgramTitle(String program) {
    switch (program) {
      case 'BSIT':
        return 'Bachelor of Science in Information Technology (BSIT)';
      case 'BSCS':
        return 'Bachelor of Science in Computer Science (BSCS)';
      case 'BSIS':
        return 'Bachelor of Science in Information Systems (BSIS)';
      case 'ACT':
        return 'Associate in Computer Technology (ACT)';
      case 'BSGD':
        return 'Bachelor of Science in Game Development (BSGD)';
      default:
        return '';
    }
  }
  String _getProgramDescription(String program) {
    switch (program) {
      case 'BSIT':
        return 'Focuses on computing infrastructure, software development, and systems administration.';
      case 'BSCS':
        return 'Focuses on computing theories, algorithmic foundations, and advanced software engineering.';
      case 'BSIS':
        return 'Integrates information technology solutions with business processes to help organizations achieve strategic goals.';
      case 'ACT':
        return 'Two-year practical program covering essential software development and IT infrastructure basics.';
      case 'BSGD':
        return 'Follows a prescribed curriculum focused on game development and related computing subjects.';
      default:
        return '';
    }
  }
  List<InlineSpan> _buildProgramNoteSpans(String note) {
    const phrase = 'Professional Elective';
    final index = note.indexOf(phrase);

    if (index == -1) {
      return [TextSpan(text: note)];
    }

    final before = note.substring(0, index);
    final after = note.substring(index + phrase.length);

    return [
      TextSpan(text: before),
      const TextSpan(
        text: phrase,
        style: TextStyle(
          decoration: TextDecoration.underline,
          decorationColor: Color(0xFFF59E0B),
          decorationThickness: 1.2,
        ),
      ),
      TextSpan(text: after),
    ];
  }

  List<String> _getProgramSpecializations(String program) {
    switch (program) {
      case 'BSIT':
      case 'BSCS':
      case 'BSIS':
        return ['Web Development', 'Mobile App Development', 'Cybersecurity'];
      case 'ACT':
      case 'BSGD':
        return [];
      default:
        return [];
    }
  }
  String _getPathwayRule(String program) {
    switch (program) {
      case 'BSIT':
        return 'Choose 1 or 2 IT specializations.';
      case 'BSCS':
      case 'BSIS':
        return 'You may choose up to 1 IT specialization.';
      default:
        return '';
    }
  }
  String _getProgramNote(String program) {
    switch (program) {
      case 'BSIT':
        return 'If you choose only 1 IT specialization, you are required to enroll in the Professional Elective.';
      case 'BSCS':
      case 'BSIS':
        return 'If you do not choose an IT specialization, you are required to enroll in the Professional Elective.';
      default:
        return '';
    }
  }
}
class _ElectiveBullet extends StatelessWidget {
  final String text;
  const _ElectiveBullet({required this.text});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline_rounded,
            color: Color(0xFFF55D95),
            size: 17,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF475569),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class _SectionInsightCard extends StatelessWidget {
  final String quote;
  final String author;

  const _SectionInsightCard({
    required this.quote,
    required this.author,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFDCE5EF),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.format_quote_rounded,
            color: Color(0xFFF55D95),
            size: 28,
          ),
          const SizedBox(height: 6),

          _ExpandableInsightText(text: quote),

          const SizedBox(height: 12),
          Text(
            '— $author',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF071E4B),
            ),
          ),
        ],
      ),
    );
  }
}


class _ExpandableInsightText extends StatefulWidget {
  final String text;

  const _ExpandableInsightText({
    required this.text,
  });

  @override
  State<_ExpandableInsightText> createState() =>
      _ExpandableInsightTextState();
}

class _ExpandableInsightTextState
    extends State<_ExpandableInsightText> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const textStyle = TextStyle(
          fontSize: 13,
          color: Color(0xFF334155),
          height: 1.55,
          fontStyle: FontStyle.italic,
        );

        final painter = TextPainter(
          text: TextSpan(
            text: widget.text,
            style: textStyle,
          ),
          textDirection: Directionality.of(context),
          maxLines: 4,
        )..layout(maxWidth: constraints.maxWidth);

        final isLong = painter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '“${widget.text}”',
              style: textStyle,
              maxLines: _expanded ? null : 4,
              overflow: _expanded
                  ? TextOverflow.visible
                  : TextOverflow.ellipsis,
            ),
            if (isLong)
              TextButton(
                onPressed: () {
                  setState(() {
                    _expanded = !_expanded;
                  });
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  foregroundColor: const Color(0xFFF55D95),
                ),
                child: Text(
                  _expanded ? 'Read less' : 'Read more',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
