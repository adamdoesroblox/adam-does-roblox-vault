---
tags: [roblox, resources, licensing, assets]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Asset License Cheat Sheet

What you're allowed to do with a free model, picture, sound or script you found online, in plain words. This is a helper, not legal advice. The real license text always wins.

## The one question to ask
**"Did the person who made this say I can use it in a game that earns Robux?"**

If you can't find that sentence or a license, the answer is no, even if the download was free.

## The big table
| License | Use it in a game that sells passes? | Credit? | Give the file to others? |
|---|---|---|---|
| **CC0** / public domain | Yes | No | Yes |
| **Unlicense** | Yes | No | Yes |
| **MIT** | Yes | Keep the license text with the code | Yes, with the license text |
| **Apache-2.0** | Yes | Keep the license and any `NOTICE` file. Say what you changed | Yes, with those files |
| **CC BY** | Yes | **Yes**: title, maker, license, and what you changed | Yes, with the credit |
| **CC BY-SA** | Yes, but be careful | Yes | Yes. Your changed version must have the same license |
| **CC BY-ND** | Only without changes | Yes | Only without changes |
| **CC BY-NC** (and NC-SA, NC-ND) | **No.** NC means no making money | Yes | Only for free |
| **MPL-2.0** | Yes | Keep the notices in the files | Yes. Files you changed stay MPL |
| **GPL, LGPL, AGPL** | Don't copy the code into your game | Yes | Only under the same license |
| **SIL OFL** (fonts) | Yes | Keep the license with the font file | Yes, but don't sell the font alone |
| **"Free for commercial use, no redistribution"** | Yes | Read the page | **No** |
| **Creator Store item on Roblox** | Yes, inside Roblox games | No | Don't upload it again as your own |
| **No license at all** | **No.** Ask the maker first | - | No |

- **Using** a GPL or AGPL **tool** is fine, for example a Blender add-on. The models you make with it are normally yours. The problem starts when you copy the tool's code into your own project.
- A license can have extra lines. "CC0, but please don't resell it unchanged" is a polite request. "You may not use this with AI" in a custom license is a rule.

## Words that should make you stop
| You see | It means |
|---|---|
| "Free download" | Says nothing about using it in a game |
| "Fan-made" or a famous character | The character still belongs to someone else |
| "Ripped", "extracted" or "from the game files" | Taken without permission. Never use it |
| "Personal use only" | Not for a published game that sells things |
| "Royalty free" | You don't pay each time. You may still have to buy it or give credit |
| "Editorial use only" | Not for games |
| "Credit to the owner" | The person posting it isn't the owner |

## Where to put the credit
Roblox doesn't allow links to other websites inside games or in game descriptions. The only place for links is the Social Links feature ([Community Standards](https://about.roblox.com/community-standards)). So write credits as plain text, without web addresses:

```text
Trees: "Nature Pack" by <maker>, CC BY 4.0, recoloured
Music: "<song title>" by <maker>, CC BY 4.0
```

Good places are a **Credits** button in your settings menu and the end of your game description.

## Keep proof
Pages change and disappear. Keep a file called `credits.txt` in your project folder with one line for each asset:

```text
file name | what it is | maker | link | license | date you got it | changes
```

If a license changes later, the version from the day you downloaded it usually still counts, so the date matters. This happens: Quaternius, a big free model site known for CC0 packs, added [its own license](https://quaternius.com/license.html) in August 2026. You can still use those packs in any game, also one that earns Robux, but you can't share the files. Always read the license on the page of the pack you're getting.

## Let Claude help, then check yourself
```text
Open <link to the asset page>. Don't download anything.
Tell me: the exact license name, the sentence on the page that says it,
if I can use it in a Roblox game that sells game passes, if I must give
credit, and if anything is banned (AI use, sharing, templates).
If the page doesn't say, answer "no license found". Don't guess.
```

Then find that sentence on the page yourself. AI sometimes fills in a license that isn't there.

## Things made with AI
- The rules of the AI tool you used decide what you can do with the result. Read its terms for your plan, since free plans are often stricter.
- Don't give an AI a picture you have no right to use and ask for "the same but different".
- Some packs ban using their files to train or improve AI. For example, the Sonniss sound bundles and some icon packs do.

## Quick picks if you don't want to think about it
- **Models:** Kenney and KayKit (CC0) in [[Free UI Icon Sound and 3D Packs]]
- **Skies:** the CC0 packs in [[Free Skies for Roblox]]
- **Music:** the Creator Store first, then [[Free Music You Can Upload to Roblox]]
- **Code:** MIT modules in [[Open Source Modules and Libraries]]

More on each license: [Creative Commons](https://creativecommons.org/share-your-work/cclicenses/) and [Choose a License](https://choosealicense.com/licenses/). What "no license" means: https://choosealicense.com/no-permission/

## Related
- [[Free Asset and Audio Sites]]
- [[Credits and Licenses]]
- [[Check Your Images Before You Upload]]
- [[How to Check a Skill Before You Install It]]
