
import 'package:flutter/material.dart';

class ResponsiveProfile extends StatelessWidget {
  const ResponsiveProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Profile'),
        centerTitle: true,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 600 ||
                  orientation == Orientation.landscape;

              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: isWide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: _ProfileHeader(
                                  screenWidth: screenWidth,
                                ),
                              ),
                              const SizedBox(width: 20),
                              const Expanded(
                                child: _ProfileInfo(),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              _ProfileHeader(
                                screenWidth: screenWidth,
                              ),
                              const SizedBox(height: 20),
                              const _ProfileInfo(),
                            ],
                          ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final double screenWidth;

  const _ProfileHeader({required this.screenWidth});

  @override
  Widget build(BuildContext context) {
    final avatarSize = screenWidth < 400 ? 90.0 : 120.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: avatarSize / 2,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Icon(
                Icons.person,
                size: avatarSize * 0.6,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Feliza Mutiara',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Mahasiswa Ilmu Komputer',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileInfo extends StatelessWidget {
  const _ProfileInfo();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informasi Profil',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Divider(height: 24),
            const ListTile(
              leading: Icon(Icons.school),
              title: Text('Universitas'),
              subtitle: Text('Universitas Lampung'),
            ),
            const ListTile(
              leading: Icon(Icons.computer),
              title: Text('Program Studi'),
              subtitle: Text('Ilmu Komputer'),
            ),
            const ListTile(
              leading: Icon(Icons.calendar_today),
              title: Text('Angkatan'),
              subtitle: Text('2023'),
            ),
          ],
        ),
      ),
    );
  }
}
