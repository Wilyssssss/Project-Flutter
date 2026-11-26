import 'package:app/models/cinema_models.dart';
import 'package:material_ui/material_ui.dart';

final ValueNotifier<List<Ticket>> ticketStore = ValueNotifier<List<Ticket>>([]);

void addTicket(Ticket ticket) {
  ticketStore.value = <Ticket>[ticket, ...ticketStore.value];
}
