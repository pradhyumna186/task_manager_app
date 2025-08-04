import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';
import '../../providers/task_provider.dart';
import '../../providers/category_provider.dart';
import '../../core/constants/app_constants.dart';
import '../../models/task.dart';
import '../../widgets/tasks/task_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    final authProvider = context.read<AuthProvider>();
    final categoryProvider = context.read<CategoryProvider>();
    
    if (authProvider.currentUser != null) {
      // Create default categories if user doesn't have any
      final userCategories = categoryProvider.getCategoriesByUserId(authProvider.currentUser!.id);
      if (userCategories.isEmpty) {
        await categoryProvider.createDefaultCategories(authProvider.currentUser!.id);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthProvider>().logout();
            },
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: AppConstants.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.task),
            label: AppConstants.tasks,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: AppConstants.profile,
          ),
        ],
      ),
      floatingActionButton: _currentIndex == 1
          ? FloatingActionButton(
              onPressed: () {
                context.push('/add-task');
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildTasksTab();
      case 2:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  Widget _buildHomeTab() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (authProvider.currentUser == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Consumer<TaskProvider>(
          builder: (context, taskProvider, child) {
            final userTasks = taskProvider.getTasksByUserId(authProvider.currentUser!.id);
            final todayTasks = taskProvider.getTodayTasks(authProvider.currentUser!.id);
            final overdueTasks = taskProvider.getOverdueTasks(authProvider.currentUser!.id);

            return Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome Message
                  Text(
                    'Welcome back, ${authProvider.currentUser!.name}!',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppConstants.paddingLarge),

                  // Statistics Cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          'Total Tasks',
                          userTasks.length.toString(),
                          Icons.task,
                          AppConstants.primaryColor,
                        ),
                      ),
                      const SizedBox(width: AppConstants.paddingMedium),
                      Expanded(
                        child: _buildStatCard(
                          'Today',
                          todayTasks.length.toString(),
                          Icons.today,
                          AppConstants.successColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          'Overdue',
                          overdueTasks.length.toString(),
                          Icons.warning,
                          AppConstants.errorColor,
                        ),
                      ),
                      const SizedBox(width: AppConstants.paddingMedium),
                      Expanded(
                        child: _buildStatCard(
                          'Completed',
                          userTasks.where((task) => task.status == TaskStatus.completed).length.toString(),
                          Icons.check_circle,
                          AppConstants.successColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingLarge),

                  // Recent Tasks
                  Text(
                    'Recent Tasks',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  Expanded(
                    child: userTasks.isEmpty
                        ? const Center(
                            child: Text('No tasks yet. Create your first task!'),
                          )
                        : ListView.builder(
                            itemCount: userTasks.take(5).length,
                            itemBuilder: (context, index) {
                              final task = userTasks[index];
                              return TaskCard(
                                task: task,
                                onTap: () {
                                  context.push('/task-detail', extra: task);
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTasksTab() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (authProvider.currentUser == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Consumer<TaskProvider>(
          builder: (context, taskProvider, child) {
            final userTasks = taskProvider.getTasksByUserId(authProvider.currentUser!.id);

            return userTasks.isEmpty
                ? const Center(
                    child: Text('No tasks yet. Create your first task!'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(AppConstants.paddingMedium),
                    itemCount: userTasks.length,
                    itemBuilder: (context, index) {
                      final task = userTasks[index];
                      return TaskCard(
                        task: task,
                        onTap: () {
                          context.push('/task-detail', extra: task);
                        },
                      );
                    },
                  );
          },
        );
      },
    );
  }

  Widget _buildProfileTab() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (authProvider.currentUser == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: AppConstants.primaryColor,
                child: Icon(
                  Icons.person,
                  size: 50,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppConstants.paddingMedium),
              Text(
                authProvider.currentUser!.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              Text(
                authProvider.currentUser!.email,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),
              
              // Profile Options
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Edit Profile'),
                onTap: () {
                  // TODO: Navigate to edit profile screen
                },
              ),
                             ListTile(
                 leading: const Icon(Icons.settings),
                 title: const Text('Settings'),
                 onTap: () {
                   context.push('/settings');
                 },
               ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () {
                  authProvider.logout();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: AppConstants.paddingSmall),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }



  Widget _buildPriorityChip(Priority priority) {
    Color color;
    String label;

    switch (priority) {
      case Priority.low:
        color = AppConstants.lowPriorityColor;
        label = AppConstants.lowPriority;
        break;
      case Priority.medium:
        color = AppConstants.mediumPriorityColor;
        label = AppConstants.mediumPriority;
        break;
      case Priority.high:
        color = AppConstants.highPriorityColor;
        label = AppConstants.highPriority;
        break;
      case Priority.urgent:
        color = AppConstants.urgentPriorityColor;
        label = AppConstants.urgentPriority;
        break;
    }

    return Chip(
      label: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      backgroundColor: color,
    );
  }


} 