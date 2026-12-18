import 'package:go_router/go_router.dart';
import '../features/todo/screens/home_screen.dart';
import '../features/todo/screens/add_todo_screen.dart';
import '../features/todo/screens/todo_details_screen.dart';
import '../features/todo/screens/edit_todo_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/add',
      builder: (context, state) => const AddTodoScreen(),
    ),
    GoRoute(
      path: '/details/:id',
      builder: (context, state) =>
          TodoDetailsScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/edit/:id',
      builder: (context, state) =>
          EditTodoScreen(id: state.pathParameters['id']!),
    ),
  ],
);