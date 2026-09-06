import "package:flutter/material.dart";
import "input_screen.dart";
class ResultScreen extends StatefulWidget {

  final double height;
  final double weight;

  const ResultScreen({
    super.key,
    required this.height,
    required this.weight,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  Widget chosenText(double bmi){
    if(bmi<18.5){
      return Text("UNDERWEIGHT BMI",
      style:TextStyle(
        color:Color(0xff00C8B3),
        fontSize:24,
        fontWeight: FontWeight(600),
      ));
    }
    else if(bmi>=18.5 && bmi<24.9){
      return Text("NORMAL BMI",
          style:TextStyle(
            color:Color(0xff34C759),
            fontSize:24,
            fontWeight: FontWeight(600))
      );
    }
    else if(bmi>=25 && bmi<29.9){
      return Text("OVERWEIGHT BMI",
          style:TextStyle(
            color:Color(0xffFF8D28),
            fontSize:24,
            fontWeight: FontWeight(600)));
    }
    else if(bmi>=30) {
      return Text("OBESE BMI",style:TextStyle(
        color:Color(0xffFF383C),
        fontSize:24,
        fontWeight: FontWeight(600)));
    }
    else{
      return Text("INVALID INPUT",style:TextStyle(
        color:Color(0xff081854),
        fontSize:24,
        fontWeight: FontWeight(600)));
    }
  }
  @override
  Widget build(BuildContext context) {
    double bmi = widget.weight/((widget.height / 100) * (widget.height / 100));
    int bmiInteger=bmi.toInt();
    double leftDecimalsDouble=(bmi-bmiInteger)*100;
    int leftDecimals=leftDecimalsDouble.toInt();
    return Scaffold(
      body:Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        // Text("${bmi.toStringAsFixed(2)}")
          children:[
            Container(
              alignment: Alignment.center,
              margin:EdgeInsets.only(top:54),
              child:Text("BMI CALCULATOR",
                style:TextStyle(
                  fontSize:17.6,
                    color:Color(0xff081854)
                )
              )
            ),
            SizedBox(height:60),
            Container(
                alignment: Alignment.center,
                // margin:EdgeInsets.only(top:54),
                child:Text("Body Mass Index",
                    style:TextStyle(
                        fontSize:27.78,
                        color:Color(0xff081854)
                    )
                )
            ),
            SizedBox(height:40),
            Container(
              width:320,height:416,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
                child:Column(
                  children:[
                    SizedBox(height:40),
                    Text("BMI Results",
                        style:TextStyle(
                        fontSize:32.69,
                        color:Color(0xff081854)
                    )),
                    Row(
                        children:[
                          Container(
                            margin:EdgeInsets.only(left:55),
                            child:Text("$bmiInteger",
                                style:TextStyle(
                                    color:Color(0xff6C63FF),
                                    fontSize: 130,
                                    fontWeight: FontWeight(600)
                                ))
                          ),
                          Container(margin:EdgeInsets.only(top:50,right:30),
                              child:Text(".$leftDecimals",
                                style:TextStyle(
                                    color:Color(0xff6C63FF),
                                    fontSize: 40,
                                    fontWeight: FontWeight(500)
                                )))]),
                          chosenText(bmi),
                        SizedBox(height:10),
                        Text("Underweight: BMI less than 18.5",
                            style:TextStyle(
                            color:Color(0xff00C8B3),
                              fontSize:13,
                                fontWeight:FontWeight(500))),
                    Text("Normal weight: BMI 18.5 to 24.9",
                        style:TextStyle(
                            color:Color(0xff34C759),
                            fontSize:13,
                            fontWeight:FontWeight(500))),
                    Text("Overweight: BMI 25 to 29.9",
                        style:TextStyle(
                            color:Color(0xffFF8D28),
                            fontSize:13,
                            fontWeight:FontWeight(500))),
                    Text("Obesity: 30 to 40",
                        style:TextStyle(
                            color:Color(0xffFF383C),
                            fontSize:13,
                            fontWeight:FontWeight(500)))
                  ])),
                  SizedBox(height:80),
            Container(
                width:332,height:75,
                child:Expanded(
                    child:ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor:WidgetStatePropertyAll(
                              Color(0xff6C63FF),
                            )),
                        onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>InputScreen(
                              ),
                            ),
                          );
                        },
                        child: Text("Re-Calculate",
                            style:TextStyle(
                                color:Colors.white,
                                fontSize: 17.6
                            )))
                )
            )
        ]
      )
    );
  }
}
