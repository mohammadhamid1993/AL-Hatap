import 'install_service.dart';

/// The store apps are installed already.
class DeviceInstallService implements InstallService {
  @override
  InstallWay get way => InstallWay.none;

  @override
  Future<bool> install() async => false;
}
