import 'package:supabase_flutter/supabase_flutter.dart';

class RealtimeSync {
  final SupabaseClient supabase = Supabase.instance.client;
  RealtimeChannel? channel;
  String roomCode = "";

  void joinRoom(String code) {
    roomCode = code;
    channel = supabase.channel(
      "room_$code",
      opts: const RealtimeChannelConfig(self: true),
    );

    channel?.onBroadcast(
      event: 'search_update',
      callback: (payload, [ref]) {
        final data = payload['payload'];
        if (_onSearchChange != null) {
          _onSearchChange!(data['search']);
        }
      },
    ).subscribe();
  }

  Function(String)? _onSearchChange;

  void setSearchListener(Function(String) callback) {
    _onSearchChange = callback;
  }

  void sendSearch(String text) {
    channel?.sendBroadcastMessage(
      event: "search_update",
      payload: {
        'search': text,
      },
    );
  }
}

final realtimeSync = RealtimeSync();
