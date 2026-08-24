import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/option_tiles.dart';
import 'travel_details_screen.dart';

class TravelWhatHappenedScreen extends StatelessWidget {
  final ClaimData data;
  const TravelWhatHappenedScreen({super.key, required this.data});

  void _select(BuildContext context, String type) {
    data.travelClaimType = type;
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => TravelDetailsScreen(data: data)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('What happened on your trip?')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          NavOptionTile(
            icon: '🚫',
            title: 'Trip Cancellation / Delay',
            subtitle: '',
            onTap: () => _select(context, 'Trip Cancellation / Delay'),
          ),
          NavOptionTile(
            icon: '🏥',
            title: 'Medical Emergency Abroad',
            subtitle: '',
            onTap: () => _select(context, 'Medical Emergency Abroad'),
          ),
          NavOptionTile(
            icon: '🧳',
            title: 'Baggage Loss / Delay',
            subtitle: '',
            onTap: () => _select(context, 'Baggage Loss / Delay'),
          ),
        ],
      ),
    );
  }
}
