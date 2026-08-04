# Adapted from:
# - SpeakQuery/flutter-ai-ui-skill (https://github.com/SpeakQuery/flutter-ai-ui-skill) — MIT License
# - Emil Kowalski's design engineering philosophy (https://github.com/emilkowalski/skill)
# - Flutter official skills (https://github.com/flutter/skills)

---
name: flutter-ui-ux
description: Comprehensive Flutter UI/UX design intelligence — design system, animation engineering, component blueprints, accessibility, layout patterns, theming, and pre-delivery checklist. Use when building, designing, or reviewing any Flutter UI/UX work.
tags: [flutter, dart, ui, ux, animation, design, material, cupertino, mobile, cross-platform]
---

# Flutter UI/UX

Design intelligence for building beautiful, accessible, performant Flutter applications. Combines design system guidance, animation engineering principles, and production-ready patterns.

## When to Apply

- Building, designing, or improving any Flutter screen or component
- Reviewing Flutter UI code quality
- Setting up design system / theming for a Flutter project
- Adding animations, transitions, or micro-interactions
- Debugging layout issues (overflow, unbounded constraints)
- Accessibility audit for Flutter apps

---

## Design System Foundation

### Before writing code, understand:
- **App domain**: healthcare, fintech, e-commerce, social, productivity
- **Target audience**: age group, technical literacy, accessibility needs
- **Brand personality**: playful, professional, minimal, bold, luxurious
- **Platform**: Android-first, iOS-first, cross-platform + web/desktop
- **Existing assets**: brand guidelines, color palettes, font files

### Material 3 First
Always use `useMaterial3: true`. Leverage `ColorScheme`, `NavigationBar`, `Card`, `FilledButton`, `ElevatedButton`, `InputDecoration` with M3 defaults. Avoid overriding M3 tokens unnecessarily.

### Color Token System — NEVER hardcode
```dart
// ✅ Correct
color: Theme.of(context).colorScheme.primary

// ❌ Wrong
color: const Color(0xFF2563EB)
```

### Typography Hierarchy
```dart
displayLarge/Medium/Small  → Hero sections, splash screens
headlineLarge/Medium/Small → Page and section titles
titleLarge/Medium/Small    → Card titles, list items, dialogs
bodyLarge/Medium/Small     → Body copy, descriptions
labelLarge/Medium/Small    → Buttons, tabs, chips
```

### Spacing System — 8-point grid
```dart
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}
```

### Elevation & Depth
Material 3 uses tonal elevation (color-based), not shadow-based. Use `elevation` with `surfaceTintColor` for cards. `BoxShadow` sparingly and consistently — define shadow tokens in theme.

### Theme Generation
```dart
final theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF2563EB),
    brightness: Brightness.light,
  ),
  textTheme: GoogleFonts.poppinsTextTheme(),
  // Dark theme
);
final darkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF2563EB),
    brightness: Brightness.dark,
  ),
);
```

---

## UI Style Catalog

| Style | Description | Key Widgets & Techniques |
|-------|-------------|--------------------------|
| **Material 3 Clean** | Tonal color, gentle curves | `FilledButton`, `Card`, `NavigationBar`, `ColorScheme.fromSeed` |
| **Cupertino Native** | iOS-native look and feel | `CupertinoApp`, `CupertinoNavigationBar`, `CupertinoButton` |
| **Glassmorphism** | Frosted glass, blur | `BackdropFilter`, `ImageFilter.blur`, gradient overlays |
| **Neumorphism** | Soft embossed shadows | Layered `BoxShadow` with light/dark offset |
| **Dark Neon** | Dark bg + glowing neon accents | Custom `ColorScheme`, `BoxShadow` with colored spread |
| **Minimal Flat** | Ultra-clean, whitespace | `Container`, `Divider`, precise typography |
| **Claymorphism** | Soft pillowy 3D components | Large border radius, colored shadow, pastel palette |
| **Brutalist** | Raw, high-contrast | Borders, monochrome, bold text, tight spacing |
| **Gradient Premium** | Layered gradients, richness | `LinearGradient`, `RadialGradient`, `ShaderMask` |
| **Enterprise Dark** | Professional dashboard | Dark surface colors, data-dense, subtle dividers |

---

## Animation Engineering — Flutter Edition

> Adapted from Emil Kowalski's design engineering principles (creator of Sonner, Vaul) — mapped to Flutter API.

### Animation Decision Framework

Before adding any animation, answer:

**1. Should this animate at all?**

| Frequency | Decision |
|-----------|----------|
| 100+ times/day (keyboard, command palette) | No animation |
| Tens of times/day (hover, list navigation) | Remove or reduce |
| Occasional (modals, drawers, toasts) | Standard animation |
| Rare/first-time (onboarding, celebrations) | Can add delight |

**2. What's the purpose?**
Valid purposes only: spatial consistency, state indication, feedback, preventing jarring changes. "Looks cool" is not valid for frequently-seen animations.

**3. Duration Table — Flutter**

| Element | Duration | Flutter API |
|---------|----------|-------------|
| Button press / tap feedback | 100-160ms | `AnimatedScale`, `GestureDetector` |
| Tooltip, small overlay | 125-200ms | `AnimatedOpacity` + `AnimatedScale` |
| Dropdown, select | 150-250ms | `AnimatedContainer`, `AnimatedSize` |
| Modal / dialog | 200-400ms | `showModalBottomSheet` custom transition |
| Page transition | 300-400ms | `PageRouteBuilder`, `Hero` |
| Marketing / explanatory | Can be longer | `AnimationController` + `Tween` |

**Rule: UI animations stay under 300ms.** Faster = feels more responsive.

### Easing — Flutter Curves

```
Element entering? → Curves.easeOut (starts fast, responsive)
Element exiting?  → Curves.easeIn (starts slow, graceful exit)
On-screen movement → Curves.easeInOut (natural accel/decel)
Playful UI       → Curves.elasticOut or Curves.bounceOut (subtle)
Default          → Curves.easeOutCubic (stronger than standard easeOut)
```

**Custom curves for Flutter:**
```dart
// Strong ease-out (Emil's recommended)
static final easeOut = Cubic(0.23, 1, 0.32, 1);

// Strong ease-in-out for on-screen movement
static final easeInOut = Cubic(0.77, 0, 0.175, 1);

// iOS-like drawer curve
static final easeDrawer = Cubic(0.32, 0.72, 0, 1);
```

**Never use `Curves.easeIn` for entering elements.** It starts slow → feels sluggish.

### Implicit vs Explicit Animations

```dart
// IMPLICIT — for simple property changes (state-driven)
AnimatedContainer(
  duration: Duration(milliseconds: 200),
  curve: Curves.easeOutCubic,
  decoration: BoxDecoration(color: isActive ? Colors.blue : Colors.grey),
  child: /* ... */,
)

// EXPLICIT — for complex choreography
class _MyWidgetState extends State<MyWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _scale = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }
}
```

### Spring Animations

Flutter's `SpringSimulation` — physics-based, no fixed duration.

```dart
// Simple spring for interactive elements
final animation = AnimationController(
  vsync: this,
  duration: Duration(milliseconds: 500),
)..animateWith(
  SpringSimulation(
    SpringDescription(mass: 1, stiffness: 100, damping: 10),
    0, // start
    1, // end
    0, // initial velocity
  ),
);

// Or use Flutter's built-in spring curves
AnimatedContainer(
  curve: Curves.elasticOut, // for playful
  // or use SpringDescription for precise control
)
```

**When to use springs:**
- Drag interactions with momentum (`Draggable`, `GestureDetector`)
- Elements that should feel "alive" (Apple Dynamic Island style)
- Interruptible gestures (user might change direction mid-animation)

**Keep bounce subtle** — `Curves.elasticOut` with low springiness, or custom spring with damping > 10.

### Hero Transitions — Shared Elements

```dart
// Page A
Hero(
  tag: 'profile-image',
  child: CircleAvatar(/* ... */),
)

// Page B
Hero(
  tag: 'profile-image',
  child: CircleAvatar(/* larger version */),
)
```

Use `Hero` for navigation transitions. Keep flight duration 300ms with `Curves.easeInOut`.

### Stagger Animations

```dart
// Stagger list entry with delay per item
ListView.builder(
  itemBuilder: (context, index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 8 * (1 - value)),
            child: child,
          ),
        );
      },
      // Stagger delay: 50ms per item (30-80ms sweet spot)
      child: child,
    );
  },
)
```

### Button Press Feedback

```dart
// Scale on tap — 160ms ease-out
GestureDetector(
  onTapDown: (_) => setState(() => _scale = 0.97),
  onTapUp: (_) => setState(() => _scale = 1.0),
  onTapCancel: () => setState(() => _scale = 1.0),
  child: AnimatedScale(
    scale: _scale,
    duration: Duration(milliseconds: 160),
    curve: Curves.easeOut,
    child: ElevatedButton(child: Text('Press me')),
  ),
)
```

**Never animate from `Scale(0)`.** Start from `Scale(0.95)` + `Opacity(0)`:
```dart
AnimatedScale(
  scale: isVisible ? 1.0 : 0.95,  // NOT 0.0
  child: AnimatedOpacity(
    opacity: isVisible ? 1.0 : 0.0,
    duration: Duration(milliseconds: 200),
    curve: Curves.easeOutCubic,
  ),
)
```

### Page Transitions

```dart
// Custom page route with slide + fade
class SlidePageRoute extends PageRouteBuilder {
  SlidePageRoute(Widget page)
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: Duration(milliseconds: 300),
          reverseTransitionDuration: Duration(milliseconds: 200), // Exit faster
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: Offset(1.0, 0), end: Offset.zero,
              ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
              child: child,
            );
          },
        );
}
```

**Enter > Exit timing.** Entrances 30-50% longer than exits. Users care about what appears.

---

## Layout Patterns

### Adaptive Layout (Not Just Responsive)

Flutter runs on mobile, tablet, web, and desktop. Use `LayoutBuilder` with breakpoints:

```dart
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth >= 1200) return DesktopLayout();
    if (constraints.maxWidth >= 600) return TabletLayout();
    return MobileLayout();
  },
)
```

**Breakpoints:** Mobile < 600px | Tablet 600-1200px | Desktop > 1200px

### Layout Error Diagnostics

| Error Signature | Cause | Fix |
|----------------|-------|-----|
| "Vertical viewport was given unbounded height" | `ListView`/`GridView` inside `Column` | Wrap in `Expanded` or `SizedBox(height: ...)` |
| "RenderFlex overflowed" | Child wider than parent `Row`/`Column` | Use `Expanded`/`Flexible`, or `SingleChildScrollView` |
| "InputDecorator cannot have unbounded width" | `TextField` inside unbounded `Row` | Wrap `TextField` in `Expanded` |
| "Incorrect use of ParentData widget" | `Expanded` outside `Flex`, `Positioned` outside `Stack` | Fix widget tree hierarchy |

**Rule:** Constraints go down. Sizes go up. Parent sets position.

---

## Component Blueprints

### Bottom Navigation (M3)
```dart
NavigationBar(
  destinations: const [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
  ],
  selectedIndex: _selectedIndex,
  onDestinationSelected: (i) => setState(() => _selectedIndex = i),
)
```

### Loading States — Shimmer, Never Empty
```dart
Shimmer.fromColors(
  baseColor: Colors.grey.shade300,
  highlightColor: Colors.grey.shade100,
  child: Container(height: 80, color: Colors.white),
)
```

### Error States
```dart
ErrorStateWidget(
  icon: Icons.cloud_off,
  title: 'Something went wrong',
  subtitle: error.toString(),
  onRetry: () => ref.refresh(myProvider),
)
```

### Pull-to-Refresh (Adaptive)
```dart
RefreshIndicator.adaptive(
  onRefresh: () async => ref.refresh(myProvider),
  child: ListView.builder(...),
)
```

### Safe Area
```dart
SafeArea(
  child: Scaffold(body: /* ... */),
)
```

---

## Accessibility Checklist

- [ ] All images have `semantic` labels or `excludeFromSemantics: true` for decorative
- [ ] Interactive elements have `Tooltip` or `Semantics(label: ...)`
- [ ] Color contrast WCAG AA (4.5:1 text, 3:1 UI components)
- [ ] `MediaQuery.textScalerOf` for dynamic text scaling
- [ ] `FocusTraversalGroup` + `onKey` for desktop/web keyboard nav
- [ ] `Semantics` for screen reader support
- [ ] `SelectableText` for copyable content

---

## Performance Rules

- [ ] `const` constructors everywhere possible
- [ ] `ListView.builder` / `GridView.builder` for lists > 10 items
- [ ] `RepaintBoundary` around animated or heavy widgets
- [ ] `cached_network_image` for all network images
- [ ] `build()` methods < 50 lines; extract logic to helpers
- [ ] No `setState` inside `build()`
- [ ] Check `mounted` before `BuildContext` after async gaps
- [ ] Dispose `AnimationController` in `dispose()`

---

## Navigation & State

- [ ] Declarative routing via `GoRouter` (preferred)
- [ ] `PopScope` for Android predictive back gesture
- [ ] State management consistent (Riverpod / Bloc / Provider)
- [ ] Providers/Notifiers disposed correctly

---

## Pre-Delivery Checklist

| Area | Check |
|------|-------|
| **Accessibility** | Semantics, contrast, text scaling, keyboard nav |
| **Responsiveness** | LayoutBuilder breakpoints, SafeArea, scrollable content |
| **Theming** | ColorScheme (no hardcoded hex), darkTheme, dynamic color |
| **Performance** | const, builder lists, RepaintBoundary, cached images |
| **Navigation** | GoRouter, PopScope, state management |
| **Code Quality** | Widgets < 80 lines, no setState in build, mounted checks |
| **Animation** | Durations < 300ms UI, ease-out entrance, exit < enter |

---

## Quick Reference: Top 25 Flutter UI Rules

| # | Rule | Severity |
|---|------|----------|
| 1 | Use `const` constructors for immutable widgets | 🔴 Critical |
| 2 | Never hardcode colors — `Theme.of(context).colorScheme` | 🔴 Critical |
| 3 | Keep `build()` methods under 50 lines | 🔴 Critical |
| 4 | Use `ListView.builder` for any list > 10 items | 🔴 Critical |
| 5 | Never animate from `Scale(0)` — use `Scale(0.95)` + opacity | 🔴 Critical |
| 6 | Never use `Curves.easeIn` for entering elements | 🔴 Critical |
| 7 | Provide `darkTheme` in `MaterialApp` | 🟠 High |
| 8 | `Semantics` labels on all interactive/image widgets | 🟠 High |
| 9 | `RepaintBoundary` around animated widgets | 🟠 High |
| 10 | Check `mounted` before `BuildContext` after async | 🟠 High |
| 11 | `cached_network_image` for all network images | 🟠 High |
| 12 | Button press feedback: `Scale(0.97)`, 160ms ease-out | 🟠 High |
| 13 | UI animations under 300ms | 🟠 High |
| 14 | Use `GoRouter` for declarative routing | 🟡 Medium |
| 15 | `AnimatedContainer` over explicit for simple transitions | 🟡 Medium |
| 16 | `LayoutBuilder` for responsive breakpoints | 🟡 Medium |
| 17 | Extract widgets into separate files when > 80 lines | 🟡 Medium |
| 18 | `SafeArea` for content near edges | 🟡 Medium |
| 19 | `Flexible`/`Expanded` over fixed sizes in rows/columns | 🟡 Medium |
| 20 | Exit animations faster than entrance (asymmetric timing) | 🟡 Medium |
| 21 | `Hero` for page transition shared elements | 🟢 Low |
| 22 | `TextScaler` for accessibility | 🟢 Low |
| 23 | `PopScope` for Android back gesture | 🟢 Low |
| 24 | Spring animations for drag/interruptible interactions | 🟢 Low |
| 25 | `AdaptiveLayout` from `flutter_adaptive_scaffold` for multi-platform | 🟢 Low |

---

## References

- [Flutter official skills](https://github.com/flutter/skills) — responsive layout, layout debugging
- [SpeakQuery/flutter-ai-ui-skill](https://github.com/SpeakQuery/flutter-ai-ui-skill) — design system foundation, UI style catalog
- [Emil Kowalski's design engineering](https://github.com/emilkowalski/skill) — animation principles, easing, springs, performance
- [LottieFiles motion-design-skill](https://github.com/lottiefiles/motion-design-skill) — motion personality, choreography, Disney principles
- [Flutter animation docs](https://docs.flutter.dev/ui/animations) — official API reference
- [flutter_animate package](https://pub.dev/packages/flutter_animate) — declarative animation library
