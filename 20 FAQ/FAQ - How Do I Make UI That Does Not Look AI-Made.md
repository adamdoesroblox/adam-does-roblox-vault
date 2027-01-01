---
tags: [roblox, faq, ui]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# FAQ - How Do I Make UI That Does Not Look AI-Made

Why AI-made UI looks "vibecoded" and how to get a clean, game-quality result.

## Why it looks AI-made
- Default fonts, flat colours and thin borders everywhere.
- Every frame is the same rounded rectangle with a gradient.
- Random emoji or mismatched icons from five different packs.
- Too much text, too many buttons, everything the same size.
- Built for a PC screen, so it breaks on phones.

## The fix: design first, code second
1. **Pick references.** Screenshot the shop, inventory and HUD of 3-5 top games in your genre. Sites like Interface In Game collect real game UI (see [[Free Asset and Audio Sites]]).
2. **Make a mini style guide** before any code: 1 font (bold, like Fredoka One or Luckiest Guy), 3-4 colours, one button style, one frame style, one icon pack. Fill-in version: [[UI Style Guide and Art Brief Templates]].
3. **Use real art.** Buttons and frames as images (9-slice so they stretch cleanly), icons from ONE pack. Free CC0 packs are in `13 Assets` (Kenney UI Pack, game icons).
4. **Or start from a kit, and don't let Claude copy it by hand.** A homemade copy misses the layers that make a button look 3D. Stud UI Clean is a chunky simulator-style kit with icons (MIT): https://github.com/TemporaryLooker22/Stud-UI-Clean-Roblox . Check two things in your own game: when we tested it on December 29, 2026, 12 of its pictures were private and stayed empty, and the windows were small on phones. The VIP skill `adr-stud-ui-kit` has the kit with both fixed, plus seven finished screens ([[Claude Skills Start Here]]). More kits: [[Community GitHub Skills and Repos]] and [[LihFolk Stud Packs]].
5. **Then let Claude build it**, giving it the style guide and a screenshot of the target.
6. **Screenshot and compare** on phone, tablet and PC sizes, fix what's off ([[Phone and Tablet UI]]).

## Quick wins
- Thick dark outline (UIStroke) on text and buttons.
- Big icons, few words. "x2" with a coin icon beats "Double Coins Multiplier Pass".
- Every button reacts when pressed: scale bounce + sound ([[Buttons and Feedback]]).
- Menus open with a short tween, not a pop ([[Animating UI]]).
- One accent colour for the thing you want clicked (Buy, Play, Claim).

## Designing in Figma
Figma (free plan) lets you lay out the screen first and export the button and frame images. Then Claude rebuilds the layout in Studio from your export and a screenshot.

## Related
- [[UI Layouts]]
- [[Popups and Menus]]
- [[Prompt - Make UI]]
- [[Phone and Tablet UI]]
- [[FAQ Start Here]]
