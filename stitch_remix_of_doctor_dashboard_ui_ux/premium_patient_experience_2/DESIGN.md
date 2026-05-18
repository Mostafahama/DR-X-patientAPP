---
name: Premium Patient Experience
colors:
  surface: '#faf9fc'
  surface-dim: '#dad9dd'
  surface-bright: '#faf9fc'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f4f3f7'
  surface-container: '#efedf1'
  surface-container-high: '#e9e7eb'
  surface-container-highest: '#e3e2e6'
  on-surface: '#1a1c1e'
  on-surface-variant: '#43474e'
  inverse-surface: '#2f3033'
  inverse-on-surface: '#f1f0f4'
  outline: '#74777f'
  outline-variant: '#c4c6cf'
  surface-tint: '#455f87'
  primary: '#001835'
  on-primary: '#ffffff'
  primary-container: '#0f2d52'
  on-primary-container: '#7b95c0'
  inverse-primary: '#adc8f5'
  secondary: '#006c4e'
  on-secondary: '#ffffff'
  secondary-container: '#7ef5c6'
  on-secondary-container: '#007152'
  tertiary: '#291300'
  on-tertiary: '#ffffff'
  tertiary-container: '#472400'
  on-tertiary-container: '#bf895b'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#d5e3ff'
  primary-fixed-dim: '#adc8f5'
  on-primary-fixed: '#001b3b'
  on-primary-fixed-variant: '#2d476e'
  secondary-fixed: '#81f8c9'
  secondary-fixed-dim: '#64dcae'
  on-secondary-fixed: '#002115'
  on-secondary-fixed-variant: '#00513a'
  tertiary-fixed: '#ffdcc1'
  tertiary-fixed-dim: '#f6ba88'
  on-tertiary-fixed: '#2e1500'
  on-tertiary-fixed-variant: '#663d16'
  background: '#faf9fc'
  on-background: '#1a1c1e'
  surface-variant: '#e3e2e6'
typography:
  display-lg:
    fontFamily: Manrope
    fontSize: 40px
    fontWeight: '800'
    lineHeight: 48px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Manrope
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Manrope
    fontSize: 20px
    fontWeight: '700'
    lineHeight: 28px
  body-lg:
    fontFamily: Manrope
    fontSize: 17px
    fontWeight: '400'
    lineHeight: 26px
  body-md:
    fontFamily: Manrope
    fontSize: 15px
    fontWeight: '400'
    lineHeight: 22px
  label-md:
    fontFamily: Manrope
    fontSize: 13px
    fontWeight: '600'
    lineHeight: 18px
    letterSpacing: 0.02em
  label-sm:
    fontFamily: Manrope
    fontSize: 11px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.04em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 4px
  xs: 8px
  sm: 16px
  md: 24px
  lg: 40px
  xl: 64px
  gutter: 20px
  margin-mobile: 20px
  margin-desktop: 120px
---

## Brand & Style

The design system is anchored in a philosophy of **High-End Functional Minimalism**. It prioritizes the patient's emotional state by blending the clinical precision of Apple Health with the meditative serenity of the Calm app. The aesthetic is "warm-medical"—it feels professional and authoritative yet deeply comforting and accessible.

The visual style follows a strict Minimalist movement. By utilizing a very light warm gray background instead of a stark clinical white, the interface reduces eye strain and evokes a sense of premium hospitality. There are no decorative illustrations; instead, the design relies on impeccable typography, generous whitespace, and purposeful color application to guide the user. The goal is to create a "quiet" interface that reduces cognitive load for patients managing their health.

## Colors

The palette is restrained and intentional. The primary **Deep Navy** provides a foundation of trust and institutional stability, used for core branding and primary actions. The **Warm Teal** accent is reserved for "health-positive" moments: success states, active tracking, and primary calls to action that represent progress.

The neutral scale is shifted toward the warm spectrum. The background (#F8F7F4) acts as a canvas that makes the pure white (#FFFFFF) cards feel elevated and "pure." Text hierarchy is maintained through varying opacities of the Deep Navy rather than true blacks, ensuring the interface remains soft and premium.

## Typography

This design system utilizes **Manrope** for its refined, modern, and highly legible geometric qualities. It strikes the perfect balance between the technicality of "SF Pro" and the friendliness required for a wellness application.

Headlines are set with heavy weights (Bold/ExtraBold) to provide clear section anchors against the minimalist layout. Labels use a Medium or SemiBold weight to ensure they remain legible at small sizes without needing high-contrast colors. Line heights are purposefully generous to maintain the "Calm" airy feel, ensuring that dense medical information never feels overwhelming.

## Layout & Spacing

The layout philosophy is based on a **Fluid Grid** with strict "Safe Zone" margins. For mobile, a 20px side margin is mandatory to align with the 20px corner radius of the cards, creating a harmonious vertical rhythm.

Whitespace is treated as a functional element, not a luxury. Vertical spacing between distinct groups of information should be aggressive (typically 40px or 64px) to prevent the user from feeling "crowded." This rhythm helps patients focus on one task or data point at a time, which is critical in a healthcare context.

## Elevation & Depth

Depth in the design system is achieved through **Ambient Shadows** and tonal layering. We avoid traditional elevation "levels." Instead, there is a flat background layer (#F8F7F4) and a single elevated "Action Layer" consisting of pure white cards.

The shadows are exceptionally soft: `0 2px 12px rgba(0,0,0,0.06)`. This subtle lift makes cards appear as if they are resting lightly on the surface rather than floating high above it. This maintains a grounded, stable feeling. No inner shadows, glows, or gradients should be used; depth is solely a tool for content containment and separation.

## Shapes

The shape language is defined by large, organic radii that feel soft to the touch. The primary container—the card—uses a **20px radius**, creating a friendly and modern frame for patient data. 

Interactive elements like buttons and input fields use a slightly tighter **12px radius** to differentiate them from static containers while maintaining the overall "soft-minimalist" theme. All shapes should feel intentional and cohesive; avoid mixing sharp corners with rounded ones to maintain the premium, high-end aesthetic.

## Components

### Buttons
Primary buttons are solid Deep Navy (#0F2D52) with white text. Secondary buttons are subtle, using a Warm Teal (#0D9E75) text on a transparent or light teal-tinted background. Buttons should have a height of at least 48px to ensure ease of use for all patient demographics.

### Cards
Cards are the primary organizational unit. Every card is pure white with the defined subtle shadow and 20px radius. Internal padding for cards should be a consistent 24px.

### Inputs
Input fields use a subtle 1px border (#E5E4E0) and the 12px radius. When focused, the border transitions to Deep Navy. Labels always sit above the input in the `label-md` style.

### Chips/Tags
Used for health categories or status. These should be pill-shaped with light background tints (e.g., 10% opacity of the status color) and bold label text.

### Health Metrics
Data points should be displayed using the `display-lg` typography for the value and `label-sm` for the unit, ensuring that the primary health indicator is the first thing a patient sees.

### Progress Indicators
Thin, rounded bars using Warm Teal to show health goals. Avoid heavy "meter" styles; keep them slim and elegant.