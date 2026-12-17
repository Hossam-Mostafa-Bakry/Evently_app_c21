import 'package:evently_app/core/provider/app_config_provider.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();

  int currentPage = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isOnboardingCompleted', true);

    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.login,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppConfigProvider>(context);

    final isArabic = provider.locale == 'ar';
    final isDark = provider.isDark;

    final colorScheme = Theme.of(context).colorScheme;

    // Top buttons colors
    final buttonBackground =
    isDark ? colorScheme.primary : Colors.white;

    final buttonForeground =
    isDark ? Colors.white : colorScheme.primary;

    final buttonBorder =
    isDark ? Colors.transparent : colorScheme.primary;

    final pages = [
      {
        'title': isArabic
            ? 'اكتشف عالمًا من الفعاليات'
            : 'Find Events That Inspire You',
        'description': isArabic
            ? 'اكتشف عالمًا من الفعاليات المصممة لتناسب اهتماماتك الفريدة. سواء كنت تحب الموسيقى الحية، أو ورش العمل الفنية، أو التواصل المهني، أو حتى اكتشاف تجارب جديدة، ستجد لدينا ما يناسب الجميع. ستساعدك توصياتنا المختارة بعناية على الاستكشاف والتواصل والاستفادة من كل فرصة متاحة.'
            : '''Dive into a world of events crafted to fit your unique interests.
Whether you are into live music, art workshops, professional networking,
or simply discovering new experiences, we have something for everyone.
Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.''',
      },
      {
        'title': isArabic
            ? 'خطط لفعالياتك بسهولة'
            : 'Effortless Event Planning',
        'description': isArabic
            ? 'تخلص من عناء تنظيم الفعاليات باستخدام أدوات التخطيط المتكاملة لدينا. بدءًا من إرسال الدعوات وإدارة تأكيدات الحضور، وصولًا إلى جدولة التذكيرات وتنسيق التفاصيل، نحن نهتم بكل شيء. خطط بسهولة وركز على ما يهم حقًا، وهو إنشاء تجربة لا تُنسى لك ولضيوفك.'
            : '''Take the hassle out of organizing events with our all-in-one planning tools.
From setting up invites and managing RSVPs to scheduling reminders and coordinating details,
we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.''',
      },
      {
        'title': isArabic
            ? 'تواصل وشارك لحظاتك'
            : 'Connect with Friends & Share Moments',
        'description': isArabic
            ? 'اجعل كل فعالية ذكرى لا تُنسى من خلال مشاركة التجربة مع الآخرين. تتيح لك منصتنا دعوة أصدقائك وإبقاء الجميع على اطلاع والاحتفال باللحظات معًا. التقط لحظات الحماس وشاركها مع شبكة أصدقائك، حتى تتمكن من استعادة أجمل اللحظات والاحتفاظ بذكرياتها.'
            : '''Make every event memorable by sharing the experience with others.
Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together.
Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.''',
      },
    ];

    final isLastPage = currentPage == pages.length - 1;

    return Directionality(
      textDirection: isArabic
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 20,
            ),
            child: Column(
              children: [

                // Top Bar: Back + Logo + Skip
                SizedBox(
                  height: 48,
                  child: Row(
                    children: [

                      // Back Button
                      SizedBox(
                        width: 65,
                        child: currentPage > 0
                            ? Container(
                          height: 38,
                          decoration: BoxDecoration(
                            color: buttonBackground,
                            borderRadius:
                            BorderRadius.circular(8),
                            border: Border.all(
                              color: buttonBorder,
                            ),
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              pageController.previousPage(
                                duration: const Duration(
                                  milliseconds: 300,
                                ),
                                curve: Curves.easeInOut,
                              );
                            },
                            icon: Icon(
                              Icons.arrow_back,
                              color: buttonForeground,
                            ),
                          ),
                        )
                            : const SizedBox(),
                      ),

                      // Evently Logo
                      Expanded(
                        child: Center(
                          child: Image.asset(
                            'assets/images/logo_${isDark ? 'dark' : 'light'}.png',
                            width: 140,
                            height: 35,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      // Skip Button
                      SizedBox(
                        width: 65,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            height: 38,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                              color: buttonBackground,
                              borderRadius:
                              BorderRadius.circular(8),
                              border: Border.all(
                                color: buttonBorder,
                              ),
                            ),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                foregroundColor: buttonForeground,
                                minimumSize: Size.zero,
                                tapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                              ),
                              onPressed: _finishOnboarding,
                              child: Text(
                                isArabic ? 'تخطي' : 'Skip',
                                style: TextStyle(
                                  color: buttonForeground,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Onboarding Pages
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    itemCount: pages.length,
                    onPageChanged: (index) {
                      setState(() {
                        currentPage = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      final page = pages[index];

                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          // Onboarding Image
                          SizedBox(
                            width: double.infinity,
                            height:
                            MediaQuery.of(context).size.height * 0.34,
                            child: Image.asset(
                              'assets/images/onboarding_${index + 1}_${isDark ? 'dark' : 'light'}.png',
                              fit: BoxFit.contain,
                            ),
                          ),

                          const SizedBox(height: 15),

                          // Title
                          Text(
                            page['title'] as String,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: colorScheme.primary,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Description
                          Text(
                            page['description'] as String,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.75,
                              ),
                              fontSize: 15,
                              height: 1.4,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                // Page Indicators
               // Row(
                 // mainAxisAlignment: MainAxisAlignment.center,
                 // children: List.generate(
                   // pages.length,
                    //    (index) {
                    //  final isSelected = currentPage == index;

                    //  return AnimatedContainer(
                      //  duration: const Duration(
                      //    milliseconds: 250,
                      //  ),
                      //  margin: const EdgeInsets.symmetric(
                      //    horizontal: 4,
                       // ),
                      //  width: isSelected ? 26 : 8,
                      //  height: 8,
                     //   decoration: BoxDecoration(
                        //  color: isSelected
                         //     ? colorScheme.primary
                        //      : colorScheme.outline,
                      //    borderRadius: BorderRadius.circular(10),
                     //   ),
                   //   );
                  //  },
                //  ),
                //),

                const SizedBox(height: 20),

                // Next Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (isLastPage) {
                        _finishOnboarding();
                      } else {
                        pageController.nextPage(
                          duration: const Duration(
                            milliseconds: 300,
                          ),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    child: Text(
                      isLastPage
                          ? (isArabic ? 'ابدأ الآن' : 'Get Started')
                          : (isArabic ? 'التالي' : 'Next'),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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