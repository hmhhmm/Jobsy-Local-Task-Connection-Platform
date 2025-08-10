import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/auth/onboarding_screen.dart';
import '../../models/user_model.dart';
import '../../screens/user/user_home_screen.dart';
import '../../screens/user/post_task_screen.dart';
import '../../screens/user/task_details_screen.dart';
import '../../screens/user/worker_profile_screen.dart' as user_worker_profile;
import '../../screens/user/chat_screen.dart';
import '../../screens/user/user_profile_screen.dart';
import '../../screens/worker/worker_home_screen.dart';
import '../../screens/worker/task_browse_screen.dart';
import '../../screens/worker/worker_profile_screen.dart' as worker_profile;
import '../../screens/worker/worker_chat_screen.dart';
import '../../screens/user/worker_selection_screen.dart';
import '../../screens/user/instant_hire_screen.dart';
import '../../screens/user/track_progress_screen.dart';
import '../../screens/user/rate_worker_screen.dart';
// import '../../screens/shared/error_screen.dart'; // Removed - no longer needed

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/onboarding',
    debugLogDiagnostics: true,
    routes: [
      // Onboarding
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      
      // Authentication Routes
      GoRoute(
        path: '/auth/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/register',
        name: 'register',
        builder: (context, state) {
          final userType = state.extra as UserType?;
          return RegisterScreen(userType: userType);
        },
      ),
      // Legacy routes for backward compatibility
      GoRoute(
        path: '/login',
        name: 'login-legacy',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register-legacy',
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // User Routes
      GoRoute(
        path: '/user',
        name: 'user',
        builder: (context, state) => const UserHomeScreen(),
        routes: [
          GoRoute(
            path: 'post-task',
            name: 'post-task',
            builder: (context, state) => const PostTaskScreen(),
          ),
          GoRoute(
            path: 'task/:taskId',
            name: 'task-details',
            builder: (context, state) {
              final taskId = state.pathParameters['taskId']!;
              return TaskDetailsScreen(taskId: taskId);
            },
          ),
          GoRoute(
            path: 'worker/:workerId',
            name: 'user-worker-profile',
            builder: (context, state) {
              final workerId = state.pathParameters['workerId']!;
              return user_worker_profile.WorkerProfileScreen(workerId: workerId);
            },
          ),
          GoRoute(
            path: 'workers',
            name: 'user-workers',
            builder: (context, state) => const WorkerSelectionScreen(),
          ),
          GoRoute(
            path: 'instant-hire',
            name: 'user-instant-hire',
            builder: (context, state) => const InstantHireScreen(),
          ),
          GoRoute(
            path: 'track/:taskId',
            name: 'user-track',
            builder: (context, state) {
              final taskId = state.pathParameters['taskId']!;
              return TrackProgressScreen(taskId: taskId);
            },
          ),
          GoRoute(
            path: 'rate/:taskId',
            name: 'user-rate',
            builder: (context, state) {
              final taskId = state.pathParameters['taskId']!;
              return RateWorkerScreen(taskId: taskId);
            },
          ),
          GoRoute(
            path: 'chat/:chatId',
            name: 'user-chat',
            builder: (context, state) {
              final chatId = state.pathParameters['chatId']!;
              return ChatScreen(chatId: chatId);
            },
          ),
          GoRoute(
            path: 'profile',
            name: 'user-profile',
            builder: (context, state) => const UserProfileScreen(),
          ),
        ],
      ),
      
      // Worker Routes
      GoRoute(
        path: '/worker',
        name: 'worker',
        builder: (context, state) => const WorkerHomeScreen(),
        routes: [
          GoRoute(
            path: 'browse',
            name: 'task-browse',
            builder: (context, state) => const TaskBrowseScreen(),
          ),
          GoRoute(
            path: 'task/:taskId',
            name: 'worker-task-details',
            builder: (context, state) {
              final taskId = state.pathParameters['taskId']!;
              return TaskDetailsScreen(taskId: taskId);
            },
          ),
          GoRoute(
            path: 'profile',
            name: 'worker-profile',
            builder: (context, state) => const worker_profile.WorkerProfileScreen(),
          ),
          GoRoute(
            path: 'chat',
            name: 'worker-chat',
            builder: (context, state) => const WorkerChatScreen(),
          ),
        ],
      ),
      
      // Error Route - removed to prevent error screen from showing
    ],
    
    // Error handling - removed to prevent error screen from showing
    
    // Redirect logic based on authentication and user type
    redirect: (context, state) {
      // Add authentication logic here
      // For now, return null to allow all routes
      return null;
    },
  );
}
