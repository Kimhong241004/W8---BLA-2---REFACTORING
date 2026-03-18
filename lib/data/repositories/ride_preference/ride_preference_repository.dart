import '../../../model/ride_pref/ride_pref.dart';

abstract class RidePreferenceRepository {
  RidePreference? getSelectedPreference();
  List<RidePreference> getPreferenceHistory();
  void selectPreference(RidePreference preference);
}
