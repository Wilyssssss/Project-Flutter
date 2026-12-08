import 'package:app/data/catalog.dart';
import 'package:app/models/cinema_models.dart';
import 'package:material_ui/material_ui.dart';

final ValueNotifier<List<Ticket>> ticketStore = ValueNotifier<List<Ticket>>([]);

final ValueNotifier<List<PaymentMethod>> paymentMethodStore =
    ValueNotifier<List<PaymentMethod>>(List<PaymentMethod>.from(paymentMethods));

final ValueNotifier<int> defaultPaymentMethodIndex = ValueNotifier<int>(0);

void addTicket(Ticket ticket) {
  ticketStore.value = <Ticket>[ticket, ...ticketStore.value];
}

void setDefaultPaymentMethod(int index) {
  defaultPaymentMethodIndex.value = index;
}

void addPaymentMethod(PaymentMethod method) {
  paymentMethodStore.value = <PaymentMethod>[...paymentMethodStore.value, method];
}

void removePaymentMethod(int index) {
  final current = List<PaymentMethod>.from(paymentMethodStore.value);
  if (current.length <= 1) return;
  current.removeAt(index);
  paymentMethodStore.value = current;
  if (defaultPaymentMethodIndex.value >= current.length) {
    defaultPaymentMethodIndex.value = current.length - 1;
  }
}
