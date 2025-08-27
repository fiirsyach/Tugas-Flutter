// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return CupertinoApp(
//       title: 'Flutter Demo',
//       theme: CupertinoThemeData(
//         primaryColor: const Color.fromARGB(255, 201, 243, 123),
//       ),
//       home: Homepage(),
//     );
//   }
// }

// class Homepage extends StatelessWidget {
//   const Homepage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CupertinoNavigationBar.large(
//         largeTitle: Text('Profile', style: TextStyle(color: Colors.blue)),
//       ),
//       body: ListView(
//         children: [
//           ListTile(
//             leading: CircleAvatar(child: Icon(Icons.accessibility_outlined)),
//             title: Text('Alex'),
//             subtitle: Text('Senior Engineer'),
//           ),ListTile(
//             leading: CircleAvatar(child: Icon(Icons.accessibility_outlined)),
//             title: Text('Alex'),
//             subtitle: Text('Senior Engineer'),
//           ),
//           Card(
//             color: Colors.blueGrey,
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 children: [
//                   CircleAvatar(child: Icon(Icons.access_time_outlined)),
//                   SizedBox(
//                     width: MediaQuery.sizeOf(context).width - 80,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(left: 8.0),
//                           child: Text(
//                             'Alex',
//                             style: TextStyle(
//                               fontWeight: FontWeight.w600,
//                               fontSize: 18,
//                             ),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(left: 11.0),
//                           child: Text('senior engineer'),
//                         ),
//                         SizedBox(
//                           width: MediaQuery.sizeOf(context).width,
//                           child: Column(),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});


//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
    
//       _counter++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
    
//     return Scaffold(
//       appBar: AppBar(
       
//         title: Text(widget.title),
//       ),
//       body: Center(
        
//         child: Column(
          
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ), // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }

// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'UI Example',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: MainScreen(),
//     );
//   }
// }

// class MainScreen extends StatefulWidget {
//   @override
//   _MainScreenState createState() => _MainScreenState();
// }

// class _MainScreenState extends State<MainScreen> {
//   int _selectedIndex = 0;

//   final List<Widget> _screens = [
//     HomeScreen(),
//     DetailScreen(),
//     ProfileScreen(),
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(icon: Icon(Icons.info), label: "Detail"),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//         ],
//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//       ),
//     );
//   }
// }

// // ------------------ HOME SCREEN -------------------
// class HomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Home Screen")),
//       body: Column(
//         children: [
//           Image.network(
//             "data:image/jpeg;base64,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",
//             height: 100,
//             width: double.infinity,
//             fit: BoxFit.cover,
//           ),
//           Expanded(
//             child: GridView.count(
//               crossAxisCount: 2,
//               padding: EdgeInsets.all(8),
//               children: List.generate(4, (index) {
//                 return Card(
//                   child: Center(
//                     child: Text("Item ${index + 1}"),
//                   ),
//                 );
//               }),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ------------------ DETAIL SCREEN -------------------
// class DetailScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Detail Screen")),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Image.network(
//               "https://picsum.photos/500/250",
//               height: 200,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 children: List.generate(5, (index) {
//                   return Card(
//                     child: ListTile(
//                       leading: Icon(Icons.article),
//                       title: Text("Detail item ${index + 1}"),
//                       subtitle: Text("This is a description."),
//                     ),
//                   );
//                 }),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ------------------ PROFILE SCREEN -------------------
// class ProfileScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Profile Screen")),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Card(
//               margin: EdgeInsets.all(12),
//               child: ListTile(
//                 leading: CircleAvatar(
//                   backgroundImage: NetworkImage("https://picsum.photos/100"),
//                 ),
//                 title: Text("Nama User"),
//                 subtitle: Text("user@email.com"),
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Icon(Icons.settings),
//                 Icon(Icons.history),
//                 Icon(Icons.logout),
//               ],
//             ),
//             Column(
//               children: List.generate(5, (index) {
//                 return Card(
//                   child: ListTile(
//                     leading: CircleAvatar(child: Icon(Icons.check)),
//                     title: Text("Aktivitas ${index + 1}"),
//                     subtitle: Text("Deskripsi aktivitas."),
//                   ),
//                 );
//               }),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UI Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    DetailScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Detail"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}

// ------------------ HOME SCREEN -------------------
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: ListView(
        children: [
         ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              "https://images.unsplash.com/photo-1507525428034-b723cf961d3e", 
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
            return Center(child: CircularProgressIndicator());
           },
            errorBuilder: (context, error, stackTrace) {
            return Center(child: Icon(Icons.broken_image, size: 50));
            },
          ),
        ),

          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            padding: EdgeInsets.all(8),
            children: List.generate(6, (index) {
              return Card(
                child: Center(
                  child: Text("Item ${index + 1}"),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ------------------ DETAIL SCREEN -------------------
class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Screen")),
      body: ListView(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              "https://images.unsplash.com/photo-1507525428034-b723cf961d3e", 
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
            return Center(child: CircularProgressIndicator());
           },
            errorBuilder: (context, error, stackTrace) {
            return Center(child: Icon(Icons.broken_image, size: 50));
            },
          ),
        ),
          ...List.generate(5, (index) {
            return Card(
              child: ListTile(
                leading: Icon(Icons.article),
                title: Text("Detail item ${index + 1}"),
                subtitle: Text("This is a description."),
              ),
            );
          }),
        ],
      ),
    );
  }
}

// ------------------ PROFILE SCREEN -------------------
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Screen")),
      body: ListView(
        children: [
          Card(
            margin: EdgeInsets.all(12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage("https://play-lh.googleusercontent.com/D3DsGpigj7EaUfqUvO8DV6Q5pjeJhiJ7Clc8TmBLkse-EIwzzDT4lEJmBJGas--CvKSA"),
              ),
              title: Text("Nama User"),
              subtitle: Text("user@email.com"),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.settings),
              Icon(Icons.history),
              Icon(Icons.logout),
            ],
          ),
          ...List.generate(5, (index) {
            return Card(
              child: ListTile(
                leading: CircleAvatar(child: Icon(Icons.check)),
                title: Text("Aktivitas ${index + 1}"),
                subtitle: Text("Deskripsi aktivitas."),
              ),
            );
          }),
        ],
      ),
    );
  }
}
