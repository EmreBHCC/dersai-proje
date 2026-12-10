import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';

class _GuidePage {
  const _GuidePage({
    required this.icon,
    required this.title,
    required this.description,
    required this.chips,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<IconData> chips;
}

class HowItWorksScreen extends StatefulWidget {
  const HowItWorksScreen({super.key});

  @override
  State<HowItWorksScreen> createState() => _HowItWorksScreenState();
}

class _HowItWorksScreenState extends State<HowItWorksScreen>
    with SingleTickerProviderStateMixin {
  static const List<_GuidePage> _pages = [
    _GuidePage(
      icon: Icons.camera_alt_rounded,
      title: 'Defterini tara',
      description:
          'Kameranı sayfaya tut. Yazıların otomatik tanınır ve dijital nota dönüşür.',
      chips: [
        Icons.description_rounded,
        Icons.text_fields_rounded,
        Icons.auto_awesome_rounded,
      ],
    ),
    _GuidePage(
      icon: Icons.mic_rounded,
      title: 'Yazma, konuş',
      description:
          'Mikrofona dokun ve anlat. Söylediklerin yazıya çevrilir ve seçtiğin derse kaydedilir.',
      chips: [
        Icons.graphic_eq_rounded,
        Icons.subject_rounded,
        Icons.check_circle_rounded,
      ],
    ),
    _GuidePage(
      icon: Icons.auto_awesome_rounded,
      title: 'Yapay zeka toparlasın',
      description:
          'Notlarındaki hataları düzeltir, karışık yazıları düzenler ve kısa bir özet çıkarır.',
      chips: [
        Icons.spellcheck_rounded,
        Icons.summarize_rounded,
        Icons.lightbulb_outline_rounded,
      ],
    ),
    _GuidePage(
      icon: Icons.menu_book_rounded,
      title: 'Ders ve sınavların hep yanında',
      description:
          'Derslerini ekle, notların derse göre toplansın. Yaklaşan sınavın anasayfada görünür.',
      chips: [
        Icons.event_note_rounded,
        Icons.folder_rounded,
        Icons.alarm_rounded,
      ],
    ),
    _GuidePage(
      icon: Icons.trending_up_rounded,
      title: 'İlerlemeni gör',
      description:
          'Profilinde kaç not aldığını, günlük serini ve hangi derse ne kadar çalıştığını takip et.',
      chips: [
        Icons.bar_chart_rounded,
        Icons.emoji_events_rounded,
        Icons.local_fire_department_rounded,
      ],
    ),
  ];

  final PageController _pageController = PageController();
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat(reverse: true);

  int _page = 0;

  bool get _isLast => _page == _pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    _float.dispose();
    super.dispose();
  }

  void _next() {
    if (_isLast) {
      Navigator.of(context).pop();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Widget _floatingChip(IconData icon, Color color, bool up) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return AnimatedBuilder(
      animation: _float,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(
          up ? _float.value : 1 - _float.value,
        );
        return Transform.translate(
          offset: Offset(0, (t - 0.5) * 14.h),
          child: child,
        );
      },
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: appColors.border),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.18),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, size: 20.sp, color: color),
      ),
    );
  }

  Widget _illustration(_GuidePage page, Color color) {
    final size = 260.w;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.08),
            ),
          ),
          Container(
            width: size * 0.72,
            height: size * 0.72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.14),
            ),
          ),
          Container(
            width: size * 0.44,
            height: size * 0.44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.35),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Icon(page.icon, size: 52.sp, color: Colors.white),
          ),
          Positioned(
            top: 18.w,
            right: 22.w,
            child: _floatingChip(page.chips[0], color, true),
          ),
          Positioned(
            bottom: 30.w,
            left: 14.w,
            child: _floatingChip(page.chips[1], color, false),
          ),
          Positioned(
            top: 78.w,
            left: 0,
            child: _floatingChip(page.chips[2], color, true),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  if (!_isLast)
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        'Atla',
                        style: AppTextStyles.body(appColors.textSecondary),
                      ),
                    )
                  else
                    SizedBox(height: 48.h),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  final color = appColors
                      .courseColors[index % appColors.courseColors.length];

                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenPadding,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _illustration(page, color),
                        SizedBox(height: AppSpacing.xl),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.sectionTitle(
                            theme.colorScheme.onSurface,
                          ).copyWith(fontSize: 22.sp),
                        ),
                        SizedBox(height: AppSpacing.sm),
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.body(appColors.textSecondary),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _pages.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    width: i == _page ? 24.w : 8.w,
                    height: 8.w,
                    decoration: BoxDecoration(
                      color: i == _page
                          ? theme.colorScheme.primary
                          : appColors.border,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(AppSpacing.screenPadding),
              child: SizedBox(
                width: double.infinity,
                height: 52.h,
                child: ElevatedButton(
                  onPressed: _next,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                  ),
                  child: Text(
                    _isLast ? 'Başla' : 'Devam',
                    style: AppTextStyles.buttonLabel(Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
