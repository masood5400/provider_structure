import '../base_provider.dart';

class PageAProvider extends BaseProvider {
  int counter = 0;

  void incrementCounter() {
    counter++;
    notifyListeners();
    showEvent('Initial value set to $counter');
  }

  void setCounter(int value) {
    counter = value;
    notifyListeners();
  }

  void setInitial(int value) {
    setState(ViewState.success);
    counter = value;
    notifyListeners();
  }
}
