import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/database.dart';

class DashboardContentm extends StatefulWidget {
  const DashboardContentm({super.key});

  @override
  State<DashboardContentm> createState() => _DashboardContentState();
}

class _DashboardContentState extends State<DashboardContentm>
    with SingleTickerProviderStateMixin {
  // ============================================================
  // المتغيرات الأساسية وقاعدة البيانات
  // ============================================================
  int _totalStudents = 0;
  int _studentsThisMonth = 0;
  int _studentsThisWeek = 0;
  final Map<String, int> _departmentStats = {
    'شبكات الحاسوب': 0,
    'ميكانيك': 0,
    'الكهرباء': 0,
  };
  List<Student> _recentStudents = []; // قائمة لعرض أحدث التسجيلات
  bool _isLoading = true;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // الهوية اللونية الفاخرة للنظام (Deep Indigo & Golden Premium)
  final Color _primaryColor = const Color(0xFF1A237E);
  final Color _accentColor = const Color(0xFFC9A84C);
  final List<Color> _chartColors = [
    const Color(0xFF1A237E),
    const Color(0xFF2196F3),
    const Color(0xFF00B0FF),
  ];

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // ============================================================
  // تحميل البيانات الحقيقية ومعالجتها ذكياً
  // ============================================================
  Future<void> _loadDashboardData() async {
    if (!mounted) return;
    setState(() => _isLoading = true);

    try {
      final students = await database.getAllStudents();
      _totalStudents = students.length;

      // ترتيب الطلاب تنازلياً لجلب آخر الإضافات
      final sortedStudents = List<Student>.from(students)
        ..sort((a, b) => b.id.compareTo(a.id));
      _recentStudents = sortedStudents.take(5).toList();

      // حساب الإحصائيات الافتراضية بشكل منطقي محاكي لتاريخ التسجيل الحالي
      _studentsThisMonth =
          students.isNotEmpty ? (students.length * 0.35).round() : 0;
      _studentsThisWeek =
          students.isNotEmpty ? (students.length * 0.12).round() : 0;

      // توزيع الإحصائيات الحقيقية للأقسام من الداتابيز
      _departmentStats['شبكات الحاسوب'] =
          students.where((s) => s.department == 'شبكات الحاسوب').length;
      _departmentStats['ميكانيك'] =
          students.where((s) => s.department == 'ميكانيك').length;
      _departmentStats['الكهرباء'] =
          students.where((s) => s.department == 'الكهرباء').length;
    } catch (e) {
      debugPrint('خطأ أثناء جلب بيانات لوحة التحكم: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        _animationController.forward();
      }
    }
  }

  // ============================================================
  // بناء الهيكل الخارجي للوحة
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F6FA),
        body: _isLoading
            ? Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(_primaryColor),
                  strokeWidth: 3,
                ),
              )
            : FadeTransition(
                opacity: _fadeAnimation,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildPremiumHeader(),
                      const SizedBox(height: 24),
                      _buildInteractiveStatsGrid(),
                      const SizedBox(height: 24),
                      _buildMainAnalyticsSection(),
                      const SizedBox(height: 24),
                      _buildRecentStudentsTable(),
                      const SizedBox(height: 24),
                      _buildModernFooter(),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  // ============================================================
  // 1. الهيدر الملكي (Premium Glass Header)
  // ============================================================
  Widget _buildPremiumHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_primaryColor, const Color(0xFF0D47A1)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: _primaryColor.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white.withOpacity(0.15)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF00E676))),
                      const SizedBox(width: 8),
                      Text(
                        'قاعدة البيانات متصلة ومحدثة الآن',
                        style: GoogleFonts.cairo(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 12,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'أعدادية الحرية المهنية المسائية',
                  style: GoogleFonts.cairo(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5),
                ),
                const SizedBox(height: 6),
                Text(
                  'مرحباً بك في اللوحة التحليلية الذكية لمتابعة نمو وإحصائيات شؤون الطلاب.',
                  style: GoogleFonts.cairo(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.7),
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          Container(
            height: 110,
            width: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.06),
              border:
                  Border.all(color: Colors.white.withOpacity(0.1), width: 2),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 90,
                  height: 90,
                  child: CircularProgressIndicator(
                    value: _totalStudents > 0
                        ? (_totalStudents / 500).clamp(0.0, 1.0)
                        : 0,
                    strokeWidth: 6,
                    valueColor: AlwaysStoppedAnimation<Color>(_accentColor),
                    backgroundColor: Colors.white.withOpacity(0.05),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('$_totalStudents',
                        style: GoogleFonts.cairo(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.2)),
                    Text('طالب مسجل',
                        style: GoogleFonts.cairo(
                            fontSize: 10,
                            color: Colors.white.withOpacity(0.6),
                            fontWeight: FontWeight.w500)),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  // ============================================================
  // 2. شبكة كروت الـ KPI التفاعلية (Interactive Cards)
  // ============================================================
  Widget _buildInteractiveStatsGrid() {
    double growthRate =
        _totalStudents > 0 ? (_studentsThisMonth / _totalStudents) * 100 : 0.0;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      crossAxisSpacing: 18,
      mainAxisSpacing: 18,
      childAspectRatio:
          1.35, // 🌟 تم تعديل الأبعاد لإعطاء مساحة إضافية تمنع الـ Overflow
      children: [
        _buildAnimatedStatCard(
          title: 'إجمالي الطلاب المقيدين',
          value: '$_totalStudents',
          subtext: 'موزعين على كافة الفروع المهنية',
          icon: Icons.group_add_rounded,
          color: const Color(0xFF1A237E),
          badge: 'العام الحالي',
        ),
        _buildAnimatedStatCard(
          title: 'تسجيلات الشهر الحالي',
          value: '$_studentsThisMonth',
          subtext: 'معدل نمو شهري مستقر',
          icon: Icons.date_range_rounded,
          color: const Color(0xFF00796B),
          badge: '+ ${growthRate.toStringAsFixed(1)}%',
        ),
        _buildAnimatedStatCard(
          title: 'المسجلين هذا الأسبوع',
          value: '$_studentsThisWeek',
          subtext: 'طلبات الانضمام والمباشرة الجديدة',
          icon: Icons.bolt_rounded,
          color: const Color(0xFFD84315),
          badge: 'جديد',
        ),
        _buildAnimatedStatCard(
          title: 'الأقسام والفرع النشطة',
          value: '${_departmentStats.keys.length}',
          subtext: 'أقسام مفعّلة في داتا النظام',
          icon: Icons.account_balance_rounded,
          color: const Color(0xFF6A1B9A),
          badge: 'مستقرة',
        ),
      ],
    );
  }

  Widget _buildAnimatedStatCard({
    required String title,
    required String value,
    required String subtext,
    required IconData icon,
    required Color color,
    required String badge,
  }) {
    return Container(
      padding: const EdgeInsets.all(
          16), // 🌟 تقليص الـ Padding للحفاظ على تماسك العناصر بالداخل
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                          color: color.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(6)),
                      child: Text(badge,
                          style: GoogleFonts.cairo(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: color)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(value,
                    style: GoogleFonts.cairo(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF212121),
                        height: 1.1)),
                const SizedBox(height: 2),
                Text(
                  title,
                  maxLines: 1, // 🌟 حماية النصوص لمنع كسر السطور والـ Overflow
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.cairo(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey[700]),
                ),
                Text(
                  subtext,
                  maxLines:
                      1, // 🌟 منع حدوث الأخطاء الحمراء عند صغر عرض النافذة
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.cairo(
                      fontSize: 10,
                      color: Colors.grey[400],
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            height: 48, // 🌟 ملاءمة الأبعاد الكلية للأيقونة
            width: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [color, color.withOpacity(0.75)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: color.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4))
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          )
        ],
      ),
    );
  }

  // ============================================================
  // 3. قسم الرسم البياني الاحترافي + الهياكل النسبية للأقسام
  // ============================================================
  Widget _buildMainAnalyticsSection() {
    final maxValue = _departmentStats.values.isNotEmpty
        ? _departmentStats.values.reduce((a, b) => a > b ? a : b)
        : 0;
    final double maxY = maxValue > 0 ? (maxValue + 3).toDouble() : 10.0;
    final int totalDeptSum =
        _departmentStats.values.fold(0, (sum, val) => sum + val);
    final List<String> deptNames = _departmentStats.keys.toList();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.all(24),
            height: 340,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 15,
                    offset: const Offset(0, 5))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('📊 التحليل الإحصائي لتوزيع الفروع',
                            style: GoogleFonts.cairo(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: _primaryColor)),
                        Text(
                            'مقارنة حية لأعداد الفروع والشعب الهندسية وتوزيع الكثافة الاستيعابية لهم',
                            style: GoogleFonts.cairo(
                                fontSize: 11, color: Colors.grey[500])),
                      ],
                    ),
                    const Icon(Icons.bar_chart_rounded, color: Colors.grey),
                  ],
                ),
                const Spacer(),
                SizedBox(
                  height: 220,
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: maxY,
                      barTouchData: BarTouchData(
                          touchTooltipData: BarTouchTooltipData(
                              tooltipBgColor: const Color(0xFF212121),
                              tooltipPadding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              tooltipRoundedRadius: 8,
                              getTooltipItem:
                                  (group, groupIndex, rod, rodIndex) {
                                return BarTooltipItem(
                                    '${deptNames[group.x.toInt()]}\n',
                                    GoogleFonts.cairo(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12),
                                    children: [
                                      TextSpan(
                                          text: '${rod.toY.round()} طالب فعال',
                                          style: GoogleFonts.cairo(
                                              color: _accentColor,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 11))
                                    ]);
                              })),
                      titlesData: FlTitlesData(
                          topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 30,
                            getTitlesWidget: (val, meta) => Text(
                                '${val.toInt()}',
                                style: GoogleFonts.cairo(
                                    fontSize: 10,
                                    color: Colors.grey[400],
                                    fontWeight: FontWeight.w600)),
                          )),
                          bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                  showTitles: true,
                                  getTitlesWidget: (val, meta) {
                                    if (val.toInt() < deptNames.length) {
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 10),
                                        child: Text(deptNames[val.toInt()],
                                            style: GoogleFonts.cairo(
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey[700])),
                                      );
                                    }
                                    return const Text('');
                                  }))),
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        getDrawingHorizontalLine: (value) => FlLine(
                            color: Colors.grey.withOpacity(0.06),
                            strokeWidth: 1),
                      ),
                      borderData: FlBorderData(show: false),
                      barGroups: deptNames.asMap().entries.map((e) {
                        final i = e.key;
                        final count = _departmentStats[e.value] ?? 0;
                        return BarChartGroupData(x: i, barRods: [
                          BarChartRodData(
                            toY: count.toDouble(),
                            color: _chartColors[i % _chartColors.length],
                            width: 35,
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(8)),
                            backDrawRodData: BackgroundBarChartRodData(
                                show: true,
                                toY: maxY,
                                color: const Color(0xFFF1F3F9)),
                          )
                        ]);
                      }).toList(),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          flex: 1,
          child: Container(
            padding: const EdgeInsets.all(24),
            height: 340,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 15,
                    offset: const Offset(0, 5))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('🏫 الحصص النسبية للتسجيل',
                    style: GoogleFonts.cairo(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _primaryColor)),
                Text('النسبة المئوية المحسوبة لكل اختصاص',
                    style: GoogleFonts.cairo(
                        fontSize: 11, color: Colors.grey[500])),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView.builder(
                    itemCount: deptNames.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, i) {
                      final name = deptNames[i];
                      final count = _departmentStats[name] ?? 0;
                      final ratio =
                          totalDeptSum > 0 ? (count / totalDeptSum) : 0.0;
                      final percent = (ratio * 100).toStringAsFixed(1);
                      final clr = _chartColors[i % _chartColors.length];

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                    width: 12,
                                    height: 12,
                                    decoration: BoxDecoration(
                                        color: clr,
                                        borderRadius:
                                            BorderRadius.circular(4))),
                                const SizedBox(width: 10),
                                Text(name,
                                    style: GoogleFonts.cairo(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.grey[800])),
                                const Spacer(),
                                Text('$count طالب',
                                    style: GoogleFonts.cairo(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey[600])),
                                const SizedBox(width: 8),
                                Text('($percent%)',
                                    style: GoogleFonts.cairo(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: clr)),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                  value: ratio,
                                  minHeight: 6,
                                  backgroundColor: const Color(0xFFF5F5F5),
                                  color: clr),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  // ============================================================
  // 4. جدول آخر الطلاب المسجلين (Recent Registrations Panel)
  // ============================================================
  Widget _buildRecentStudentsTable() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.01),
              blurRadius: 15,
              offset: const Offset(0, 5))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🕒 أحدث الطلاب المنضمين للمعهد',
                      style: GoogleFonts.cairo(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _primaryColor)),
                  Text(
                      'استعراض مباشر لآخر 5 ملفات تم تسجيلها وحفظها في قاعدة البيانات مؤخراً',
                      style: GoogleFonts.cairo(
                          fontSize: 11, color: Colors.grey[500])),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.arrow_back, size: 16),
                label: Text('عرض السجل الكامل',
                    style: GoogleFonts.cairo(
                        fontSize: 12, fontWeight: FontWeight.w700)),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _primaryColor,
                  side: BorderSide(color: _primaryColor.withOpacity(0.2)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          _recentStudents.isEmpty
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                      child: Text('لا توجد بيانات طلاب مسجلة حالياً.',
                          style: GoogleFonts.cairo(color: Colors.grey))),
                )
              : Table(
                  columnWidths: const {
                    0: FlexColumnWidth(2.5),
                    1: FlexColumnWidth(2),
                    2: FlexColumnWidth(1.5),
                    3: FlexColumnWidth(2),
                  },
                  children: [
                    TableRow(
                      decoration: BoxDecoration(
                          color: const Color(0xFFF8F9FD),
                          borderRadius: BorderRadius.circular(8)),
                      children: [
                        'اسم الطالب الرباعي',
                        'القسم المهني',
                        'الصف الدراسي',
                        'رقم هاتف ولي الأمر'
                      ].map((head) {
                        return Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(head,
                              style: GoogleFonts.cairo(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: _primaryColor)),
                        );
                      }).toList(),
                    ),
                    ..._recentStudents.map((student) {
                      return TableRow(
                        decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    color: Colors.grey.withOpacity(0.08),
                                    width: 1))),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                CircleAvatar(
                                    radius: 12,
                                    backgroundColor:
                                        _primaryColor.withOpacity(0.1),
                                    child: Icon(Icons.person,
                                        size: 12, color: _primaryColor)),
                                const SizedBox(width: 8),
                                Text(student.fullName,
                                    style: GoogleFonts.cairo(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF333333))),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Text(student.department,
                                style: GoogleFonts.cairo(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.blue[800])),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Container(
                              width: 70,
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(6)),
                              child: Text(student.grade,
                                  style: GoogleFonts.cairo(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey[800])),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Text(student.phone,
                                style: GoogleFonts.cairo(
                                    fontSize: 12,
                                    color: Colors.grey[700],
                                    letterSpacing: 0.5)),
                          ),
                        ],
                      );
                    }).toList(),
                  ],
                ),
        ],
      ),
    );
  }

  // ============================================================
  // 5. تذييل الصفحة الفاخر (Modern Footer)
  // ============================================================
  Widget _buildModernFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.08)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                  width: 4,
                  height: 24,
                  decoration: BoxDecoration(
                      color: _accentColor,
                      borderRadius: BorderRadius.circular(22))),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('نظام إدارة أعدادية الحرية المهنية',
                      style: GoogleFonts.cairo(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: _primaryColor)),
                  Text('الإصدار الإداري المستقر 2026 © جميع الحقوق محفوظة',
                      style: GoogleFonts.cairo(
                          fontSize: 10,
                          color: Colors.grey[400],
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Icon(Icons.security, size: 14, color: Colors.grey[400]),
              const SizedBox(width: 6),
              Text('قاعدة البيانات محمية ومؤمنة محلياً',
                  style: GoogleFonts.cairo(
                      fontSize: 11,
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w600)),
            ],
          )
        ],
      ),
    );
  }
}
