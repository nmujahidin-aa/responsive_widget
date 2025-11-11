import "package:flutter/material.dart";

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context){
    final screenSize = MediaQuery.of(context).size;
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      appBar: AppBar(title: Text('media Query ')),
      body: Padding(
        padding: EdgeInsets.only(top: topPadding),
        child: LayoutBuilder(
          builder: (context, constraints){
            if(constraints.maxWidth < 600){
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildBox(Colors.blue, screenSize.width),
                    SizedBox(height: 20),
                    buildBox(Colors.green, screenSize.width),
                  ],
                ),
              );
            } else {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children:[
                  buildBox(Colors.blue, screenSize.width / 2),
                  buildBox(Colors.green, screenSize.width / 2),
                ]
              );
            }
          }
        )
      )
    );
  }
  Widget buildBox(Color color, double width){
    return Container(
      width: width * 8.0,
      height: 100,
      color: color,
      child: Center(
        child: Text('Hello World', style: TextStyle(color: Colors.white, fontSize: 24)),
      )
    );
  }
}