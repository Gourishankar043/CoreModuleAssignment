
/// Provider-agnostic marker for a custom analytics event.
///
/// Analytics providers can define their own concrete event
/// implementations without exposing provider-specific details
/// to the rest of the application.
abstract class CustomEvent {}
