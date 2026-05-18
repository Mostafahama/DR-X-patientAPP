---
name: Serene Patient Interface
colors:
  surface: '#f8f9ff'
  surface-dim: '#cbdbf5'
  surface-bright: '#f8f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#eff4ff'
  surface-container: '#e5eeff'
  surface-container-high: '#dce9ff'
  surface-container-highest: '#d3e4fe'
  on-surface: '#0b1c30'
  on-surface-variant: '#434655'
  inverse-surface: '#213145'
  inverse-on-surface: '#eaf1ff'
  outline: '#737686'
  outline-variant: '#c3c6d7'
  surface-tint: '#0053db'
  primary: '#004ac6'
  on-primary: '#ffffff'
  primary-container: '#2563eb'
  on-primary-container: '#eeefff'
  inverse-primary: '#b4c5ff'
  secondary: '#006686'
  on-secondary: '#ffffff'
  secondary-container: '#7ed4fd'
  on-secondary-container: '#005b78'
  tertiary: '#525657'
  on-tertiary: '#ffffff'
  tertiary-container: '#6b6e70'
  on-tertiary-container: '#eff1f3'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dbe1ff'
  primary-fixed-dim: '#b4c5ff'
  on-primary-fixed: '#00174b'
  on-primary-fixed-variant: '#003ea8'
  secondary-fixed: '#c0e8ff'
  secondary-fixed-dim: '#7bd1fa'
  on-secondary-fixed: '#001e2b'
  on-secondary-fixed-variant: '#004d66'
  tertiary-fixed: '#e0e3e5'
  tertiary-fixed-dim: '#c4c7c9'
  on-tertiary-fixed: '#191c1e'
  on-tertiary-fixed-variant: '#444749'
  background: '#f8f9ff'
  on-background: '#0b1c30'
  surface-variant: '#d3e4fe'
typography:
  display:
    fontFamily: Manrope
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  h1:
    fontFamily: Manrope
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.01em
  h2:
    fontFamily: Manrope
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
    letterSpacing: 0.01em
  caption:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 4px
  margin-mobile: 20px
  gutter: 16px
  stack-sm: 8px
  stack-md: 16px
  stack-lg: 24px
  section-padding: 32px
---

## Brand & Style

This design system is anchored in the **Modern Corporate** aesthetic with a strong emphasis on empathy and clarity. The brand personality is "The Trusted Companion"—calm, reliable, and exceptionally clear. It is designed to alleviate the anxiety often associated with healthcare interactions.

The visual language utilizes a soft-touch approach, blending high-end digital precision with organic, approachable elements. By prioritizing generous whitespace and a "Quiet UI" philosophy, the system ensures that patients—regardless of age or technical proficiency—can navigate their health journey without cognitive overload. The emotional response is one of safety, professional care, and effortless accessibility.

## Colors

The palette is rooted in "Healing Blues" and "Clinical Whites." 
- **Primary Blue:** A deep, trustworthy cobalt used for primary actions and key branding. 
- **Secondary Blue:** A soft sky blue used for subtle accents and selection states.
- **Neutrals:** A range of cool grays (Slate) to maintain a crisp, sterile (but not cold) environment.
- **Backgrounds:** Pure whites and ultra-light grays are used to define content areas without heavy borders.
- **Status Colors:** High-chroma Green, Yellow, and Red are reserved strictly for feedback and urgent patient alerts to ensure they command immediate attention against the calm backdrop.

## Typography

The typography system prioritizes legibility above all. **Manrope** is used for headlines to provide a modern, slightly rounded, and friendly character. **Inter** is utilized for all body text and UI labels due to its exceptional tall x-height and readability at various scales.

To accommodate elderly patients, the default body size is set to a generous 16px-18px. Line heights are intentionally airy to prevent text crowding. High contrast ratios are maintained between text and background to meet WCAG AA accessibility standards.

## Layout & Spacing

This design system employs a **Fluid Grid** model optimized for mobile devices. It uses a 4-column structure for phone layouts with a consistent 20px side margin. 

The spacing rhythm is based on a 4px baseline grid. Vertical rhythm is established through "stacking" units: 8px for related elements (label + input), 16px for standard groupings, and 24px-32px to separate distinct content blocks. This generous use of negative space is critical for reducing visual noise and helping the user focus on one task at a time.

## Elevation & Depth

Depth is communicated through **Ambient Shadows** and **Tonal Layering**. Instead of harsh outlines, the design system uses soft, diffused shadows with a slight blue tint (`rgba(37, 99, 235, 0.08)`) to lift cards off the background.

- **Level 0 (Floor):** Light gray background (`#F8FAFC`).
- **Level 1 (Cards):** White surfaces with subtle 16px blur shadows.
- **Level 2 (Modals/Floating Actions):** White surfaces with deeper, 32px blur shadows to signify high-priority interaction.
- **Inner Depth:** For input fields, a very subtle inner shadow or 1px soft gray border is used to indicate "interactability" without breaking the soft aesthetic.

## Shapes

The shape language is defined by "Safety Radii." All primary containers, such as cards and modals, use a **16px to 24px corner radius** to evoke a sense of softness and approachability. 

- **Primary Buttons:** Fully rounded (pill) or 16px radius to match cards.
- **Inputs:** 12px-16px radius for a consistent container language.
- **Small Elements (Chips/Badges):** Fully rounded/pill-shaped to differentiate them from larger structural blocks.
The absence of sharp corners reduces the "clinical" or "industrial" feel, making the app feel more like a lifestyle tool than a cold medical instrument.

## Components

### Buttons
Primary buttons use the Primary Blue with white text. They must have a minimum height of 56px to ensure a large, accessible hit target. Secondary buttons use a light blue tint background with primary blue text.

### Cards
Cards are the primary information containers. They feature a white background, 24px corner radius, and the standard ambient shadow. Content within cards should have at least 20px of internal padding.

### Input Fields
Inputs are large (56px height) with a 16px radius. The border is a soft gray, turning Primary Blue on focus. Labels must always be visible (not floating) to assist users with cognitive or memory impairments.

### Chips & Status Badges
Used for categorizing appointments or health records. Status badges use the status colors with a 10% opacity background of the same hue to ensure the text remains the focal point while providing a clear color signal.

### Lists
List items should have a minimum tap height of 64px and be separated by subtle dividers or soft-edged container blocks rather than thin lines alone.

### Progress Indicators
Step indicators for multi-stage processes (like onboarding or symptom checking) should be large and prominently placed to orient the user within the flow.