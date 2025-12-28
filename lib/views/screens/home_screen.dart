import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/note_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../models/note_model.dart';
import '../../utils/constants.dart';
import '../widgets/note_card.dart';
import 'add_edit_note_screen.dart';
import 'note_detail_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NoteController>().loadNotes();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authController = context.watch<AuthController>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(_isSearching ? Icons.close : Icons.search),
          onPressed: () {
            setState(() {
              _isSearching = !_isSearching;
              if (!_isSearching) {
                _searchController.clear();
                context.read<NoteController>().searchNotes('');
              }
            });
          },
        ),

        // TITLE
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search notes...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.white70),
                ),
                style: const TextStyle(color: Colors.white),
                onChanged: (value) {
                  context.read<NoteController>().searchNotes(value);
                },
              )
            : const Text(
                'Smart Notes',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterBottomSheet,
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            offset: const Offset(0, 50),
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                value: 'dark_mode',
                child: Row(
                  children: [
                    Icon(
                      context.read<ThemeController>().isDarkMode
                          ? Icons.light_mode
                          : Icons.dark_mode,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      context.read<ThemeController>().isDarkMode
                          ? 'Light Mode'
                          : 'Dark Mode',
                    ),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'user_info',
                enabled: false,
                child: Row(
                  children: [
                    const Icon(Icons.person, color: Colors.grey),
                    const SizedBox(width: 12),
                    Text(
                      'User: ${authController.username}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 12),
                    Text('Logout', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
            onSelected: (String value) {
              switch (value) {
                case 'dark_mode':
                  context.read<ThemeController>().toggleTheme();
                  break;
                case 'logout':
                  _handleLogout();
                  break;
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilterChips(),
          Expanded(
            child: Consumer<NoteController>(
              builder: (context, controller, child) {
                if (controller.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.notes.isEmpty) {
                  return _buildEmptyState();
                }

                return ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 80),
                  itemCount: controller.notes.length,
                  itemBuilder: (context, index) {
                    final note = controller.notes[index];
                    return NoteCard(
                      note: note,
                      onTap: () => _navigateToDetail(note),
                      onToggle: () => controller.toggleNoteStatus(note),
                      onDelete: () => _deleteNote(controller, note.id!),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToAddNote,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('New Note', style: TextStyle(color: Colors.white)),
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildFilterChips() {
    return Consumer<NoteController>(
      builder: (context, controller, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // Status Filter
                ChoiceChip(
                  label: Text(controller.filterStatus),
                  selected: controller.filterStatus != AppConstants.filterAll,
                  onSelected: (_) => _showStatusFilter(),
                ),

                const SizedBox(width: 8),

                // Category Filter
                ChoiceChip(
                  label: Text(controller.selectedCategory),
                  selected: controller.selectedCategory != 'All',
                  onSelected: (_) => _showCategoryFilter(),
                ),

                const SizedBox(width: 8),

                // Sort
                ActionChip(
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.sort, size: 16),
                      const SizedBox(width: 4),
                      Text(controller.sortOption.split(' ')[0]),
                    ],
                  ),
                  onPressed: _showSortOptions,
                ),

                // Clear Filters
                if (controller.searchQuery.isNotEmpty ||
                    controller.filterStatus != AppConstants.filterAll ||
                    controller.selectedCategory != 'All')
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ActionChip(
                      label: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.clear, size: 16),
                          SizedBox(width: 4),
                          Text('Clear'),
                        ],
                      ),
                      onPressed: () {
                        controller.clearFilters();
                        _searchController.clear();
                        setState(() {
                          _isSearching = false;
                        });
                      },
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filter & Sort',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.check_circle_outline),
              title: const Text('Status'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pop(context);
                _showStatusFilter();
              },
            ),
            ListTile(
              leading: const Icon(Icons.category_outlined),
              title: const Text('Category'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pop(context);
                _showCategoryFilter();
              },
            ),
            ListTile(
              leading: const Icon(Icons.sort),
              title: const Text('Sort By'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pop(context);
                _showSortOptions();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showStatusFilter() {
    final controller = context.read<NoteController>();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter by Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('All'),
              value: AppConstants.filterAll,
              groupValue: controller.filterStatus,
              onChanged: (value) {
                controller.filterByStatus(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Done'),
              value: AppConstants.filterDone,
              groupValue: controller.filterStatus,
              onChanged: (value) {
                controller.filterByStatus(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Not Done'),
              value: AppConstants.filterNotDone,
              groupValue: controller.filterStatus,
              onChanged: (value) {
                controller.filterByStatus(value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCategoryFilter() {
    final controller = context.read<NoteController>();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter by Category'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: controller.categories.map((category) {
              return RadioListTile<String>(
                title: Text(category),
                value: category,
                groupValue: controller.selectedCategory,
                onChanged: (value) {
                  controller.filterByCategory(value!);
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showSortOptions() {
    final controller = context.read<NoteController>();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sort By'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: AppConstants.sortOptions.map((option) {
            return RadioListTile<String>(
              title: Text(option),
              value: option,
              groupValue: controller.sortOption,
              onChanged: (value) {
                controller.sortNotes(value!);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final controller = context.read<NoteController>();
    final hasFilters =
        controller.searchQuery.isNotEmpty ||
        controller.filterStatus != AppConstants.filterAll ||
        controller.selectedCategory != 'All';
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            hasFilters ? Icons.search_off : Icons.note_alt_outlined,
            size: 100,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            hasFilters ? 'No notes found' : 'No notes yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hasFilters
                ? 'Try adjusting your filters'
                : 'Tap the button below to create your first note',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
          if (hasFilters) ...[
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                controller.clearFilters();
                _searchController.clear();
                setState(() {
                  _isSearching = false;
                });
              },
              icon: const Icon(Icons.clear),
              label: const Text('Clear Filters'),
            ),
          ],
        ],
      ),
    );
  }

  void _navigateToAddNote() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddEditNoteScreen()),
    );
    if (result == true) {
      _showSnackBar('Note added successfully');
    }
  }

  void _navigateToDetail(Note note) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NoteDetailScreen(note: note)),
    );
    if (result == true) {
      _showSnackBar('Note updated successfully');
    }
  }

  void _deleteNote(NoteController controller, int id) async {
    final success = await controller.deleteNote(id);
    if (success) {
      _showSnackBar('Note deleted successfully');
    } else {
      _showSnackBar('Failed to delete note', isError: true);
    }
  }

  void _handleLogout() {
    Future.delayed(const Duration(milliseconds: 100), () {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(foregroundColor: Colors.grey),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await context.read<AuthController>().logout();
                if (mounted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                }
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Logout'),
            ),
          ],
        ),
      );
    });
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
