import 'package:alma3aly/features/registration/registration.dart';
import 'package:flutter/material.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}
class _OnBoardingState extends State<OnBoarding> {
  PageController _pageController = PageController();
  int _currentindex=0;
  List<Map<String,String>>onboardingdata=[
    {
      'image':'assets/onboarding/Frame1.png',
      'title':'الأن قراءة الكتب\nستكون أسهل',
      'description':'اكتشف عوالم جديدة ،\n وانضم إلى مجتمع قراءة نابض بالحياة.\n ابدأ مغامرة القراءة معنا دون عناء.',
    },{
      'image':'assets/onboarding/Frame2.png',
      'title':'توأم روحك \nفي انتظارك',
      'description':'دعنا نكون دليلك للقراءة المثالية.\n اكتشف الكتب المصممة خصيصا لذوقك\n للحصول على تجربة مجزية حقا.',
    },{
      'image':'assets/onboarding/Frame3.png',
      'title':'أبدأ مغامرتك الأن',
      'description':'هل أنت مستعد للشروع في البحث عن \nالإلهام والمعرفة؟\n تبدأ مغامرتك الآن. لنذهب!',
    },
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child:PageView.builder(
                itemCount: onboardingdata.length,
                controller: _pageController,
                onPageChanged: (index){
                  setState(() {
                    _currentindex=index;
                  });
                },
                scrollDirection: Axis.horizontal,
                itemBuilder: (context,index){
                  return  _buildscreen(
                    height: height,
                    image: onboardingdata[index]['image']!,
                      title: onboardingdata[index]['title']!,
                      description: onboardingdata[index]['description']!,

                  );})
          ),
          Center(
            child: Column(
              children: [
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    return AnimatedContainer(
                      duration: Duration(milliseconds: 200),
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      height: 9,
                      width: _currentindex == index ? 24 : 12,
                      decoration: BoxDecoration(
                        color: _currentindex == index ? Colors.green : Colors.grey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    );
                  }),
                ),
                SizedBox(height: height*.03,),
                InkWell(
                  onTap: (){
                    setState(() {
                      if(_currentindex<onboardingdata.length-1){
                        _pageController.nextPage(duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
                      }else{
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Registration()));
                      }
                    });
                  },
                  child: Container(
                    height: height*.07,
                    width: width*.9,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10)
                    ),child: Center(
                    child: Text(_currentindex==onboardingdata.length-1?'إبدأ الأن':'التالى',style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white
                    ),),
                  ),
                  ),
                ),
                SizedBox(height: height*.02,),
                Text('تسجيل الدخول',style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.green
                ),),
                SizedBox(height: height*.025,)
              ],
            ),
          )

        ],
      ),);
  }

  Column _buildscreen( {
    required String image,
    required double height,
    required String title,
    required String description,

}) {
    return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(image),
              SizedBox(height: height*.01,),
              Text(title,textAlign: TextAlign.center,style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              ),),
              SizedBox(height: height*.01,),
              Text(description,textAlign: TextAlign.center,style: TextStyle(
                fontSize: 16,
                color: Colors.grey
              ),),
              SizedBox(height: height*.05,),
            ],
          );
  }
}
