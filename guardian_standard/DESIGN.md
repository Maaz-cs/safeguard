---
name: Guardian Standard
colors:
  surface: '#f9f9ff'
  surface-dim: '#cfdaf1'
  surface-bright: '#f9f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f0f3ff'
  surface-container: '#e7eeff'
  surface-container-high: '#dee8ff'
  surface-container-highest: '#d8e3fa'
  on-surface: '#111c2c'
  on-surface-variant: '#43474e'
  inverse-surface: '#263142'
  inverse-on-surface: '#ebf1ff'
  outline: '#74777f'
  outline-variant: '#c4c6cf'
  surface-tint: '#455f88'
  primary: '#002045'
  on-primary: '#ffffff'
  primary-container: '#1a365d'
  on-primary-container: '#86a0cd'
  inverse-primary: '#adc7f7'
  secondary: '#13696a'
  on-secondary: '#ffffff'
  secondary-container: '#a2eded'
  on-secondary-container: '#1a6d6e'
  tertiary: '#1d2123'
  on-tertiary: '#ffffff'
  tertiary-container: '#323638'
  on-tertiary-container: '#9b9fa1'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#d6e3ff'
  primary-fixed-dim: '#adc7f7'
  on-primary-fixed: '#001b3c'
  on-primary-fixed-variant: '#2d476f'
  secondary-fixed: '#a5eff0'
  secondary-fixed-dim: '#89d3d4'
  on-secondary-fixed: '#002020'
  on-secondary-fixed-variant: '#004f50'
  tertiary-fixed: '#e0e3e5'
  tertiary-fixed-dim: '#c3c7c9'
  on-tertiary-fixed: '#181c1e'
  on-tertiary-fixed-variant: '#434749'
  background: '#f9f9ff'
  on-background: '#111c2c'
  surface-variant: '#d8e3fa'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Inter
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
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.01em
  button:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '700'
    lineHeight: 24px
    letterSpacing: 0.02em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 8px
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  2xl: 48px
  gutter: 16px
  margin-mobile: 16px
  margin-desktop: 32px
---

## Brand & Style

The design system is engineered for high-stakes environments involving child safety and legal advocacy. The brand personality is **authoritative, protective, and calm**. It must strike a balance between being approachable for vulnerable users and being professionally rigorous for legal practitioners.

The design style is **Corporate / Modern** with a focus on **High Accessibility**. It prioritizes clarity over decoration, using generous whitespace to reduce cognitive load during stressful reporting processes. The aesthetic is "Protective Minimalism"—utilizing soft edges to provide a sense of safety while maintaining a structured grid to convey institutional reliability. 

Key objectives:
- **Immediate Orientation:** Users should never feel lost.
- **De-escalation:** Use soft teals and neutral grays to lower heart rates.
- **Unmistakable Action:** Urgent elements (SOS, Error) must be instantly recognizable and distinct from the calm primary palette.

## Colors

This design system utilizes a high-contrast, professional palette designed to exceed WCAG AAA requirements for critical information.

- **Primary (Deep Blue):** Used for headers, primary actions, and branding to establish trust and authority.
- **Secondary (Teal):** Used for supportive actions, progress indicators, and "calm" interactive elements.
- **Neutral:** A range of grays used for secondary text and structural boundaries.
- **Semantic Colors:** 
    - **Error (Red):** Reserved strictly for SOS triggers and critical warnings. 
    - **Warning (Amber):** Used for legal notice requirements and data-loss warnings.
    - **Success (Green):** Used for confirmed report submissions and successful legal aid matches.

The background is a soft **Off-white (#F7FAFC)** to reduce eye strain compared to pure white, while surfaces remain **White (#FFFFFF)** to create clear container differentiation.

## Typography

The typography system relies exclusively on **Inter** for its exceptional legibility and neutral, professional tone. 

- **Scale:** Font sizes are slightly larger than industry standard (minimum 16px for body) to ensure readability for users in high-stress states or with visual impairments.
- **Hierarchy:** Strong weight contrast between labels (600/700) and body text (400) helps users scan legal forms quickly.
- **Accessibility:** Line heights are set to 1.5x for body text to improve tracking and reduce the "wall of text" effect often found in legal documentation.

## Layout & Spacing

The design system follows a strict **8px linear grid**. All dimensions, padding, and margins must be multiples of 8.

- **Grid Model:** A 12-column fluid grid for desktop and a 4-column fluid grid for mobile.
- **Touch Targets:** Interactive elements (buttons, checkboxes) must have a minimum hit area of 48x48px to accommodate users with limited fine motor control.
- **Negative Space:** Use `2xl` spacing between major sections (e.g., between an SOS button and the rest of the navigation) to prevent accidental taps and reduce visual noise.

## Elevation & Depth

This design system uses **Tonal Layers** supplemented by **Ambient Shadows** to create a clear sense of hierarchy.

- **Base Layer:** Background (Off-white) acts as the canvas.
- **Surface Layer:** White cards or containers with a subtle 1px border (#E2E8F0) to define boundaries.
- **Elevated State:** Used for modals and floating SOS buttons. These utilize a highly diffused, low-opacity shadow (`y: 4, blur: 12, color: rgba(26, 54, 93, 0.08)`) to lift the element without creating visual clutter.
- **Interactive Depth:** Buttons should use a slight inner shadow on "pressed" states rather than heavy drop shadows to maintain a modern, flat-but-tactile feel.

## Shapes

The shape language is **Rounded**, utilizing a consistent 8px (0.5rem) radius for most UI components.

- **Standard (8px):** Applied to input fields, secondary buttons, and cards. This softens the "institutional" feel of a legal app.
- **Large (16px):** Applied to primary containers and large call-to-action blocks.
- **Pill (Full):** Reserved for SOS buttons and status badges (e.g., "Active", "Resolved") to distinguish them from standard square actions.

## Components

### Buttons
- **Primary:** Deep Blue background, White text. Bold 16px font. 48px height.
- **Secondary:** White background, Deep Blue 2px border, Deep Blue text.
- **SOS Action:** Full Red background, White text, Pill-shaped, extra padding (64px width minimum).

### Input Fields
- Use a light gray background (#EDF2F7) with a 1px border.
- On focus, the border transitions to Deep Blue with a 2px stroke.
- Labels must always be visible above the input (never placeholder-only).

### Cards
- White background, 8px rounded corners, 1px neutral border. 
- Content padding should be `lg` (24px) to ensure information is not cramped.

### Status Badges
- Small, pill-shaped markers.
- Success: Light Green background with Dark Green text.
- Warning: Light Amber background with Dark Brown text.

### Lists
- Use horizontal dividers (1px, #E2E8F0) between items.
- Each list item must have a minimum height of 56px to ensure a large touch target.