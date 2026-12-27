import "package:flutter/material.dart";
import "result_screen.dart";

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  String? gender;
  double height=175;
  int age=30;
  double weight=78;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
            body:Column(
                children:[
                  Container(
                    alignment: Alignment.center,
                    margin:EdgeInsets.only(top:54),
                      child:Text("BMI CALCULATOR",
                      style:TextStyle(
                        fontSize:17.6,
                        color:Color(0xff081854)
                      ))
                  ),
                  Container(
                      margin:EdgeInsets.only(top:42),
                    child:Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children:[
                          Container(
                            width:156,height:177,
                            decoration:BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color:Colors.white
                            ),
                            child:IconButton(
                              icon:Column(
                                  children:[
                                    Icon(Icons.male,size: 132,
                                        color:Color(0xff081854)),
                                    Container(
                                      margin:EdgeInsets.only(top:4),
                                      child:Text("Male",
                                          style:TextStyle(
                                              fontSize:17.6,
                                              color:Color(0xff081854)
                                          ))
                                    )
                                  ]
                              ),
                              onPressed:(){
                                gender="male";
                              }
                            )
                          ),
                          Container(
                              width:156,height:177,
                              decoration:BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color:Colors.white
                              ),
                              child:IconButton(
                                  icon:Column(
                                      children:[
                                        Icon(Icons.female,size: 132,
                                            color:Color(0xff081854)),
                                        Container(
                                            margin:EdgeInsets.only(top:4),
                                            child:Text("Female",
                                                style:TextStyle(
                                                    fontSize:17.6,
                                                    color:Color(0xff081854)
                                                ))
                                        )
                                      ]
                                  ),
                                  onPressed:(){
                                    gender="female";
                                  }
                              )
                          )
                        ]
                    )
                  ),
                  Container(
                    margin:EdgeInsets.symmetric(vertical: 25),
                    alignment: Alignment.center,
                      width:333, height:183,
                    decoration:BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child:Column(
                      children:[
                        Container(
                          margin: EdgeInsets.only(top:10),
                          child:Text("Height (CM)",
                          style:TextStyle(
                            color:Color(0xff081854),
                            fontSize: 17.6
                          ))
                        ),
                        Text("${height.toInt()}",
                        style:TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.w800,
                          color:Color(0xff6C63FF)
                        )),
                        Slider(
                              value:height,
                              min:30,
                              max:300,
                              thumbColor: Color(0xff6C63FF),
                              activeColor: Color(0xff6C63FF),
                              onChanged:(value){
                                setState((){
                                  height=value;
                                });
                              }
                          ),
                        Container(
                          padding:EdgeInsets.only(right:25,left:25,bottom:8),
                          child:Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children:[
                                Text("50 cm"),
                                Text("300cm")
                              ]
                          )
                        )
                      ]
                    )
                  ),
                  Container(
                    alignment: Alignment.center,
                    child:Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children:[
                        Container(
                          width:156,height:175,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child:Column(
                              children:[
                                SizedBox(height:20),
                                Text("Age",
                                style:TextStyle(
                                  color:Color(0xff2F2E41),
                                  fontSize: 17.6,
                                  fontWeight: FontWeight(400)
                                )),
                                Text("$age",style:TextStyle(
                                    fontSize: 50,
                                    fontWeight: FontWeight.w800,
                                    color:Color(0xff6C63FF))),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children:[
                                    Container(
                                      alignment: Alignment.center,
                                      width:34,height:34,
                                      decoration:BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color:Color(0xff081854)
                                      ),
                                      child:IconButton(
                                          padding: EdgeInsets.zero,
                                          constraints: BoxConstraints(),
                                        icon:Icon(Icons.remove,
                                        color:Colors.white,size: 30),
                                        onPressed:(){
                                          setState((){
                                            age--;
                                          });
                                        }
                                      )
                                    ),
                                    Container(
                                        alignment: Alignment.center,
                                        width:34,height:34,
                                        decoration:BoxDecoration(
                                            borderRadius: BorderRadius.circular(20),
                                            color:Color(0xff081854)
                                        ),
                                        child:IconButton(
                                            padding: EdgeInsets.zero,
                                            constraints: BoxConstraints(),
                                            icon:Icon(Icons.add,
                                                color:Colors.white,size: 30),
                                            onPressed:(){
                                              setState((){
                                                age++;
                                              });
                                            }
                                        )
                                    )
                                  ]
                                )
                              ]
                          )
                        ),
                        Container(
                            width:156,height:175,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12)
                            ),
                            child:Column(
                                children:[
                                  SizedBox(height:20),
                                  Text("Weight (KG)",
                                      style:TextStyle(
                                          color:Color(0xff2F2E41),
                                          fontSize: 17.6,
                                          fontWeight: FontWeight(400)
                                      )),
                                  Text("${weight.toInt()}",style:TextStyle(
                                      fontSize: 50,
                                      fontWeight: FontWeight.w800,
                                      color:Color(0xff6C63FF))),
                                  Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children:[
                                        Container(
                                            alignment: Alignment.center,
                                            width:34,height:34,
                                            decoration:BoxDecoration(
                                                borderRadius: BorderRadius.circular(20),
                                                color:Color(0xff081854)
                                            ),
                                            child:IconButton(
                                                padding: EdgeInsets.zero,
                                                constraints: BoxConstraints(),
                                                icon:Icon(Icons.remove,
                                                    color:Colors.white,size: 30),
                                                onPressed:(){
                                                  setState((){
                                                    weight--;
                                                  });
                                                }
                                            )
                                        ),
                                        Container(
                                            alignment: Alignment.center,
                                            width:34,height:34,
                                            decoration:BoxDecoration(
                                                borderRadius: BorderRadius.circular(20),
                                                color:Color(0xff081854)
                                            ),
                                            child:IconButton(
                                                padding: EdgeInsets.zero,
                                                constraints: BoxConstraints(),
                                                icon:Icon(Icons.add,
                                                    color:Colors.white,size: 30),
                                                onPressed:(){
                                                  setState((){
                                                    weight++;
                                                  });
                                                }))])]))])),
                            SizedBox(height:20),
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
                                            builder: (context) => ResultScreen(
                                              height: height,
                                              weight: weight,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Text("Calculate BMI",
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