import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/admin_api.dart';

class StaffDirectoryPage extends ConsumerStatefulWidget {
  const StaffDirectoryPage({super.key});

  @override
  ConsumerState<StaffDirectoryPage> createState() => _StaffDirectoryPageState();
}

class _StaffDirectoryPageState extends ConsumerState<StaffDirectoryPage> {

  bool _isLoading = true;
  List<dynamic> _staffList = [];

  @override
  void initState() {
    super.initState();
    _fetchStaff();
  }

  Future<void> _fetchStaff() async {
    setState(() => _isLoading = true);
    try {
      final dynamic res = await AdminApi().getStaffDirectory();
      if (res is List) {
        _staffList = res;
      } else if (res is Map) {
        final candidates = res['results'] ?? res['data'];
        _staffList = candidates is List ? candidates : [];
      } else {
        _staffList = [];
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Directory'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _fetchStaff),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _staffList.isEmpty
              ? const Center(child: Text('No staff members found'))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: _staffList.length,
                  separatorBuilder: (context, index) => const Divider(),
                  itemBuilder: (context, index) {
                    final staff = _staffList[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: _getRoleColor(staff['role']),
                        child: Text(staff['role'][0].toUpperCase(), style: const TextStyle(color: Colors.white)),
                      ),
                      title: Text(staff['name'] ?? 'Unnamed'),
                      subtitle: Text('${staff['identifier']} • ${staff['role'].toString().toUpperCase()}'),
                      trailing: Switch(
                        value: staff['is_active'],
                        onChanged: (val) => _toggleStatus(staff['id'], val),
                      ),
                      onTap: () => _editStaff(staff),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addNewStaff,
        label: const Text('Add Staff'),
        icon: const Icon(Icons.person_add_alt_1),
      ),
    );
  }

  Color _getRoleColor(String role) {
    switch (role.toLowerCase()) {
      case 'admin': return Colors.red;
      case 'mechanic': return Colors.blue;
      case 'staff': return Colors.orange;
      default: return Colors.grey;
    }
  }

  void _toggleStatus(int id, bool val) {
    // API call would go here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Staff member ${val ? 'activated' : 'deactivated'}')),
    );
  }

  void _editStaff(Map<String, dynamic> staff) {
    // Show edit dialog/page
  }

  void _addNewStaff() {
    // Show add dialog/page
  }
}
