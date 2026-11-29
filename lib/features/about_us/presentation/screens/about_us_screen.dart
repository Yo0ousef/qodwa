import 'package:flutter/material.dart';
import 'package:qodwaa/core/widgets/custom_text.dart';
import 'package:qodwaa/core/widgets/headers_custom_text.dart';
import 'package:qodwaa/core/widgets/theme_mode_background.dart';
import 'package:qodwaa/core/theme/app_colors.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});
  static String id = "About Us Screen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: HeadersCustomText(
            text: 'عن التطبيق',
            fontSize: 24,
          ),
        ),
      ),
      body: ThemeModeBackground(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 10,
                  left: 16,
                  right: 16,
                ),
                child: ExpansionTile(
                  iconColor: Colors.white,
                  collapsedIconColor: kLightPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      12,
                    ),
                    side: BorderSide(
                      color: Colors.grey[400]!,
                    ),
                  ),
                  backgroundColor: Colors.white,
                  title: HeadersCustomText(
                    text: 'رؤية تطبيق قدوة',
                  ),
                  children: [
                    ListTile(
                      title: CustomText(
                        color: kLightPrimaryColor,
                        text:
                            'يسعى تطبيق "قدوة" إلى إحياء سير أعلام الأمة الإسلامية وتقديمها للأجيال الجديدة بصورة عصرية وميسرة. نحن نؤمن بأن في قصص الصحابة، والتابعين، والعلماء، والقادة كنوزاً من الحكمة تستحق أن تكون نبراساً لنا في حياتنا اليومية.من خلال هذا التطبيق، يمكن للمستخدمين استكشاف قصص هؤلاء العظماء، والتعلم من مواقفهم الملهمة، والاقتداء بأخلاقهم الرفيعة ليكونوا جزءًا من هذا الإرث العظيم.',
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: 10,
                  left: 16,
                  right: 16,
                ),
                child: ExpansionTile(
                  iconColor: Colors.white,
                  collapsedIconColor: kLightPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      12,
                    ),
                    side: BorderSide(
                      color: Colors.grey[400]!,
                    ),
                  ),
                  backgroundColor: Colors.grey[200],
                  title: HeadersCustomText(
                    text: 'ماذا يقدم لك التطبيق؟',
                  ),
                  children: [
                    ListTile(
                      title: CustomText(
                        color: kLightPrimaryColor,
                        text:
                            'يوفر لك "قدوة" موسوعة شاملة وسهلة التصفح تمكنك من الوصول إلى أدق التفاصيل حول الشخصيات الإسلامية المؤثرة، مع التركيز على المآثر والإنجازات والدروس المستفادة من كل شخصية، ليكون رفيقك في رحلة البحث عن القدوة الصالحة.',
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: 10,
                  left: 16,
                  right: 16,
                ),
                child: ExpansionTile(
                  iconColor: Colors.white,
                  collapsedIconColor: kLightPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      12,
                    ),
                    side: BorderSide(
                      color: Colors.grey[400]!,
                    ),
                  ),
                  backgroundColor: Colors.grey[200],
                  title: HeadersCustomText(
                    text: 'التزامنا بالخصوصية',
                  ),
                  children: [
                    ListTile(
                      title: CustomText(
                        color: kLightPrimaryColor,
                        text:
                            'نحن نضع خصوصيتك في مقدمة أولوياتنا؛ لذا فإن تطبيق "قدوة" لا يقوم بجمع أي بيانات شخصية عن المستخدمين، ولا يتطلب أي صلاحيات وصول غير ضرورية، مما يضمن لك تجربة تصفح آمنة ومطمئنة تماماً.',
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: 10,
                  left: 16,
                  right: 16,
                  bottom: 30,
                ),
                child: ExpansionTile(
                  iconColor: Colors.white,
                  collapsedIconColor: kLightPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      12,
                    ),
                    side: BorderSide(
                      color: Colors.grey[400]!,
                    ),
                  ),
                  backgroundColor: Colors.grey[200],
                  title: HeadersCustomText(
                    text: 'مبادرة مجانية بالكامل',
                  ),
                  children: [
                    ListTile(
                      title: CustomText(
                        color: kLightPrimaryColor,
                        text:
                            'تطبيق "قدوة" هو مشروع غير ربحي، متاح بشكل مجاني تماماً للجميع. لا يحتوي التطبيق على أي إعلانات مزعجة أو مشتريات داخلية، فهدفنا الأول والأخير هو نشر العلم النافع وتسهيل الوصول إليه دون أي عوائق مادية.',
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
