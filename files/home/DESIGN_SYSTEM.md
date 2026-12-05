# Zhi-Coder Design System (2026) — always use the latest UI/UX

Apply this to EVERY screen, component, app or website. Never ship browser/system defaults.

## 1. Principles
- Modern, minimal, premium. Generous whitespace, clear hierarchy, consistent tokens.
- Mobile-first, responsive, dark + light. 60 fps everywhere.
- Reuse a token system (color / type / spacing / radius / motion), never hard-code random values.

## 2. Typography
- Prefer variable/Google fonts: **Inter, Manrope, Plus Jakarta Sans, Geist, Roboto Flex** (UI) and **JetBrains Mono** (code).
- Web: load via `fonts.googleapis.com` or self-host; always set `font-display: swap`.
- Type scale (rem): 0.75 / 0.875 / 1 / 1.125 / 1.25 / 1.5 / 1.875 / 2.25 / 3.
- Line-height 1.5 body, 1.1–1.25 headings. Paragraph width ≤ 70ch.
- Never use Arial/Times/system default as the primary font.

## 3. Color
- Use modern color spaces: **oklch()** (web) / **HCT & Material You** (Android).
- Semantic tokens: `bg, surface, surface-variant, on-surface, outline, primary, on-primary, secondary, error, success`.
- Light + dark themes; derive dark from the same hue, not pure black (`#121212`-ish).
- 60-30-10 balance; gradients/subtle glass only as accent, never noise.
- Contrast ≥ WCAG AA (4.5:1 text, 3:1 large/UI). No pure red-on-green.

Web tokens example:
```css
:root {
  --bg: oklch(0.98 0.005 250);
  --surface: oklch(1 0 0);
  --on-surface: oklch(0.22 0.02 250);
  --primary: oklch(0.62 0.19 260);
  --radius: 16px;
  --space-1: 8px; --space-2: 16px; --space-3: 24px;
  --ease: cubic-bezier(.2,.8,.2,1);
  --dur: 220ms;
}
```

## 4. Buttons & controls
- Touch target ≥ 48dp (Android) / 44px (web).
- Shapes: 12–28px radius or pill. Never sharp 0px squares.
- States: default, hover, pressed/active, focus-visible (clear ring), disabled, loading (spinner + disabled).
- Variants: filled (primary), tonal, outline, text. Icon + label where useful.
- Press feedback: Android ripple; web subtle scale/opacity.
- Consistent min height 40–48px, horizontal padding 16–24px, gap 8px.

## 5. Layout & spacing
- 8pt spacing grid (4 for tight). Generous padding (16–24px), section gaps 32–64px.
- Responsive breakpoints: 480 / 768 / 1024 / 1280. Use CSS **container queries** for components.
- Cards: radius 16–24px, 1px subtle border OR soft shadow, never heavy black strokes.
- Respect safe areas and keyboard insets on mobile.

## 6. Motion & animation
- Durations: micro 120–180ms, standard 200–300ms, large/page up to ~500ms.
- Easing: `cubic-bezier(.2,.8,.2,1)` (emphasized); spring on Android/Flutter.
- Use shared-element / Hero transitions, staggered list entrances, skeletons instead of spinners for content.
- Animate transform/opacity only (GPU), never layout properties in loops.
- Always respect `prefers-reduced-motion` (web) / system animation scale (Android).

## 7. Per-platform defaults
- **Android:** Kotlin + Jetpack Compose + Material 3 / Material You (`dynamicColorScheme`), `rememberInfiniteTransition`/spring animations, proper `contentDescription`.
- **Web:** modern CSS (`clamp()`, `:has()`, `color-mix()`, nesting) or latest Tailwind; start with a modern reset; use the **View Transitions API** for page changes.
- **Flutter:** Material 3, `ColorScheme.fromSeed`, `Hero`, `AnimatedSwitcher`, implicit animations, `MediaQuery` safe areas.
- **Desktop:** native + modern window chrome, consistent tokens.

## 8. Accessibility
- Semantics / `contentDescription` / aria labels, focus order, keyboard nav, visible focus.
- Scalable text, contrast, no color-only signaling. Tap targets ≥ 48dp.

## 9. Do / Don't
- ✅ Do: token-based, responsive, animated, dark mode, rounded, breathing room.
- ❌ Don't: default OS/browser look, Times/Arial primary font, sharp buttons, pure black bg, jarring 1s+ animations, mismatched radii/spacing.

## 10. Checklist (verify before finishing)
- [ ] Latest fonts + type scale
- [ ] Light + dark, semantic color tokens, AA contrast
- [ ] Buttons: states, radius, ripple/press feedback, ≥48dp
- [ ] 8pt grid, responsive, safe areas
- [ ] Smooth 60fps animations, reduced-motion respected
- [ ] Framework's newest stable components (Material 3 / modern CSS / Flutter M3)
- [ ] Code comment header naming the design system used
