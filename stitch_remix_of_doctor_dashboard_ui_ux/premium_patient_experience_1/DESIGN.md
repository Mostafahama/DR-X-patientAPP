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
  display:
    fontFamily: Manrope
    fontSize: 48px
    fontWeight: '800'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  h1:
    fontFamily: Manrope
    fontSize: 32px
    fontWeight: '700'
    lineHeight: '1.2'
    letterSpacing: -0.01em
  h2:
    fontFamily: Manrope
    fontSize: 24px
    fontWeight: '700'
    lineHeight: '1.3'
  h3:
    fontFamily: Manrope
    fontSize: 20px
    fontWeight: '600'
    lineHeight: '1.4'
  body-lg:
    fontFamily: Manrope
    fontSize: 18px
    fontWeight: '400'
    lineHeight: '1.6'
  body-md:
    fontFamily: Manrope
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.6'
  label-caps:
    fontFamily: Manrope
    fontSize: 12px
    fontWeight: '700'
    lineHeight: '1'
    letterSpacing: 0.05em
  caption:
    fontFamily: Manrope
    fontSize: 14px
    fontWeight: '500'
    lineHeight: '1.4'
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
  container-padding: 32px
  gutter: 24px
---

## Brand & Style

The design system is defined by a philosophy of **Elevated Minimalism**, merging the clinical precision of Apple Health with the emotional serenity of Calm. The brand personality is authoritative yet empathetic, designed to instill a sense of quiet confidence in the patient. 

The visual style utilizes **Glassmorphism** and tonal layering to create a sense of organized depth. By prioritizing generous whitespace and high-end typography, the interface reduces cognitive load and promotes a feeling of sanctuary. Every interaction is intentional, utilizing soft transitions to ensure the digital experience feels as rhythmic and natural as a deep breath.

## Colors

The palette is anchored by a **Deep Clinical Navy**, used for primary actions and core branding to establish institutional trust. The **Warm Healthy Teal** serves as the primary accent, reserved for positive progress, health milestones, and "safe" interactive states.

The background uses a specific **Warm Gray** (#F8F7F4) to avoid the sterile coldness of pure white, while **True White** is reserved for elevated cards and containers to create clear visual separation. Status colors are desaturated and refined to ensure they provide information without inducing anxiety.

## Typography

This design system exclusively employs **Manrope** to maintain a modern, geometric, yet highly legible hierarchy. Headlines use bold weights and tight letter-spacing to command attention with a premium, editorial feel. 

Body text is set with generous line heights to ensure maximum readability for patients of all ages. Caps-labels are used sparingly for metadata and section headers to provide structural contrast against the fluid nature of the body copy.

## Layout & Spacing

The layout philosophy follows a **Fixed-Fluid hybrid model**. Content resides within a centralized 12-column grid for desktop (8-column for tablet, 4-column for mobile) with a maximum width of 1280px. 

Spacing is governed by a 4px baseline, but defaults to "generous" settings (24px and 40px) to allow the UI to "breathe." Margins are intentionally wide to keep the focal point on the center of the screen, mimicking the focused, calm layout of a high-end wellness application.

## Elevation & Depth

Depth is achieved through a combination of **Ambient Shadows** and **Glassmorphism**. 

1.  **Level 0 (Floor):** The Warm Gray background.
2.  **Level 1 (Cards):** True White surfaces with a 0 4px 20px rgba(0,0,0,0.04) shadow. These are the primary containers for information.
3.  **Level 2 (Overlays):** Navigation bars and modals utilize a backdrop-filter (blur: 20px) with a semi-transparent white tint (rgba(255, 255, 255, 0.8)). 

This tiered approach ensures that information feels stacked in a logical, physical space rather than flat on the screen.

## Shapes

The shape language is organic and approachable. Standard UI elements use a "Rounded" (8px-12px) foundation, while primary **Cards** utilize a larger **24px corner radius**. This exaggerated roundness softens the clinical nature of the data, making the interface feel more like a personal lifestyle tool than a medical record. Buttons should never have sharp corners; they should always feel tactile and "soft" to the touch.

## Components

### Buttons
Primary buttons use the Deep Navy background with white text. Hover states should involve a gentle scale-up (1.02x) and a slight deepening of the shadow. Secondary buttons use the Teal accent for "Success" or "Action" paths.

### Cards
Cards are the "hero" component. They must have a 24px radius, white background, and the signature soft shadow. Inside, content should have at least 24px of internal padding to maintain the minimalist aesthetic.

### Input Fields
Inputs are minimal: a subtle 1px border (#E5E7EB) that shifts to the Deep Navy on focus. Labels sit outside the field in the `label-caps` style for clarity.

### Chips & Tags
Used for categories or vitals. These should have a pill-shape (100px radius) and use light tints of the status colors (e.g., a 10% opacity Teal background for "Healthy" tags).

### Progress Indicators
Progress bars and rings should use the Teal accent, featuring rounded caps and a smooth, eased animation during value updates to reinforce the "Calm" narrative.