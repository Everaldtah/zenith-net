-- Rebuilding Civilisation: Factory Edition joins the catalog (Windows, 0.1.0 early access, offline: online = false).
-- Builds are added by scripts/publish.mjs; art is in web/public/games/rebuilding-civilisation/. The forum boards are the
-- same five every game gets in 0002_seed.sql.
-- The installer is electron-builder NSIS, per user: it installs to %LOCALAPPDATA%\Programs\Rebuilding Civilisation.

insert into public.games (slug, name, tagline, description, genre, accent, site_url, sort) values
('rebuilding-civilisation', 'Rebuilding Civilisation: Factory Edition',
 'A top-down factory game: from the first campfire to a Dyson swarm.',
 'The world has gone still, and you start with your bare hands and a campfire. Gather by hand, then automate with belts, inserters, '
 'machines, power networks and labs. Story chapters lead the way: recruit people who work your buildings, hold your base against '
 'creatures and raiders, sail to new lands and fly rockets to the Moon and the planets. The PC edition of the Roblox game Rebuilding '
 'Civilisation, with its 129 buildings, 474 items and 250 technologies. Early access, single player.',
 'Factory Building', '#e8a33d', 'https://veraldlabsgaming.vercel.app/games/rc-factory-edition', 3);

insert into public.game_editions (game, edition, name, exe, detect, online, sort, note) values
('rebuilding-civilisation', 'main', 'Rebuilding Civilisation: Factory Edition', 'RebuildingCivilisation.exe',
 array['%LOCALAPPDATA%\Programs\Rebuilding Civilisation', '%LOCALAPPDATA%\Programs\RebuildingCivilisation'], false, 1,
 'Early access for Windows. Single player for now: Versus raids come through Zenith.net in an update.');

insert into public.forum_boards (id, game, name, description, kind, dev_only, sort)
select 'rebuilding-civilisation-' || b.suffix, 'rebuilding-civilisation', b.name, b.description, b.kind, b.dev_only, b.sort
from (values
  ('news',        'News & Patch Notes',  'Updates and patch notes from the developer.', 'news', true, 1),
  ('general',     'General Discussion',  'Talk about anything to do with the game.', 'discussion', false, 2),
  ('bugs',        'Bug Reports',         'Something broken? Tell us what happened, what you expected and your game version. Every report is read.', 'bugs', false, 3),
  ('suggestions', 'Suggestions',         'Ideas for heroes, units, maps, modes and balance.', 'suggestions', false, 4),
  ('help',        'Technical Support',   'Crashes, performance, graphics and connection problems.', 'help', false, 5)
) as b(suffix, name, description, kind, dev_only, sort);
