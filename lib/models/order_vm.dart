import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rxdart/rxdart.dart';
import 'package:track_order_app/models/driver_model.dart';
import 'package:track_order_app/models/order_model.dart';

abstract class OrderState {}

//class OrderStateInitial extends OrderState {}
class OrderStateLoading extends OrderState {}

class OrderStateNotFound extends OrderState {}

class OrderStateError extends OrderState {
  final String message;
  OrderStateError(this.message);
}

class OrderStateData extends OrderState {
  final OrderModel order;
  final DriverModel? driver;
  OrderStateData(this.order, this.driver);
}

class OrderViewModel {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

 
  final _searchTermController = BehaviorSubject<String>();
  Sink<String> get searchTermSink => _searchTermController.sink;

  final _orderStateController = BehaviorSubject<OrderState>();
  Stream<OrderState> get orderStateStream => _orderStateController.stream;

  StreamSubscription? _orderSubscription;

  OrderViewModel() {
    _setupOrderStream();
  }

  void _setupOrderStream() {
    _orderSubscription = _searchTermController.stream
       
        .debounceTime(const Duration(milliseconds: 1000))
        .map((term) => term.trim())
        .where((term) => term.isNotEmpty)
        .distinct() 
        .doOnData((_) => _orderStateController.add(OrderStateLoading()))
       
        .switchMap((orderId) => _streamOrderWithDriver(orderId))
        .listen(
          (state) => _orderStateController.add(state),
          onError: (error) =>
              _orderStateController.add(OrderStateError("حدث خطأ: $error")),
        );
  }

  
  Stream<OrderState> _streamOrderWithDriver(String orderId) {
    return _firestore.collection('orders').doc(orderId).snapshots().switchMap((
      orderDoc,
    ) {
      if (!orderDoc.exists) {
        return Stream.value(OrderStateNotFound());
      }

      final order = OrderModel.fromFirestore(orderDoc);

   
      if (order.driverId == null) {
        return Stream.value(OrderStateData(order, null));
      }

     
      return Rx.combineLatest2(
        Stream.value(order),
        _firestore.collection('drivers').doc(order.driverId).snapshots(),
        (OrderModel o, DocumentSnapshot dDoc) {
          return OrderStateData(
            o,
            dDoc.exists ? DriverModel.fromFirestore(dDoc) : null,
          );
        },
      );
    });
  }

  void retrySearch() {
    if (_searchTermController.hasValue) {
      searchTermSink.add(_searchTermController.value);
    }
  }

  void dispose() {
    _searchTermController.close();
    _orderStateController.close();
    _orderSubscription?.cancel();
  }
}
