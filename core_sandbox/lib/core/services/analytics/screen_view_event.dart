
/// Provider-agnostic marker for a screen-view analytics event.
///
/// [AnalyticsService] depends on this abstraction rather than on any
/// vendor-specific shape. Each analytics provider defines its own concrete
/// implementation (e.g. `GA4ScreenViewEvent`) with whatever fields that
/// provider actually needs.
abstract class ScreenViewEvent {}
