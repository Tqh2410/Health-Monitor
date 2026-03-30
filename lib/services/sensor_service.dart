import 'package:pedometer/pedometer.dart';
import 'package:sensors_plus/sensors_plus.dart';

class SensorService {
  Stream<StepCount> stepCountStream() => Pedometer.stepCountStream;
  Stream<UserAccelerometerEvent> accelStream() => userAccelerometerEvents;
}
