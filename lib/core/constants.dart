/// Standard terminology and default constants shared across UI and logic.
class AppTerms {
  AppTerms._();

  static const String appName = 'Campus Navigator';
  static const String section = 'Section';
  static const String sections = 'Sections';
  static const String location = 'Location';
  static const String locations = 'Locations';
  static const String route = 'Route';
  static const String routes = 'Routes';
  static const String waypoint = 'Waypoint';
  static const String waypoints = 'Waypoints';
  static const String startingPoint = 'Starting point';
  static const String destination = 'Destination';
  static const String navigate = 'Navigate';
  static const String askNavigator = 'Ask Navigator';
  static const String messages = 'Messages';
  static const String contactAdmin = 'Contact Admin';

  static const List<String> defaultSections = <String>[
    'Lecture Rooms',
    'Examination Halls',
    "Teachers' Offices",
    'Labs',
    'Facilities',
  ];

  static const List<String> suggestedQuestions = <String>[
    'How do I navigate to a lecture room?',
    'How does Simulation mode work?',
    'How do I choose a different Starting point?',
    'How does an Admin record a route?',
    'What if I cannot find my room or teacher?',
  ];
}
