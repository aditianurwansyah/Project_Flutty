class AppRoutes {
  static const String home = '/';
  static const String courseList = '/courses';
  static const String courseDetail = '/course-detail';
  static const String simulation = '/simulation';
  static const String profile = '/profile';
  static const String about = '/about';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => MainNavigationPage());

      case courseDetail:
        final course = settings.arguments as Course;
        return MaterialPageRoute(
          builder: (_) => CourseDetailScreen(course: course),
        );

      case simulation:
        final url = settings.arguments as String;
        return MaterialPageRoute(builder: (_) => SimulationScreen(url: url));

      case profile:
        return MaterialPageRoute(builder: (_) => ProfileScreen());

      case about:
        return MaterialPageRoute(builder: (_) => AboutScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Page not found: ${settings.name}')),
          ),
        );
    }
  }
}
