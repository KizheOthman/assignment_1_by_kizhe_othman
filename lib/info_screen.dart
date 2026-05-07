import 'package:flutter/material.dart';
import 'main.dart';
import 'user_list_screen.dart';
 
class InfoScreen extends StatefulWidget {
  final List<User> users;
  const InfoScreen({super.key, required this.users});
 
  @override
  State<InfoScreen> createState() => _InfoScreenState();
}
 
class _InfoScreenState extends State<InfoScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  String _previewName = '';
  String _previewAge = '';
 
  void _updatePreview() {
    setState(() {
      _previewName = _nameController.text;
      _previewAge = _ageController.text;
    });
  }
 
  void _saveUser() {
    final name = _nameController.text.trim();
    final age = int.tryParse(_ageController.text.trim());
 
    if (name.isEmpty || age == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid name and age.'),
          backgroundColor: Colors.deepOrange,
        ),
      );
      return;
    }
 
    widget.users.add(User(name: name, age: age));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name saved!'),
        backgroundColor: Colors.orange,
      ),
    );
    _nameController.clear();
    _ageController.clear();
    setState(() {
      _previewName = '';
      _previewAge = '';
    });
  }
 
  void _goToUserList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UserListScreen(users: widget.users),
      ),
    );
  }
 
  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F2),
      appBar: AppBar(
        title: const Text(
          'Info',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
 
            // Name Field
            TextField(
              controller: _nameController,
              onChanged: (_) => _updatePreview(),
              cursorColor: Colors.orange,
              decoration: InputDecoration(
                labelText: 'Name',
                labelStyle: const TextStyle(color: Colors.orange),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.orange, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.orange.shade200),
                ),
                prefixIcon: const Icon(Icons.person, color: Colors.orange),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
 
            // Age Field
            TextField(
              controller: _ageController,
              onChanged: (_) => _updatePreview(),
              keyboardType: TextInputType.number,
              cursorColor: Colors.orange,
              decoration: InputDecoration(
                labelText: 'Age',
                labelStyle: const TextStyle(color: Colors.orange),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.orange, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.orange.shade200),
                ),
                prefixIcon: const Icon(Icons.cake, color: Colors.orange),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
 
            // Preview Box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange.shade50, Colors.orange.shade100],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.person_outline, color: Colors.orange, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Name: ${_previewName.isNotEmpty ? _previewName : '—'}',
                        style: const TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.cake_outlined, color: Colors.orange, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Age: ${_previewAge.isNotEmpty ? _previewAge : '—'}',
                        style: const TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                    ],
                  ),
                ],
              ),
            ),
 
            const Spacer(),
 
            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveUser,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Save',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _goToUserList,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.orange,
                      side: const BorderSide(color: Colors.orange, width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Next',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}