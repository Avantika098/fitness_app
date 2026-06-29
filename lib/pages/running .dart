import 'dart:async';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class RunningDashboardPage extends StatefulWidget {
  const RunningDashboardPage({super.key});

  @override
  State<RunningDashboardPage> createState() => _RunningDashboardPageState();
}

class _RunningDashboardPageState extends State<RunningDashboardPage> {

  DateTime today = DateTime.now();

  Timer? timer;

  int seconds = 0;

  bool isRunning = false;

  int hoveredCard = -1;


  void startTimer() {

    if (isRunning) return;

    setState(() {
      isRunning = true;
    });


    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {

        setState(() {
          seconds++;
        });

      },
    );

  }


  void stopTimer() {

    timer?.cancel();

    setState(() {
      isRunning = false;
    });

  }


  String formatTime(int seconds) {

    int minutes = seconds ~/ 60;

    int remainingSeconds = seconds % 60;


    return
        "${minutes.toString().padLeft(2, '0')}:"
        "${remainingSeconds.toString().padLeft(2, '0')}";

  }



  @override
  void dispose() {

    timer?.cancel();

    super.dispose();

  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Running Dashboard",
        ),

        centerTitle: true,

      ),


      backgroundColor: Colors.white,


      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),


        child: Column(

          children: [


            // IMAGE / VIDEO BANNER ABOVE CARDS

Container(
  height: 400,
  width: double.infinity,

  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20),

    image: const DecorationImage(
      image: AssetImage(
        'running.jpg',
      ),
      fit: BoxFit.contain,
      
      
    ),

    boxShadow: [
      BoxShadow(
        color: Colors.white70,
        blurRadius:0,
        offset: const Offset(0, 0),
      ),
    ],
  ),
),



// Image.asset(
//   'yoga.jpg',
//   height: 180,
//   width: double.infinity,
//   fit: BoxFit.cover,
// ),


            const SizedBox(
              height: 40,
            ),



            Row(

              children: [


                Expanded(

                  child: MouseRegion(

                    onEnter: (_) {

                      setState(() {
                        hoveredCard = 0;
                      });

                    },


                    onExit: (_) {

                      setState(() {
                        hoveredCard = -1;
                      });

                    },


                    child: AnimatedContainer(

                      duration:
                          const Duration(milliseconds: 250),


                      height: 390,


                      child: Card(

                        elevation: 5,


                        color: hoveredCard == 0

                            ?  Colors.deepPurple.shade200

                            : Colors.white,


                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius.circular(20),

                        ),



                        child: Padding(

                          padding:
                              const EdgeInsets.all(20),


                          child: Column(

                            mainAxisAlignment:
                                MainAxisAlignment.center,


                            children: [


                              const Text(

                                "Today's Progress",

                                style:
                                    TextStyle(

                                  fontSize: 18,

                                  fontWeight:
                                      FontWeight.bold,

                                ),

                              ),



                              const SizedBox(
                                height: 25,
                              ),



                              SizedBox(

                                height: 130,

                                width: 130,


                                child: Stack(

                                  alignment:
                                      Alignment.center,


                                  children: [


                                    SizedBox(

                                      height:130,

                                      width:130,


                                      child:
                                          CircularProgressIndicator(

                                        value:0.7,

                                        strokeWidth:12,

                                        color:
                                            Colors.deepPurple,

                                        backgroundColor:
                                            Colors.grey.shade300,

                                      ),

                                    ),


                                    const Text(

                                      "70%",

                                      style:
                                          TextStyle(

                                        fontSize:22,

                                        fontWeight:
                                            FontWeight.bold,

                                      ),

                                    ),

                                  ],

                                ),

                              ),



                              const SizedBox(
                                height:20,
                              ),



                              const Text(
                                "21 / 30 Minutes",
                              ),


                            ],

                          ),

                        ),

                      ),

                    ),

                  ),

                ),




                const SizedBox(
                  width:15,
                ),




                Expanded(

                  child: MouseRegion(

                    onEnter: (_) {

                      setState(() {
                        hoveredCard = 1;
                      });

                    },


                    onExit: (_) {

                      setState(() {
                        hoveredCard = -1;
                      });

                    },



                    child: AnimatedContainer(

                      duration:
                          const Duration(milliseconds:250),


                      height:390,


                      child: Card(

                        elevation:5,


                        color: hoveredCard == 1

                            ?  Colors.deepPurple.shade200

                            : Colors.white,



                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius.circular(20),

                        ),



                        child: Padding(

                          padding:
                              const EdgeInsets.all(10),


                          child: TableCalendar(

                            firstDay:
                                DateTime.utc(
                                  2024,
                                  1,
                                  1,
                                ),


                            lastDay:
                                DateTime.utc(
                                  2030,
                                  12,
                                  31,
                                ),


                            focusedDay:
                                today,


                            selectedDayPredicate:
                                (day){

                              return isSameDay(
                                  today,
                                  day);

                            },


                            onDaySelected:
                                (selectedDay, focusedDay){

                              setState(() {

                                today =
                                    selectedDay;

                              });

                            },


                            calendarStyle:
                                CalendarStyle(

                              todayDecoration:
                                  const BoxDecoration(

                                color:
                                    Colors.deepPurple,

                                shape:
                                    BoxShape.circle,

                              ),

                              selectedDecoration:
                                  const BoxDecoration(

                                color:
                                    Colors.deepPurple,

                                shape:
                                    BoxShape.circle,

                              ),

                            ),

                          ),

                        ),

                      ),

                    ),

                  ),

                ),


              ],

            ),



            const SizedBox(
              height:30,
            ),




            Card(

              elevation:5,


              shape:
                  RoundedRectangleBorder(

                borderRadius:
                    BorderRadius.circular(20),

              ),



              child: Padding(

                padding:
                    const EdgeInsets.all(25),


                child: Column(

                  children: [


                    const Text(

                      "Yoga Session Timer",

                      style:
                          TextStyle(

                        fontSize:20,

                        fontWeight:
                            FontWeight.bold,

                      ),

                    ),



                    const SizedBox(
                      height:20,
                    ),



                    Text(

                      formatTime(seconds),

                      style:
                          const TextStyle(

                        fontSize:45,

                        fontWeight:
                            FontWeight.bold,

                      ),

                    ),



                    const SizedBox(
                      height:25,
                    ),



                    SizedBox(

                      width:
                          double.infinity,


                      height:
                          55,


                      child:
                          ElevatedButton.icon(

                        onPressed:

                            isRunning

                                ? stopTimer

                                : startTimer,


                        icon:

                            Icon(

                              isRunning

                              ? Icons.stop

                              : Icons.play_arrow,

                            ),


                        label:

                            Text(

                              isRunning

                              ? "Stop Session"

                              : "Start Yoga Session",

                            ),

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