import '../base_provider.dart';

class PageBProvider extends BaseProvider {
  int counter = 0;

  void incrementCounter() {
    counter++;
    notifyListeners();
  }

  void setCounter(int value) {
    counter = value;
    notifyListeners();
  }

  void setInitial(int value) {
    counter = value;
    notifyListeners();
    setState(ViewState.success);
  }
}
