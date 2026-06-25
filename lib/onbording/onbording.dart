import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../Core/app_coloer.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../auth/presentation/login_screen.dart';

class Onbording extends StatelessWidget {
  const Onbording({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Column(
            children: [
              SizedBox(height: 300),
              SvgPicture.asset(
                'assets/icon/icon.svg',
                color: AppColors.primaryColor,
              ),
              SizedBox(height: 30),
              Text(
                '    Welcome \nto our News 24',
                style: GoogleFonts.gabarito(
                  fontSize: 30,
                  color: AppColors.textColor2,
                ),
              ),
              SizedBox(height: 200),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: Text(
                  'Get Started',
                  style: GoogleFonts.poppins(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.textColor1,
                  fixedSize: Size(353, 64),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
