import 'package:go_router/go_router.dart';

import '../features/expenses/presentation/screens/add_expense_screen.dart';
import '../features/expenses/presentation/screens/edit_expense_screen.dart';
import '../features/expenses/presentation/screens/expense_list_screen.dart';
import '../features/expenses/presentation/screens/summary_screen.dart';
import '../core/main_navigation_screen.dart';

final appRouter = GoRouter(
    initialLocation: '/expenses',
    routes: [
        StatefulShellRoute.indexedStack(
            builder: (context, state, navigationShell){
                return MainNavigationScreen(navigationShell: navigationShell);
            },
            branches: [
                StatefulShellBranch(
                    routes: [
                        GoRoute(
                            path: '/expenses',
                            builder: (context, state) => const ExpenseList(),
                        )
                    ]
                ),
                StatefulShellBranch(
                    routes: [
                        GoRoute(
                            path: '/summary',
                            builder: (context, state) => const SummaryScreen(),
                        )
                    ]
                ),
            ]
        ),
        GoRoute(
            path: '/expenses/add',
            builder: (context, state) => const AddExpenseScreen(),
        ),
        GoRoute(
            path: '/expenses/:id/edit',
            builder: (context, state) => EditExpenseScreen(expenseId: state.pathParameters['id']!),
        )
    ]
);