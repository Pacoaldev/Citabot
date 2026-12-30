import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'config.dart';

/// Shows the non-affiliation disclaimer and the official government sources
/// the appointment information is based on (Google Play Deceptive Claims).
class FuentesOficialesScreen extends StatelessWidget {
  const FuentesOficialesScreen({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fuentes oficiales')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: const Color(0xFFFFF4E5),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Aviso de no afiliación',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(Config.legalDisclaimer),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Fuentes oficiales de información',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            const Text(
              'Toda la información gubernamental sobre la ITV procede de los '
              'organismos públicos. Puedes consultarla y realizar la reserva '
              'oficial en estos enlaces:',
            ),
            const SizedBox(height: 8),
            ...Config.officialSources.map(
              (source) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.account_balance,
                  color: Colors.deepPurple,
                ),
                title: Text(source['name']!),
                subtitle: Text(source['url']!),
                trailing: const Icon(Icons.open_in_new),
                onTap: () => _open(source['url']!),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
