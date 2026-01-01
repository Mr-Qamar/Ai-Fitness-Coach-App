import 'package:flutter/material.dart';
import 'package:final_year_project/features/chat_bot/presentation/screens/chatbot_screen.dart';

class CustomFloatingActionButton extends StatelessWidget {
  const CustomFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height; 
   return Positioned(
              left: (screenWidth / 2) - 28,
              top: screenHeight * 0.85,
              child: FloatingActionButton(
                        shape: const CircleBorder(),
                        backgroundColor: Colors.blue,
                        onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ChatbotScreen(),
                ),
              );
                        },
                        child: Image.asset('assets/chat_icon.png', fit: BoxFit.cover, color: Colors.white),
                      ),
            );
  }
}