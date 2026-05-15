import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {

  // ✅ CHECK IF GPS SERVICE IS ENABLED
  static Future<bool> isServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  // ✅ GET CURRENT POSITION FROM DEVICE
  static Future<Position?> getCurrentLocation() async {

    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return null;
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.best,
    );
  }

  // ✅ GET EXACT ADDRESS (AREA + CITY + DISTRICT)
  static Future<String> getAddressFromLatLng(
      double lat, double lng) async {

    List<Placemark> placemarks =
        await placemarkFromCoordinates(lat, lng);

    Placemark place = placemarks.first;

    String name = place.name ?? "";
    String subLocality = place.subLocality ?? "";
    String locality = place.locality ?? "";
    String subAdmin = place.subAdministrativeArea ?? "";

    // Remove empty values automatically
    List<String> addressParts = [
      name,
      subLocality,
      locality,
      subAdmin
    ].where((element) => element.isNotEmpty).toList();

    return addressParts.join(", ");
  }
}