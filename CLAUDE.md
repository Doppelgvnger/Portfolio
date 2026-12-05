# Portfolio
Alexander's portfolio site for sashaabra.com (replaces the Canva site). One static page, no build step. Git repo Doppelgvnger/Portfolio, published with GitHub Pages; junction at H:\Claude Code\Projects\Portfolio.

## Run
python -m http.server 7895 (in this folder), open http://localhost:7895/

## Layout
- index.html: the site. Name as landscape, then Watch (4 videos) and Listen (SoundCloud and [untitled] stacked, each under a small heading): even rows of covers; the clicked one opens a panel under its own row.
- media/: web versions of the videos (720p, under 100 MB each) + poster jpgs. Made by tools/encode.ps1 from the originals in H:\Claude Code\Projects\JobSearch\Portfolio\Videos (never edit those). Posters were picked by hand (HK 1:10, Naruto 1:10, I Am Legend 0:15, Titanic 0:15).
- drafts/, keep/ (old design rounds) and .claude/ are gitignored, so they never go public.

## Content rules (user, 2026-12-05)
- Work only: no job history, bio or trivia. Every video equal, none featured.
- untitled.stream projects stay as links out (it blocks iframes, and curl gets a 403; read it in the browser pane).
- SoundCloud user-92127214 (name ALLIEZANNAH) sets 106a and some-rap-beats, track ew-1, embedded via w.soundcloud.com/player.
- No em dashes. Test players muted: the user hears the browser pane.

## Domain
sashaabra.com: bought in Canva (registrar Tucows, US$18.99/yr, auto-renews 2027-11-17). Live on GitHub Pages since 2026-12-05: Canva site disconnected, Canva DNS has A @ 185.199.108-111.153 and CNAME www -> doppelgvnger.github.io; repo has a CNAME file; HTTPS enforced (GitHub renews the certificate itself). Don't switch "Connected to Canva" back on: it would take the domain back to the Canva site.
