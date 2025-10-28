import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/device_provider.dart';
import '../widgets/device_tile.dart';
import 'device_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool _darkMode = false;
  bool _notifications = true;
  bool _autoUpdate = true;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DeviceProvider>(context);

    // ✅ HOME TAB
    final homePage = Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            elevation: 0,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: const ListTile(
              leading: Icon(Icons.home, size: 40),
              title: Text('Welcome back!',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Text('Control your smart devices easily'),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Rooms',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: provider.devices.length,
              itemBuilder: (context, i) {
                final d = provider.devices[i];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => DeviceDetailScreen(deviceId: d.id)),
                  ),
                  child: DeviceTile(device: d),
                );
              },
            ),
          ),
        ],
      ),
    );

    // ✅ SCENES TAB
    final scenesPage = Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          const Text('Smart Scenes',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildSceneCard('🌅 Good Morning',
              'Turn on lights, open curtains, start coffee machine.'),
          _buildSceneCard('🎬 Movie Time',
              'Dim lights, close curtains, turn on TV and speakers.'),
          _buildSceneCard('🚪 Away Mode',
              'Turn off all devices and enable security system.'),
        ],
      ),
    );

    // ✅ SETTINGS TAB
    final settingsPage = ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text('App Settings',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        SwitchListTile(
          title: const Text('Dark Mode'),
          subtitle: const Text('Switch between light and dark themes'),
          value: _darkMode,
          onChanged: (val) => setState(() => _darkMode = val),
          secondary: const Icon(Icons.dark_mode),
        ),
        SwitchListTile(
          title: const Text('Notifications'),
          subtitle: const Text('Receive alerts for device updates'),
          value: _notifications,
          onChanged: (val) => setState(() => _notifications = val),
          secondary: const Icon(Icons.notifications_active),
        ),
        SwitchListTile(
          title: const Text('Auto Updates'),
          subtitle: const Text('Automatically refresh device data'),
          value: _autoUpdate,
          onChanged: (val) => setState(() => _autoUpdate = val),
          secondary: const Icon(Icons.system_update),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: const Text('About'),
          subtitle: const Text('Version 1.0.0'),
          onTap: () {},
        ),
      ],
    );

    final List<Widget> _pages = [
      homePage,
      scenesPage,
      settingsPage,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Home'),
        centerTitle: true,
      ),
      drawer: _buildDrawer(context), // ✅ Drawer added here
      body: _pages[_selectedIndex],
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: provider.loadMockData,
              child: const Icon(Icons.refresh),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.flash_on),
            label: 'Scenes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  // ✅ Helper for Drawer
  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text('John Doe'),
            accountEmail: Text('john@example.com'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 40, color: Colors.blue),
            ),
            decoration: BoxDecoration(color: Colors.blue),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () => _onItemTapped(0),
          ),
          ListTile(
            leading: const Icon(Icons.flash_on),
            title: const Text('Scenes'),
            onTap: () => _onItemTapped(1),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () => _onItemTapped(2),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  // ✅ Helper for Scene Cards
  Widget _buildSceneCard(String title, String description) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(description),
        trailing: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Text('Activate'),
        ),
      ),
    );
  }
}
