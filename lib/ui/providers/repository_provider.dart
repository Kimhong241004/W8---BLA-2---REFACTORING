import 'package:flutter/material.dart';
import '../../data/repositories/location/location_repository.dart';
import '../../data/repositories/ride/ride_repository.dart';
import '../../data/repositories/ride_preference/ride_preference_repository.dart';

/// Global provider to access repositories from anywhere in the widget tree
class RepositoryProvider extends InheritedWidget {
  final LocationRepository locationRepository;
  final RideRepository rideRepository;
  final RidePreferenceRepository ridePreferenceRepository;

  const RepositoryProvider({
    super.key,
    required this.locationRepository,
    required this.rideRepository,
    required this.ridePreferenceRepository,
    required super.child,
  });

  /// Access repositories from any widget using:
  /// final repositories = RepositoryProvider.of(context);
  static RepositoryProvider of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<RepositoryProvider>();
    assert(result != null, 'No RepositoryProvider found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(RepositoryProvider oldWidget) =>
      locationRepository != oldWidget.locationRepository ||
      rideRepository != oldWidget.rideRepository ||
      ridePreferenceRepository != oldWidget.ridePreferenceRepository;
}
