import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tictactoe/Game.dart';
class Screen extends StatefulWidget {
  const Screen({super.key});

  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
  String? play1;
  String? play2;

  LinearGradient linear=LinearGradient(
      colors: [Color(0xFF5A0DF3),Color(0xFF261765)],
    stops: [0.0,1.0],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration:  BoxDecoration(
          gradient: linear

        ),
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 40),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    'Enter player Name',
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: Color(0xffe6c621),
                        fontWeight: FontWeight.w900,
                        fontSize: 30,
                      ),

                    ),
                  ),
                  SizedBox(height: 30,),
                HeadingText(name: 'player_1'),

                  SizedBox(height: 20,),

                  TextField(
                    onChanged: (value){
                      setState(() {
                        play1=value;
                      });

                    },

                    decoration: InputDecoration(
                      hintText: 'Enter',
                      filled: true,
                      fillColor: Colors.white,
                      focusColor: Color(0xffe5b506),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xffe5b506),
                          width: 4.0,

                        ),
                      ),
                      hintStyle:  TextStyle(
                        color: Colors.black45
                      ),

                       border: OutlineInputBorder(),

                    ),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,

                    ),
                  ),

                  SizedBox(height: 30,),
                  HeadingText(name: 'player_2'),
                  SizedBox(height: 30,),
                  TextField(
                    onChanged: (value){
                   setState(() {
                     play2=value;
                   });
                    },

                    decoration: InputDecoration(
                      hintText: 'Enter',
                      filled: true,
                      fillColor: Colors.white,
                      focusColor: Color(0xffe5b506),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xffe5b506),
                          width: 4.0,

                        ),
                      ),
                      hintStyle:  TextStyle(
                          color: Colors.black45
                      ),

                      border: OutlineInputBorder(),

                    ),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,

                    ),
                  ),

                  SizedBox(height: 45,),

                  Container(
                    width: double.infinity,
                    height: 46,
                      child: ElevatedButton(onPressed: (){

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Game(
                              play1 :play1! ,
                              play2 :play2! ,
                            ),
                          ),
                        );

                      },

                          child: Text('Start',
                            style: GoogleFonts.roboto(
                              textStyle: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                              )
                            ),

                          ),
                        style: ElevatedButton.styleFrom(
                          elevation: 5.0,
                          shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(50)),
                          backgroundColor: Color(0xffe6c621),
                          foregroundColor: Color(0xff2f1e60),

                        )

                      ),

                  )
                ],

              ),
            ),
          ),
        ),
      ),
    );
  }
}







class HeadingText extends StatelessWidget {

  const HeadingText({ required this.name});
 final String name;
  @override
  Widget build(BuildContext context) {
    return   Text(
      name,
      style: GoogleFonts.openSans(
        textStyle: TextStyle(
          color: Colors.white,

          fontWeight: FontWeight.w900,
          fontSize: 25,
        ),

      ),
    );
  }
}
