
import 'dart:ui';

import 'package:fitness_app/pages/main.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        

        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage("login.jpg"),
        //     fit: BoxFit.cover,
        //   ),
        // ),

        child: Container(
          // color: Colors.black.withOpacity(0.45),
          color: Colors.white,
         
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 20,
                ),
                

                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // LOGO
                    Container(
                      height: 300,
                      width: 400,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(1),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Image.asset(
                          "logo.jpg",
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // TITLE
                    const Text(
                      "Welcome Back",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Login to continue your journey",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.deepPurple),
                    ),

                    const SizedBox(height: 40),

                    // GLASS CARD
                    ClipRRect(
                      borderRadius: BorderRadius.circular(25),

                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),

                        child: Container(
                          padding: const EdgeInsets.all(20),

                          decoration: BoxDecoration(
                            color: Colors.purple.shade100.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(25),

                            border: Border.all(color: Colors.white24),
                          ),

                          child: Column(
                            children: [
                              // EMAIL
                              TextField(
                                controller: emailController,

                                style: const TextStyle(color: Colors.deepPurple),

                                decoration: InputDecoration(
                                  hintText: "Email Address",
                                  hintStyle: const TextStyle(
                                    color: Colors.deepPurple,
                                  ),

                                  prefixIcon: const Icon(
                                    Icons.email,
                                    color: Colors.deepPurple,
                                  ),

                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.1),

                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                              // PASSWORD
                              TextField(
                                controller: passwordController,
                                obscureText: true,

                                style: const TextStyle(color: Colors.deepPurple),

                                decoration: InputDecoration(
                                  hintText: "Password",
                                  hintStyle: const TextStyle(
                                    color: Colors.deepPurple,
                                  ),

                                  prefixIcon: const Icon(
                                    Icons.lock,
                                    color: Colors.deepPurple,
                                  ),

                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.1),

                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 30),

                              // LOGIN BUTTON
                              SizedBox(
                                width: double.infinity,
                                height: 55,

                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.deepPurple,
                                    foregroundColor: Colors.white,

                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),

                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            IntroductionPage(),
                                      ),
                                    );
                                    print(emailController.text);
                                    print(passwordController.text);
                                  },

                                  child: const Text(
                                    "LOGIN",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 15),

                              TextButton(
                                onPressed: () {},

                                child: const Text(
                                  "Forgot Password?",
                                  style: TextStyle(color: Colors.deepPurple),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
