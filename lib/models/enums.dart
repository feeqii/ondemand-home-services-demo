enum UserRole { customer, provider, admin }

enum BookingStatus { pending, accepted, inProgress, completed, cancelled, rejected }

enum NotificationType { bookingUpdate, approval, system, promo }

String bookingStatusLabel(BookingStatus status) {
  switch (status) {
    case BookingStatus.pending:
      return 'Pending';
    case BookingStatus.accepted:
      return 'Accepted';
    case BookingStatus.inProgress:
      return 'In Progress';
    case BookingStatus.completed:
      return 'Completed';
    case BookingStatus.cancelled:
      return 'Cancelled';
    case BookingStatus.rejected:
      return 'Rejected';
  }
}
