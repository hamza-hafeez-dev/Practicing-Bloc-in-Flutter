abstract class HomeEvent {
  int inputValue;
  HomeEvent(this.inputValue);
}

class Increment extends HomeEvent {
  Increment(super.inputValue);
}

class Decrement extends HomeEvent {
  Decrement(super.inputValue);
}

class Reset extends HomeEvent {
  Reset(super.inputValue);
}
