import 'package:app/models/cinema_models.dart';
import 'package:app/theme/app_theme.dart';
import 'package:app/utils/format.dart';
import 'package:material_ui/material_ui.dart';

class TicketCard extends StatelessWidget {
  const TicketCard({
    super.key,
    required this.ticket,
    required this.backgroundColor,
    this.onTap,
  });

  final Ticket ticket;
  final Color backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 128,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: Stack(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(20),
                  ),
                  child: Container(
                    width: 86,
                    height: 128,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: ticket.colors,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Icon(
                      ticket.posterIcon,
                      size: 44,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ticket.movieTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.text,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          ticket.cinema,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_today_rounded,
                              size: 12,
                              color: AppColors.accent,
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                '${ticket.date} • ${ticket.time} WIB',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.text,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(
                              Icons.event_seat_rounded,
                              size: 12,
                              color: AppColors.purple,
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                'Kursi ${ticket.seats.join(', ')}',
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                            Text(
                              formatRupiah(ticket.total),
                              style: const TextStyle(
                                color: AppColors.accent,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              left: -8,
              top: 56,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
              ),
            ),
            Positioned(
              right: -8,
              top: 56,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
