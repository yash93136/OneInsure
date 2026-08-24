import 'package:flutter/material.dart';
import 'package:oneinsure/models/claim_data.dart';
import 'package:oneinsure/theme/app_theme.dart';
import 'package:oneinsure/widgets/File_a_claim_widgets/option_tiles.dart';
import 'claim_mode_screen.dart';
import 'motor_what_happened_screen.dart';
import 'condolence_screen.dart';
import 'travel_what_happened_screen.dart';

class ClaimTypeScreen extends StatefulWidget {
  final ClaimData data;
  const ClaimTypeScreen({super.key, required this.data});
  @override
  State<ClaimTypeScreen> createState() => _ClaimTypeScreenState();
}

class _ClaimTypeScreenState extends State<ClaimTypeScreen> {
  late ClaimData data;

  @override
  void initState() {
    data = widget.data;
    super.initState();
  }

  void _select(BuildContext context, String type) {
    data.claimType = type;
    Widget next;
    switch (type) {
      case 'Health':
        next = ClaimModeScreen(data: data);
        break;
      case 'Motor':
        next = MotorWhatHappenedScreen(data: data);
        break;
      case 'Life & Term':
        next = CondolenceScreen(data: data);
        break;
      default:
        next = TravelWhatHappenedScreen(data: data);
    }
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => next));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar:  AppBar(title: Text('What kind of claim is this?')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          NavOptionTile(
            icon: '🏥',
            title: 'Health',
            subtitle: 'Hospitalisation, surgery, or medical treatment',
            onTap: () => _select(context, 'Health'),
          ),
          NavOptionTile(
            icon: '🚗',
            title: 'Motor',
            subtitle: 'Accident, theft, or third-party damage',
            onTap: () => _select(context, 'Motor'),
          ),
          NavOptionTile(
            icon: '🛡️',
            title: 'Life & Term',
            subtitle: 'Death claim or maturity benefit',
            onTap: () => _select(context, 'Life & Term'),
          ),
          NavOptionTile(
            icon: '✈️',
            title: 'Travel',
            subtitle: 'Trip cancellation, medical abroad, or baggage',
            onTap: () => _select(context, 'Travel'),
          ),
        ],
      ),
    );
  }
}
