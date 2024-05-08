import 'dart:io';

Future<String> getLocalIpAddress() async {
  for (var interface in await NetworkInterface.list()) {
    for (var addr in interface.addresses) {
      // Check if it's an IPv4 address and not loopback
      if (addr.type == InternetAddressType.IPv4 && !addr.isLoopback) {
        return addr.address;
      }
    }
  }
  throw Exception('Local IP address not found!');
}
