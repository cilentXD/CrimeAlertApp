import 'dart:ui';

import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../core/app_export.dart';

class CitizenHeaderWidget extends StatelessWidget {
  const CitizenHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          color: Colors.black.withOpacity(0.3),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo and Title
              Row(
                children: [
                  Image.asset(
                    'assets/icons/icon.png',
                    height: 12.w, // Further increased icon size
                    width: 12.w,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'Crime News',
                    style: AppTheme.darkTheme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              // Action Icons
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      // Handle menu action
                    },
                    icon: Icon(
                      Icons.menu,
                      color: AppTheme.darkTheme.colorScheme.onSurface,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: 2.w),
                  GestureDetector(
                    onTap: () {
                      // Handle profile action
                    },
                    child: CircleAvatar(
                      radius: 5.w, // Set a suitable radius
                      backgroundImage: const NetworkImage(
                        'https://images.pexels.com/photos/3763188/pexels-photo-3763188.jpeg?auto=compress&cs=tinysrgb&w=150',
                      ),
                      backgroundColor: Colors.grey[200], // Fallback color
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
