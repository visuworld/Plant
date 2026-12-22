/// A wrapper of [List] that implements a fixed-sized queue where
/// elements are removed from the front when full.
class FixedSizedQueue<E> {
  FixedSizedQueue(this.size) : queue = <E>[];

  List<E> queue;
  final int size;

  void add(E element) {
    if (queue.length == size) {
      queue.removeAt(0);
    }
    queue.add(element);
  }

  void addAll(Iterable<E> iterable) {
    queue.addAll(iterable);
    if (queue.length > size) {
      queue.removeRange(0, queue.length - size);
    }
  }

  int get length => queue.length;
  E operator [](int i) => queue[i];
  List<E> toList() => queue;
}
