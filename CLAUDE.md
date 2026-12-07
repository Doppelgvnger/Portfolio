# Portfolio
Alexander's portfolio site for sashaabra.com (replaces the Canva site). One static page, no build step. Git repo Doppelgvnger/Portfolio, published with GitHub Pages; junction at H:\Claude Code\Projects\Portfolio.

## Run
python -m http.server 7895 (in this folder), open http://localhost:7895/

## Layout
- index.html: the site. Name as landscape, then Watch (4 videos, 1200px player) and Listen ([untitled] then SoundCloud, stacked under small headings, 6 covers per row / 3 on phones): the clicked cover opens a panel under its own row; on phones a video plays in place of its cover. Play buttons sit top-right: one SVG (circle r21 + 2px ring + triangle centred on 22,22) so it scales as one piece; no will-change (it blurs the hover state).
- media/game-composition.png, media/song-drafts.png: the user's own [untitled] covers (originals in JobSearch\Portfolio; untitled.stream's own image links are signed and expire, so always copy covers in).
- media/: web versions of the videos (720p, under 100 MB each) + poster jpgs. Made by tools/encode.ps1 from the originals in H:\Claude Code\Projects\JobSearch\Portfolio\Videos (never edit those). Posters were picked by hand (HK 1:10, Naruto 1:10, I Am Legend 0:15, Titanic 0:15).
- Share preview: media/og.png (1200x630, name on light ground) + og:/twitter: tags in index.html; tab logo = lowercase "s" black on lime: favicon.ico, favicon-32/16.png, apple-touch-icon.png. Sources to re-render: drafts/brand/ (og-a.html, icon.html?k=s). iMessage caches link previews, so old shares may keep the old picture.
- drafts/, keep/ (old design rounds) and .claude/ are gitignored, so they never go public.

## Content rules (user, 2026-12-05)
- Work first: no job history or trivia. One short bio in a black band under the name, in the user's own words (2026-12-05). Every video equal, none featured.
- untitled.stream projects stay as links out (it blocks iframes, and curl gets a 403; read it in the browser pane).
- SoundCloud user-92127214 (name ALLIEZANNAH), site order (user, 2026-12-05): idnafinacl, bassline-if, sets/some-rap-beats, ew-1, sets/106a. No release count on the Listen heading; embedded via w.soundcloud.com/player.
- No em dashes. Test players muted: the user hears the browser pane.
- Before pushing any visible change: send screenshot previews (headless Edge; min width ~500px) and push only after the user OKs.

## Domain
sashaabra.com: bought in Canva (registrar Tucows, US$18.99/yr, auto-renews 2027-11-17). Live on GitHub Pages since 2026-12-05: Canva site disconnected, Canva DNS has A @ 185.199.108-111.153 and CNAME www -> doppelgvnger.github.io; repo has a CNAME file; HTTPS enforced (GitHub renews the certificate itself). Don't switch "Connected to Canva" back on: it would take the domain back to the Canva site.
