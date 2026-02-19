
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
  
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/home',
      routes: {
        '/home': (context) => HomeScreen(),
        '/about': (context) => AboutScreen(),
        '/contact': (context) => ContactScreen(),
        '/login': (context) => LoginScreen(),
      },
    );
  }
}
// a Reusable Drawer Widget

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Icon(Icons.home),
          ),
          SizedBox(height: 30),
          // our navigation items
          ListTile(
            title: Text('Home'),
            onTap: () {
              Navigator.pushNamed(context, '/home');
            },
          ),
          ListTile(
            title: Text('About'),
            onTap: () {
              Navigator.pushNamed(context, '/about');
            },
          ),
          ListTile(
            title: Text('Contact'),
            onTap: () {
              Navigator.pushNamed(context, '/contact');
            },
          ),
          ListTile(
            title: Text('Login'),
            onTap: () {
              Navigator.pushNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}

/*what we gonna do in navigation
1. we will create a home page with /home route
2. we will create a about page with /about route
3. we will create a contact page with /contact route
4. we will create a login page with /login route
5. connect all the pages with each other using 
Navigator.pushNamed(context, '/routeName') method
*/
//===============================home screen===============================

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});
  final List<String> data = ['Flutter', 'Dart', 'Firebase', 'API'];
  void getData(){
    print('data from home screen');
    print(data);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            backgroundColor: Colors.blue,
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_mail),
            label: 'Contact',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.login),
            label: 'Login',
          ),
        ],
        onTap: (value) => {
            if(value == 0){
              Navigator.pushNamed(context, '/home')
            } else if(value == 1){
              Navigator.pushNamed(context, '/about')
            } else if(value == 2){
              Navigator.pushNamed(context, '/contact')
            } else if(value == 3){
              Navigator.pushNamed(context, '/login')
            }
        },
      ),
      drawer: Sidebar(),
      appBar: AppBar(title: Text('Home Screen')),
      body: Center(child: TextButton(onPressed: getData, child: Text('Get Data'))),
    );
  }

}
//===============================about screen===============================

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('About Screen')),
      body: Center(child: Text('Welcome to About Screen')),
    );
  }
}
//===============================contact screen===============================

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {

      void initState(){
        super.initState();
        runAllRequests();
      }
      Future<void> runAllRequests() async {
        await  fetchUsers();//
        await  createUser();//
        await  updateUser();//
        // await  patchUser();//
        // await  deleteUser();//
      }

      Future<void>  fetchUsers() async{
        final response = await http.get
        (Uri.parse('https://jsonplaceholder.typicode.com/users'));
        print('----------------GET----------------');
        print('Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
      Future<void> createUser() async{
        final response = await http.post(
          Uri.parse('https://jsonplaceholder.typicode.com/users'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'phone': '123-456-7890',
          }),
        );
        print('----------------POST----------------');
        print('Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }

      Future<void> updateUser() async{
        final response = await http.put(
          Uri.parse('https://jsonplaceholder.typicode.com/users/1'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'name': 'Jane Doe',
            'email': 'obed@smat.dev',
            'phone': '987-654-3210',
          }),
        );
        print('----------------PUT----------------');
        print('Status code: ${response.statusCode}'); 
        print('Response body: ${response.body}');
      }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('contact Screen')),
      body: Center(
        child: Column(
          children: [
            Image(image: AssetImage(  'assets/item.png')),
            Image(image: NetworkImage('https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d'))
          ],
        ),
      ),
    );
  }
}
//===============================login screen===============================

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Screen')),
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            elevation: 8,
            margin: EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)),
              child: Padding(padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.lock, size: 60,color: Colors.blue,),
                  SizedBox(height: 20),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: Icon(Icons.email),
                    ),
                  ),
                
             
                  SizedBox(height: 20),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () => {},
                    child: Text('SUBMIT',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                    )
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
