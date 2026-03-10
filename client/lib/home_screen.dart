/// CODE FOLLOWS WCAG 2.1 AA Accessibility guidelines on this screen
import 'package:client/common/utils/app_colours.dart';
import 'package:client/common/widgets/glass_option_card.dart';
import 'package:client/features/floor/presentation/floor_plan_viewer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  // Flag to ensure animations are only handled once during the widget lifecycle
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // WCAG 2.2.2 (Pause, Stop, Hide): Respect system "Reduce Motion" settings
    if (!_hasAnimated) {
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.value = 1.0; // Skip animation completely
      } else {
        _controller.forward();
      }
      _hasAnimated = true;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          // Direction of gradient
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColours.darkRed,
              AppColours.strongRed,
              AppColours.lightOrangeyGray,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 50),

                      // Hero Badge
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(22),
                          child: Image.asset(
                            "assets/Oriental-Museum-Thacker-Gallery.jpg",
                            // WCAG 1.1.1 (Non-text Content): Screen reader description
                            semanticLabel:
                                'The Thacker Gallery at the Oriental Museum',
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Title
                      // WCAG 1.3.1 (Info and Relationships): Mark as a Header
                      Semantics(
                        header: true,
                        child: const Text(
                          'Oriental Museum',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'PlayfairDisplay',
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Artefact Recommender System',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          // WCAG 1.4.3 (Contrast Minimum): Removed alpha reduction to guarantee 4.5:1 contrast
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // WCAG 4.1.2 (Name, Role, Value): Define as a button
                      Semantics(
                        button: true,
                        label: 'Scan Artefact',
                        hint: 'Opens the camera to identify an artefact',
                        child: GlassOptionCard(
                          icon: Icons.camera_alt_outlined,
                          title: 'Scan Artefact',
                          description:
                              'Take a photo to identify and explore its history',
                          onTap: () {
                            Navigator.pushNamed(context, '/camera');
                          },
                        ),
                      ),
                      const SizedBox(height: 12),

                      // WCAG 4.1.2: Define as a button
                      Semantics(
                        button: true,
                        label: 'View Floor Plan',
                        hint: 'Opens an interactive 3D map of the museum',
                        child: GlassOptionCard(
                          icon:
                              Icons.map_outlined, // Better icon for a floor plan
                          title: 'Explore Museum Map',
                          description: 'View the 3D layout and find galleries',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FloorPlanScreen(),
                              ),
                            );
                          },
                        ),
                      ),

                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            // Darkened background for better text contrast
                            color: Colors.black.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Powered by AI',
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  // WCAG 1.4.3: Removed alpha for maximum contrast
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
