import 'package:flutter/material.dart';

/*the purpose of this syntax is to import the flutter material design library
widget and tools for building a material design ui(google design system)


import- is a dart keyword to include external libraries

package:flutter/material.dart - refers to the material design package include
w/ flutter.containing widget,

This is essential for building Flutter apps w/ a standard UI

*/

void main(){
   runApp(const MyApp());
}

/*
The entry points of the flutter app

void main() - main function,the starting point of any dart program

run app()- is a flutter function that initialize the app and attached the root widget (MyApp) to the screen

const MyApp()) - creates an instance of MyApp class, marked as a constent

*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override //indicates this method override the ""build" method from StatelessWidget
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'Hello Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}


class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar:AppBar(
      title: const Text('THE AVENGER END GAME')
    ),
      body: Center(
        child : Column(
          mainAxisAlignment : MainAxisAlignment.center,
          children: [
            Image.network(
              'https://i0.wp.com/www.moviescut.com/wp-content/uploads/2012/12/Best-Hollywood-Movie-of-2012-Number-2-The-Avengers.jpg?fit=1024%2C576&ssl=1',
              width:500,
              height:500,
            ),              // image.network
            const SizedBox(height: 10),
            const Text (

              'AVENGER END GAME',
              style: TextStyle(fontSize:30),
            ), // text
          ],
        ),
      ),
    );
  }
}




/*
define as a root widget or main container

class MyApp- declares a custom class that extends statelessWidget

StatelessWidget- flutter base class for widget that don't change state (static UI)

const MyApp(({super.key})- constructor . w/ super.key passing an optional "key"


parameter to the parent StatelessWidget

Keys are used to identify the Widget uniquely.

const- ensure that the constructor creates a immutable instance.


----------------------------------------------------------------


Widget build(BuildContext context) - provide contextual information about widget
position in the widget tree


MaterialApp - flutter widget that sets up the app core structure,include
navigation,theme,home screen.


title: 'Hello Flutter', - sets the app title,visible on the device tast switcher

theme: ThemeData( primarySwatch:Color.blue),-defines the apps visual theme
w/ color Blue as the primary color,

home: const MyHomePage(),-sets the home screen to an instance of the homepage widget,


 */

