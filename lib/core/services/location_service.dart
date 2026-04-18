import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  LocationService._();
  static final instance = LocationService._();

  Future<Position?> getCurrentPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      return null;
    }
    return Geolocator.getCurrentPosition();
  }

  Future<String> getLocationLabel(Position? position) async {
    if (position == null) return 'Yogyakarta';
    try {
      final placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
      final place = placemarks.first;
      final locality = place.subLocality?.isNotEmpty == true ? place.subLocality : place.locality;
      return locality?.toString().isNotEmpty == true ? locality! : 'Yogyakarta';
    } catch (_) {
      return 'Yogyakarta';
    }
  }
}
