import 'dart:math' as math;
import 'package:latlong2/latlong.dart';
import '../data/models.dart';

/// Result of snapping a point to a polyline.
class PolylineSnapResult {
  final LatLng snappedPoint;
  final int segmentIndex;
  final double segmentFraction; // 0.0 to 1.0 along segmentIndex
  final double distanceFromPolylineMeters;
  final double distanceAlongPolylineMeters;

  const PolylineSnapResult({
    required this.snappedPoint,
    required this.segmentIndex,
    required this.segmentFraction,
    required this.distanceFromPolylineMeters,
    required this.distanceAlongPolylineMeters,
  });
}

/// Pure Dart geographic utilities for Campus Navigator.
class GeoUtils {
  GeoUtils._();

  static const double _earthRadiusMeters = 6371000.0;

  static double _toRadians(double deg) => deg * math.pi / 180.0;
  static double _toDegrees(double rad) => rad * 180.0 / math.pi;

  /// Haversine distance in meters between two LatLng points.
  static double haversineDistance(LatLng a, LatLng b) {
    final dLat = _toRadians(b.latitude - a.latitude);
    final dLon = _toRadians(b.longitude - a.longitude);
    final lat1 = _toRadians(a.latitude);
    final lat2 = _toRadians(b.latitude);

    final sinDLat = math.sin(dLat / 2);
    final sinDLon = math.sin(dLon / 2);
    final h = sinDLat * sinDLat +
        math.cos(lat1) * math.cos(lat2) * sinDLon * sinDLon;
    final c = 2 * math.atan2(math.sqrt(h), math.sqrt(math.max(0.0, 1.0 - h)));
    return _earthRadiusMeters * c;
  }

  /// Initial bearing in degrees [0, 360) from [from] to [to].
  static double bearing(LatLng from, LatLng to) {
    final lat1 = _toRadians(from.latitude);
    final lat2 = _toRadians(to.latitude);
    final dLon = _toRadians(to.longitude - from.longitude);

    final y = math.sin(dLon) * math.cos(lat2);
    final x = math.cos(lat1) * math.sin(lat2) -
        math.sin(lat1) * math.cos(lat2) * math.cos(dLon);
    final brng = _toDegrees(math.atan2(y, x));
    return (brng + 360.0) % 360.0;
  }

  /// Signed turn angle in degrees (-180, 180] from [prevBearing] to [nextBearing].
  /// Negative = left turn, Positive = right turn.
  static double turnAngle(double prevBearing, double nextBearing) {
    double diff = (nextBearing - prevBearing) % 360.0;
    if (diff > 180.0) diff -= 360.0;
    if (diff <= -180.0) diff += 360.0;
    return diff;
  }

  /// Human-readable cardinal/intercardinal compass direction for bearing.
  static String compassDirection(double brng) {
    final normalized = ((brng % 360.0) + 360.0) % 360.0;
    if (normalized >= 337.5 || normalized < 22.5) return 'north';
    if (normalized < 67.5) return 'north-east';
    if (normalized < 112.5) return 'east';
    if (normalized < 157.5) return 'south-east';
    if (normalized < 202.5) return 'south';
    if (normalized < 247.5) return 'south-west';
    if (normalized < 292.5) return 'west';
    return 'north-west';
  }

  /// Total length of a polyline in meters.
  static double polylineLength(List<LatLng> points) {
    if (points.length < 2) return 0.0;
    double total = 0.0;
    for (int i = 0; i < points.length - 1; i++) {
      total += haversineDistance(points[i], points[i + 1]);
    }
    return total;
  }

  /// Cumulative distances along a polyline (length == points.length, first element == 0.0).
  static List<double> cumulativeDistances(List<LatLng> points) {
    if (points.isEmpty) return const <double>[];
    final result = List<double>.filled(points.length, 0.0);
    double sum = 0.0;
    for (int i = 1; i < points.length; i++) {
      sum += haversineDistance(points[i - 1], points[i]);
      result[i] = sum;
    }
    return result;
  }

  /// Projects point [p] onto segment [a]-[b] in local equirectangular meters.
  /// Returns `(snappedPoint, t)` where `t` is clamped to [0, 1].
  static (LatLng, double) nearestPointOnSegment(
    LatLng p,
    LatLng a,
    LatLng b,
  ) {
    final cosLat = math.cos(_toRadians((a.latitude + b.latitude) / 2.0));
    final ax = a.longitude * cosLat;
    final ay = a.latitude;
    final bx = b.longitude * cosLat;
    final by = b.latitude;
    final px = p.longitude * cosLat;
    final py = p.latitude;

    final dx = bx - ax;
    final dy = by - ay;
    final lenSq = dx * dx + dy * dy;
    if (lenSq <= 1e-16) {
      return (a, 0.0);
    }

    double t = ((px - ax) * dx + (py - ay) * dy) / lenSq;
    t = t.clamp(0.0, 1.0);
    final snapLat = a.latitude + t * (b.latitude - a.latitude);
    final snapLng = a.longitude + t * (b.longitude - a.longitude);
    return (LatLng(snapLat, snapLng), t);
  }

  /// Finds the nearest point on [polyline] to [point].
  static PolylineSnapResult snapToPolyline(
    LatLng point,
    List<LatLng> polyline,
  ) {
    if (polyline.isEmpty) {
      return PolylineSnapResult(
        snappedPoint: point,
        segmentIndex: 0,
        segmentFraction: 0.0,
        distanceFromPolylineMeters: 0.0,
        distanceAlongPolylineMeters: 0.0,
      );
    }
    if (polyline.length == 1) {
      return PolylineSnapResult(
        snappedPoint: polyline.first,
        segmentIndex: 0,
        segmentFraction: 0.0,
        distanceFromPolylineMeters: haversineDistance(point, polyline.first),
        distanceAlongPolylineMeters: 0.0,
      );
    }

    final cumDist = cumulativeDistances(polyline);
    double bestDist = double.infinity;
    LatLng bestPoint = polyline.first;
    int bestSeg = 0;
    double bestT = 0.0;
    double bestAlong = 0.0;

    for (int i = 0; i < polyline.length - 1; i++) {
      final (candidate, t) =
          nearestPointOnSegment(point, polyline[i], polyline[i + 1]);
      final d = haversineDistance(point, candidate);
      if (d < bestDist) {
        bestDist = d;
        bestPoint = candidate;
        bestSeg = i;
        bestT = t;
        final segLen = cumDist[i + 1] - cumDist[i];
        bestAlong = cumDist[i] + t * segLen;
      }
    }

    return PolylineSnapResult(
      snappedPoint: bestPoint,
      segmentIndex: bestSeg,
      segmentFraction: bestT,
      distanceFromPolylineMeters: bestDist,
      distanceAlongPolylineMeters: bestAlong,
    );
  }

  /// Interpolates a position along [polyline] at [distanceMeters] from start.
  static LatLng pointAlongPolyline(
    List<LatLng> polyline,
    double distanceMeters,
  ) {
    if (polyline.isEmpty) return const LatLng(0, 0);
    if (polyline.length == 1 || distanceMeters <= 0) return polyline.first;

    double remaining = distanceMeters;
    for (int i = 0; i < polyline.length - 1; i++) {
      final a = polyline[i];
      final b = polyline[i + 1];
      final segLen = haversineDistance(a, b);
      if (remaining <= segLen && segLen > 0) {
        final t = (remaining / segLen).clamp(0.0, 1.0);
        return LatLng(
          a.latitude + t * (b.latitude - a.latitude),
          a.longitude + t * (b.longitude - a.longitude),
        );
      }
      remaining -= segLen;
    }
    return polyline.last;
  }

  /// Builds the full navigation path, dashed connector, and waypoint instructions
  /// from [start] to [destination] using optional admin [route].
  static ({
    List<LatLng> path,
    List<LatLng> connector,
    Map<int, String> instructionsByVertex,
  }) buildPathAndConnector({
    required LatLng start,
    required LatLng destination,
    RouteInfo? route,
  }) {
    final instructions = <int, String>{};

    if (route == null || route.waypoints.isEmpty) {
      final direct = <LatLng>[start, destination];
      return (
        path: direct,
        connector: direct,
        instructionsByVertex: instructions,
      );
    }

    final routePts = route.waypoints.map((w) => w.latLng).toList();
    final snap = snapToPolyline(start, routePts);
    final connectorDist = haversineDistance(start, snap.snappedPoint);
    final connector = connectorDist > 1.5
        ? <LatLng>[start, snap.snappedPoint]
        : <LatLng>[];

    final path = <LatLng>[];
    if (connectorDist > 1.5) {
      path.add(start);
    }
    path.add(snap.snappedPoint);

    // Add remaining route vertices after the snapped point.
    final startWaypointIdx =
        snap.segmentFraction >= 0.999 ? snap.segmentIndex + 1 : snap.segmentIndex + 1;
    for (int i = startWaypointIdx; i < route.waypoints.length; i++) {
      final wp = route.waypoints[i];
      if (haversineDistance(path.last, wp.latLng) > 0.5) {
        path.add(wp.latLng);
      }
      if (wp.instruction != null && wp.instruction!.trim().isNotEmpty) {
        instructions[path.length - 1] = wp.instruction!.trim();
      }
    }

    // If snapped right onto the first vertex and it has an instruction, preserve it.
    if (snap.segmentIndex == 0 &&
        snap.segmentFraction < 0.25 &&
        route.waypoints.first.instruction != null &&
        route.waypoints.first.instruction!.trim().isNotEmpty) {
      final idx = connectorDist > 1.5 ? 1 : 0;
      instructions[idx] = route.waypoints.first.instruction!.trim();
    }

    // Ensure destination is at the end of path.
    if (haversineDistance(path.last, destination) > 2.0) {
      path.add(destination);
    }

    if (path.length == 1) {
      path.add(destination);
    }

    return (
      path: path,
      connector: connector,
      instructionsByVertex: instructions,
    );
  }

  /// Classifies a turn angle in degrees (-180..180] into the required maneuver string:
  /// <20 straight, 20-60 slight_left/slight_right, 60-120 left/right, >120 sharp_left/sharp_right.
  static String classifyManeuver(double angleDeg) {
    final absAngle = angleDeg.abs();
    if (absAngle < 20.0) return 'straight';
    final isRight = angleDeg > 0;
    if (absAngle <= 60.0) {
      return isRight ? 'slight_right' : 'slight_left';
    }
    if (absAngle <= 120.0) {
      return isRight ? 'right' : 'left';
    }
    return isRight ? 'sharp_right' : 'sharp_left';
  }

  static String _maneuverPhrase(String maneuver) {
    switch (maneuver) {
      case 'slight_left':
        return 'Keep slight left';
      case 'left':
        return 'Turn left';
      case 'sharp_left':
        return 'Make a sharp left';
      case 'slight_right':
        return 'Keep slight right';
      case 'right':
        return 'Turn right';
      case 'sharp_right':
        return 'Make a sharp right';
      default:
        return 'Continue straight';
    }
  }

  /// Generates turn-by-turn [NavStep]s along [path] to [destinationName].
  /// Merges tiny segments (<8 m) unless an explicit admin waypoint instruction exists.
  static List<NavStep> generateSteps({
    required List<LatLng> path,
    required String destinationName,
    Map<int, String> instructionsByVertex = const <int, String>{},
  }) {
    if (path.isEmpty) return const <NavStep>[];
    if (path.length == 1) {
      return <NavStep>[
        NavStep(
          text: 'Arrive at $destinationName',
          distanceMeters: 0,
          maneuver: 'arrive',
          at: path.first,
        ),
      ];
    }

    // Filter out micro-segments (<8 m) except start, end, or vertices with explicit instructions.
    final filteredPts = <LatLng>[path.first];
    final filteredInstr = <int, String>{};
    if (instructionsByVertex.containsKey(0)) {
      filteredInstr[0] = instructionsByVertex[0]!;
    }

    for (int i = 1; i < path.length; i++) {
      final isLast = i == path.length - 1;
      final hasInstr = instructionsByVertex.containsKey(i);
      final dist = haversineDistance(filteredPts.last, path[i]);
      if (isLast || hasInstr || dist >= 8.0) {
        if (dist > 0.1 || isLast) {
          filteredPts.add(path[i]);
          if (hasInstr) {
            filteredInstr[filteredPts.length - 1] = instructionsByVertex[i]!;
          }
        }
      }
    }

    if (filteredPts.length < 2) {
      filteredPts.add(path.last);
    }

    final rawSteps = <NavStep>[];
    double? prevBearing;

    for (int i = 0; i < filteredPts.length - 1; i++) {
      final a = filteredPts[i];
      final b = filteredPts[i + 1];
      final segDist = haversineDistance(a, b);
      final brng = bearing(a, b);
      final customInstruction = filteredInstr[i];

      if (i == 0) {
        final dir = compassDirection(brng);
        final distRounded = segDist.round();
        final text = customInstruction ??
            'Head $dir for $distRounded m';
        rawSteps.add(
          NavStep(
            text: text,
            distanceMeters: segDist,
            maneuver: 'start',
            at: a,
          ),
        );
      } else {
        final angle = turnAngle(prevBearing ?? brng, brng);
        final maneuver = classifyManeuver(angle);

        // Merge consecutive 'straight' segments if there is no custom instruction override.
        if (maneuver == 'straight' &&
            customInstruction == null &&
            rawSteps.isNotEmpty) {
          final prev = rawSteps.removeLast();
          final combinedDist = prev.distanceMeters + segDist;
          final combinedRounded = combinedDist.round();
          String updatedText = prev.text;
          if (prev.maneuver == 'start' && !filteredInstr.containsKey(0)) {
            final startDir = compassDirection(
              bearing(prev.at, b),
            );
            updatedText = 'Head $startDir for $combinedRounded m';
          } else if (!prev.text.contains('floor') &&
              !prev.text.contains('stairs') &&
              !prev.text.contains('gate')) {
            final phrase = prev.maneuver == 'start'
                ? 'Head ${compassDirection(brng)}'
                : '${_maneuverPhrase(prev.maneuver)} and continue';
            updatedText = '$phrase $combinedRounded m';
          }
          rawSteps.add(
            NavStep(
              text: updatedText,
              distanceMeters: combinedDist,
              maneuver: prev.maneuver,
              at: prev.at,
            ),
          );
        } else {
          final distRounded = segDist.round();
          final text = customInstruction ??
              '${_maneuverPhrase(maneuver)} and continue $distRounded m';
          rawSteps.add(
            NavStep(
              text: text,
              distanceMeters: segDist,
              maneuver: maneuver,
              at: a,
            ),
          );
        }
      }
      prevBearing = brng;
    }

    final finalInstr = filteredInstr[filteredPts.length - 1];
    rawSteps.add(
      NavStep(
        text: finalInstr != null
            ? '$finalInstr — Arrive at $destinationName'
            : 'Arrive at $destinationName',
        distanceMeters: 0.0,
        maneuver: 'arrive',
        at: filteredPts.last,
      ),
    );

    return rawSteps;
  }
}
