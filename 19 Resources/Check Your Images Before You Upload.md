---
tags: [roblox, resources, assets, moderation, safety]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Check Your Images Before You Upload

A 3 minute check for icons, thumbnails, UI art and textures, so Roblox doesn't remove them or give your account a warning.

## Why it matters
Roblox checks every image you upload, with software and with people. Images that break the rules are removed, and your account can get a penalty. AI makes this easier to get wrong: it can draw ten icons in a minute, and nobody looks closely at them.

Nothing on this page can promise that an image gets approved. It only lowers the risk.

## Step 1: look at it yourself
Open the picture big, then small. Say no if you see any of these.

| Look for | Why |
|---|---|
| A web address, Discord invite, QR code or @username | Links to other websites aren't allowed in Roblox games |
| An email, phone number, address or real full name | Personal information |
| A photo of you, a friend or another real person | Counts as personal information if that person isn't a public figure |
| Tight or missing clothes, "cute" poses, kissing | Sexual or romantic content is banned, also when it's drawn |
| A lot of blood, open wounds, bones or organs | Too graphic |
| Logos, film or anime characters, other games' art | Belongs to someone else |
| Weird AI text, extra symbols, strange hand signs | AI can draw a bad word or symbol without telling you |
| A meme you found funny | Some memes have a bad meaning you may not know. Search the name first |

Full rules: [Roblox Community Standards](https://about.roblox.com/community-standards).

### Icons and thumbnails have extra rules
They must be fine for everyone, even if your game is for older players. From [Roblox's icon docs](https://create.roblox.com/docs/production/publishing/experience-icons), don't show:

- heavy blood, realistic or not
- people hitting each other, guns pointed at the viewer or at another character, or gun crosshairs
- horror characters with bleeding eyes, open wounds or organs
- toilets, pee, poop or vomit
- casino games such as slot machines or roulette
- weapons in or near schools, hospitals, theaters, offices, arenas or playgrounds

Since December 11, 2026, Roblox replaces an icon or thumbnail that breaks these rules. If your game ends up with the default thumbnail, it isn't shown in the recommendations on the home page ([source](https://devforum.roblox.com/t/5027988)).

## Step 2: let Claude look too
Put the images in one folder and paste this:

```text
Look at every image in the folder "to-upload", one at a time.
For each one, list: all text you can read, letter by letter, any web
address, handle or QR code, any real person, any logo or known character,
anything sexual, romantic, bloody or hateful, and anything that looks
like a mistake (extra fingers, strange symbols).
Answer PASS, CHECK or DON'T UPLOAD for each file with one reason.
Don't upload, change or delete anything.
```

Look at every CHECK yourself. When you're not sure, make a new picture. That's faster than an appeal.

## Step 3 (optional): a free scanner
**rbx-precheck** scans a whole folder on your PC. It looks for sexual or suggestive art, real faces, links and personal info in text, QR codes and wrong file types.

- Link: https://github.com/arnavsingh0418/rbx-checker-and-watcher (MIT). It needs Python 3.10 or newer.
- The first run downloads about 360 MB of models. After that it works without internet.
- It's strong on drawings and weaker on photos, and it can miss fancy or tiny text.
- Leave the `--gemini` option off unless you want your images sent to Google.

Do the [[How to Check a Skill Before You Install It|5 minute check]] first, like with any tool.

## Step 4: turn on Draft Status
Draft Status is a Roblox beta (December 2026). New uploads from Studio start as **drafts** that only you and your team can see. For small problems you usually get a warning you can fix, not a penalty.

1. Open the [Creator Dashboard](https://create.roblox.com/dashboard/creations), click your username at the top right and choose **Settings**.
2. Click **Advanced**.
3. Turn on **Asset Privacy**, then **Asset Draft Status**.

For a group game, the group owner turns on the same two settings in the group's **Group Profile** settings.

Know the limits:
- Pressing **Play** or **Run** in Studio publishes the drafts your place uses. **Team Test** doesn't.
- Uploads from the Creator Dashboard go live right away, and icons and thumbnails are uploaded there. So check those by hand every time.
- Serious problems, like nudity, still get punished. So does uploading bad images again and again.
- Images your scripts load by ID aren't published with your game. Publish them yourself in **Window > Asset Manager**.

Source: https://create.roblox.com/docs/projects/assets/draft-status

## Sizes that work
| Image | Size |
|---|---|
| Game icon | 512 x 512 or bigger, square |
| Thumbnail | 1920 x 1080 |
| UI icon | 512 x 512 is plenty |
| Texture | 256, 512 or 1024 per side, `.png` or `.jpg` |

## If an image gets rejected
1. **Don't upload the same picture again.** Roblox says repeated bad uploads lead to account penalties.
2. Read the message. It says which rule Roblox thinks you broke.
3. If you agree, make a new picture from the start. Don't only blur the part.
4. If it's a mistake, appeal once at https://www.roblox.com/report-appeals and explain calmly what the picture shows.
5. Don't use a second account to upload risky images. Trying to get around Roblox's safety systems is against the rules too.

## Give Claude this rule
If Claude uploads for you, add this to your `CLAUDE.md` ([[CLAUDE.md Starter]]):

```markdown
Before any image upload: show me the image, tell me every word you can
read in it, and wait for my OK. Never upload the same rejected image twice.
```

## Related
- [[Thumbnails and Icons]]
- [[Asset License Cheat Sheet]]
- [[Importing Assets into Roblox]]
- [[Safety Rules for AI Agents in Studio]]
- [[Free Guide - Thumbnail Prompt Pack]]
