import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:password_saver/widgets/image.dart';
import '../database/database_services.dart';
import '../pages/menu_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final LocalAuthentication auth = LocalAuthentication();
  final _databaseServices = DatabaseServices.instance;
  bool biometricAvaliable = false;
  bool isLoding = false;
  bool theme = true;

  @override void initState() {
    super.initState();
    _checkBiometricAvaliability();
    checkTheme();
  }


  // This method verify if the device has the biometric service avaliable.
  Future<void> _checkBiometricAvaliability() async {
    late bool avaliable;
    try {
      avaliable = await auth.canCheckBiometrics;
      setState(() {
        biometricAvaliable = avaliable;
      });
    } catch (e) {
      showError(e);
    }
  }

  // It is a method to check the theme the user choose previously.
  Future<void> checkTheme() async {
    bool themeSelected = await _databaseServices.getTheme(0);

    if(themeSelected) {
      bool themeValue = await _databaseServices.getTheme(1);
      setState(() {
        theme = themeValue;
      });
      return;
    }

    _databaseServices.addTheme(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 26, 33, 36),
        surfaceTintColor: Colors.transparent,
      ),
      body: _body(),
    );
  }
  
  Widget _body() {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      height: size.height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 26, 33, 36),
            Color.fromARGB(255, 22, 29, 32),
          ],
        ),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 1,
            child: const Text(
              "Password Saver",
              style: TextStyle(
                fontSize: 35,
                color: Color.fromARGB(255, 243, 251, 255),
                fontWeight: FontWeight.bold
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: FractionallySizedBox(
              widthFactor: 0.8,
              child: Opacity(
                opacity: 0.8, 
                child: ImageWidget(height: 300, path: "images/logo_image.png")
              ),
            ),
          ),
          if (biometricAvaliable)...[
            Expanded(
              flex: 2,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 10,
                    children: <Widget> [
                      GestureDetector(
                        onTap: isLoding ? null : _biometricAuthentication,
                        child: Card(
                          elevation: 10,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50)
                          ),
                          color: Colors.transparent,
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color.fromARGB(255, 243, 251, 255),
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color.fromARGB(255, 26, 33, 36),
                                  Color.fromARGB(255, 22, 29, 32),
                                ],
                              ),
                            ),
                            child: isLoding 
                              ? CircularProgressIndicator(color: Color.fromARGB(255, 243, 251, 255))
                              : Icon(Icons.fingerprint, color: Color.fromARGB(255, 243, 251, 255), size: 40),
                          ),
                        ),
                      ),
                      const Text(
                        "Press the button to authenticate",
                        style: TextStyle(
                          fontSize: 18,
                          color: Color.fromARGB(255, 243, 251, 255),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ], 
        ],
      ),
    );
  }
  
  // Method that check the authentication
  Future<void> _biometricAuthentication() async {
    if (!biometricAvaliable) return;

    setState(() {
      isLoding = true;
    });

    try {
      bool autenticate = await auth.authenticate(
        localizedReason: "Please press the biometric button on the phone",
        options: AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if(autenticate) {
        _navigateToMenuPage();
      } else {
        resetLoading("");
      }
    } catch (e) {
      showError(e);
    }
  }
  
  void showError(e) {
    setState(() {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    });
  }
  
  void _navigateToMenuPage() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => MenuPage(theme))
    ).then(
      resetLoading,
    );
  }

  resetLoading(value) {
    setState(() {
      isLoding = false;
      checkTheme();
    });
  }
}