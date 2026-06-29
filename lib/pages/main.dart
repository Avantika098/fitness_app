import 'package:fitness_app/pages/cycling.dart';
import 'package:fitness_app/pages/home.dart';
import 'package:fitness_app/pages/running .dart';
import 'package:fitness_app/pages/sleep.dart';
import 'package:fitness_app/pages/water.dart';
import 'package:fitness_app/pages/yoga.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class IntroductionPage extends StatefulWidget {
  const IntroductionPage({super.key});

  @override
  State<IntroductionPage> createState() => _IntroductionPageState();
}

class _IntroductionPageState extends State<IntroductionPage> {
  int hoveredIndex = -1;

  VideoPlayerController? controller;

  final List<Map<String, dynamic>> goals = [
    {
      'title': 'Yoga',
      'icon': Icons.self_improvement,
    },
    {
      'title': 'Running',
      'icon': Icons.directions_run,
    },
    {
      'title': 'Cycling',
      'icon': Icons.pedal_bike,
    },
    {
      'title': 'Water Intake',
      'icon': Icons.water_drop,
    },
    {
      'title': 'Sleep Cycle Tracker',
      'icon': Icons.bedtime,
    },
  ];

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(
      'assets/main_cover.mp4',
    )
      ..initialize().then((_) {
        setState(() {});
        controller!.setLooping(true);
        controller!.setVolume(0);
        controller!.play();
      });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "For The Future You",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: const [

                    Text(
                      "Welcome",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Select your fitness goal",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),

                  ],
                ),

                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.deepPurple,
                  child: IconButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>
                    Home(),
                    ));
                  },
                   icon: const Icon(Icons.person, color: Colors.white,size: 32,))
                  
                  
                  // Icon(
                  //   Icons.person,
                  //   color: Colors.white,
                  //   size: 32,
                  // ),
                  
                ),

              ],
            ),


            const SizedBox(height: 20),


            Expanded(
              child: SingleChildScrollView(

                child: Column(

                  children: [


                    Container(
                      height: 420,
                      width: double.infinity,

                      decoration: BoxDecoration(

                        borderRadius:
                            BorderRadius.circular(20),

                        boxShadow: [

                          BoxShadow(

                            color:
                                Colors.black.withOpacity(0.1),

                            blurRadius: 10,

                            offset:
                                const Offset(0, 4),

                          ),

                        ],

                      ),

                      clipBehavior: Clip.hardEdge,


                      child: controller != null &&
                              controller!.value.isInitialized

                          ? FittedBox(

                              fit: BoxFit.cover,

                              child: SizedBox(

                                width:
                                    controller!.value.size.width,

                                height:
                                    controller!.value.size.height,

                                child:
                                    VideoPlayer(controller!),

                              ),

                            )

                          : const Center(

                              child:
                                  CircularProgressIndicator(),

                            ),

                    ),


                    const SizedBox(height: 20),



                    Column(

                      children: List.generate(

                        goals.length,

                        (index) {

                          bool isHovered =
                              hoveredIndex == index;


                          return MouseRegion(

                            onEnter: (_) {

                              setState(() {

                                hoveredIndex = index;

                              });

                            },


                            onExit: (_) {

                              setState(() {

                                hoveredIndex = -1;

                              });

                            },


                            child: GestureDetector(

                              onTap: () {


                                if (goals[index]['title']
                                        == 'Yoga') {


                                  Navigator.push(

                                    context,

                                    MaterialPageRoute(

                                      builder: (context) =>
                                          const YogaDashboardPage(),

                                    ),

                                  );


                                }


                                if (goals[index]['title']
                                        == 'Running') {


                                  Navigator.push(

                                    context,

                                    MaterialPageRoute(

                                      builder: (context) =>
                                          const RunningDashboardPage(),

                                    ),

                                  );


                                }

                                if (goals[index]['title']
                                        == 'Water Intake') {


                                  Navigator.push(

                                    context,

                                    MaterialPageRoute(

                                      builder: (context) =>
                                          const Water(),

                                    ),

                                  );


                                }

                                if (goals[index]['title']
                                        == 'Sleep Cycle Tracker') {


                                  Navigator.push(

                                    context,

                                    MaterialPageRoute(

                                      builder: (context) =>
                                          const SleepDashboardPage(),

                                    ),

                                  );


                                }

                                if (goals[index]['title']
                                        == 'Cycling') {


                                  Navigator.push(

                                    context,

                                    MaterialPageRoute(

                                      builder: (context) =>
                                          const Cycling(),

                                    ),

                                  );


                                }


                              },


                              child: AnimatedContainer(

                                duration:
                                    const Duration(
                                        milliseconds: 250),

                                curve:
                                    Curves.easeInOut,


                                margin:
                                    const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),


                                padding:
                                    const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 18,
                                    ),


                                constraints:
                                    const BoxConstraints(
                                      minHeight: 80,
                                    ),


                                transform:
                                    Matrix4.identity()
                                      ..scale(
                                          isHovered
                                              ? 1.03
                                              : 1.0),


                                decoration:
                                    BoxDecoration(

                                      color:
                                          isHovered

                                              ? Colors
                                                  .deepPurple
                                                  .shade200

                                              : Colors.white,


                                      borderRadius:
                                          BorderRadius.circular(15),


                                      boxShadow: [

                                        BoxShadow(

                                          color:

                                              isHovered

                                                  ? Colors
                                                      .deepPurple
                                                      .withOpacity(
                                                          0.15)

                                                  : Colors.black
                                                      .withOpacity(
                                                          0.08),


                                          blurRadius:

                                              isHovered
                                                  ? 12
                                                  : 6,


                                          spreadRadius:

                                              isHovered
                                                  ? 2
                                                  : 1,


                                          offset:
                                              const Offset(
                                                  0, 4),

                                        ),

                                      ],

                                    ),


                                child: Row(

                                  children: [


                                    CircleAvatar(

                                      radius: 24,

                                      backgroundColor:
                                          Colors.grey.shade200,


                                      child: Icon(

                                        goals[index]['icon'],

                                        size: 26,


                                        color:

                                            isHovered

                                                ? Colors
                                                    .deepPurple

                                                : Colors.black,

                                      ),

                                    ),


                                    const SizedBox(width: 18),


                                    Expanded(

                                      child: Text(

                                        goals[index]['title'],

                                        style:
                                            const TextStyle(

                                          fontWeight:
                                              FontWeight.w600,

                                          fontSize: 17,

                                          color:
                                              Colors.black87,

                                        ),

                                      ),

                                    ),


                                    const Icon(

                                      Icons.arrow_forward_ios,

                                      size: 18,

                                      color: Colors.grey,

                                    ),


                                  ],

                                ),

                              ),

                            ),

                          );

                        },

                      ),

                    ),


                  ],

                ),

              ),

            ),

          ],

        ),

      ),

    );

  }
}