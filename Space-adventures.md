Space adventures are an easy way to bootstrap your crew. You can collect resources which can be later sold in the market, and by surviving only a couple minutes, your crew may discover asteroids to settle in. Since v1.9.0 you can also [fly them together with another crew](#flying-with-another-crew).

## Launching

Space adventures are started with the **Space Adventure** button (`A`), found in the My Team panel (Info view) and in the Galaxy panel when zoomed in on the planet you are on. The launch popup gives you up to three choices:

| Button | Key | Effect |
|--------|-----|--------|
| Fly solo | `s` | Start an adventure on your own |
| Fly open | `o` | Start an adventure that another crew around the same planet can join |
| Join *crew* | `Enter` | Join a crew already flying an open adventure around your planet. Only shown when there is one; with several, `←` and `→` cycle through them |

To launch, your crew must be on a planet, with no game, tournament, or spaceship upgrade in progress. The spaceship needs some fuel in the tank and at least 1 point of durability left: a wrecked ship has to be [repaired](Spaceships#repairs) first.

<table border="4"><tr><td bgcolor="#374B55">
<b><it>Attention!</it></b> Space adventures are exhausting: each one drains 25% of your pirates' energy, and a crew whose average tiredness is above 75% can't launch at all. Make sure your crew is rested before launching.
</td></tr></table>

## Controls

| Key | Action |
|-----|--------|
| Arrow keys | Move your spaceship |
| `z` | Shoot |
| `a` | Toggle autofire |
| `s` | Toggle shield |
| `r` | Release scraps (drops 1 Scraps from the hold per press to free up space) |
| `x` | Return to base (end the adventure) |

## How it works

You fly your spaceship through an asteroid field, destroying asteroids to collect resource fragments. A collector magnet around your ship automatically pulls nearby fragments into your cargo hold.

A ship can only shoot if it has a [Shooter System](Spaceships#shooter-system), and the three starting ships come without one. Flying into an asteroid also destroys it and releases its fragments, but it costs durability: 0.2 for a small asteroid, 1 for a big one, and 4 for a huge one. The launch popup warns you when your ship has no shooters.

The adventure starts easy with a handful of asteroids, but difficulty increases every second. After about **90 seconds**, a large asteroid appears, provided the planet you are flying around has asteroids in its orbit and you own fewer than 7. You can land on it and claim it for your crew by getting the spaceship in touch with it. After about **2 minutes**, an enemy spaceship will appear and start hunting you.

Your ship takes its whole cargo hold into the adventure, and it burns the real fuel in your tank. If your ship's durability reaches 0, the hull is breached: the adventure ends and **all the Gold, Scraps, and Rum in your cargo hold are lost**, including what you were already carrying before launching. Satoshi are safe. The ship comes home with 0 durability and must be [repaired](Spaceships#repairs) before it can fly another adventure or explore.

You can press `x` at any time to return to base safely with whatever you've collected.

## Loot

Destroying asteroids drops fragments that you can collect:

| Fragment | Color | Source |
|----------|-------|--------|
| Scraps | Silver | All asteroids (common drop) |
| Gold | Yellow | Huge asteroids and enemy ships (rarer) |

Asteroids come in three sizes. Huge ones break into big and small ones, and big ones break into small ones, so one huge rock keeps you busy for a while. Gold fragments are rare, and more common around planets that are rich in Gold.

An enemy ship drops much more loot when destroyed: 4 Gold and 12 Scraps.

Fragments disappear after 10 seconds if not collected, so stay close to what you destroy. Your cargo hold has limited space, so keep an eye on storage. Carrying more cargo also makes your ship slower and burns more fuel.

## Flying with another crew

An adventure can be shared between two crews over the P2P network: a **host**, who started it with **Fly open**, and one **guest**, who joined it. See [Playing online](Playing-online) for how crews find each other.

To join, your crew must be on the planet the host is flying around, and it must pass the same checks as for a solo launch. Open the launch popup (`A`), pick **Join *crew*** and wait for the "Contacting the host..." popup to clear. Both games must be on the same version (major and minor number). If the host can't be reached within about 10 seconds, the join fails and nothing is spent.

An open adventure can be joined at any moment while it is running, as long as the host has no guest yet. The guest pays the usual 25% energy on joining and spawns with a few seconds of invulnerability. The adventure does not restart: the guest drops into it at whatever difficulty it has reached.

| | Rule |
|-|------|
| Ships | Each crew flies its own ship, with its own durability, fuel, charge, and cargo hold |
| Loot | Fragments belong to whoever collects them. Nothing is shared automatically |
| Friendly fire | None. Shots pass through the other crew's ship and shield, and the two ships can't collide |
| Enemies | Asteroids and the enemy ship hurt both crews. The enemy ship chases whichever of you is closer |
| Asteroid | Only the host can land on the large asteroid and claim it |

How a shared adventure ends depends on who leaves and how:

| Event | Guest | Host |
|-------|-------|------|
| Guest presses `x` | Goes home with its cargo | Keeps flying. Another crew can join |
| Guest's hull is breached | Loses its Gold, Scraps, and Rum, like in a solo adventure | Keeps flying. Another crew can join |
| Host presses `x` or lands on the asteroid | Goes home safely with its cargo | Goes home with its cargo (and the asteroid, if it landed) |
| Host's hull is breached | Goes home safely with its cargo | Loses its Gold, Scraps, and Rum |
| Connection lost | After 5 seconds without contact, goes home with the cargo it had at the last update | Keeps flying alone. Another crew can join |

## How spaceship upgrades affect adventures

Your [spaceship](Spaceships) components directly determine how your ship performs in adventures:

### Hull
Determines your ship's **durability** (health points). When durability hits 0, the adventure ends and the Gold, Scraps, and Rum in the hold are lost. Larger hulls take more hits but are slightly slower.

### Engine
Affects your **movement speed** and **fuel consumption**. Better engines make you faster and more agile, but burn fuel quicker. Running out of fuel means you can only drift with inertia and can't accelerate.

### Charge Unit
Powers both your weapons and shield. A larger charge unit means:
- More shots before needing to recharge
- Longer shield uptime
- When charge hits 0, the ship enters a recharging state where weapons, shield, and the collector magnet are all temporarily disabled

### Shield Generator
When toggled on, the shield absorbs incoming damage:
- **Small shield**: 30% damage reduction
- **Medium shield**: 60% damage reduction

The shield has its own durability and drains charge while active (3.15 charge/sec). If the shield breaks, it must fully recharge before you can toggle it back on.

### Shooter System
Determines your **damage output** and **fire rate**. Better shooters hit harder and can fire more shots per second. Multiple shooting points fire simultaneously, so a quadruple shooter puts out serious firepower. Your Engineer's Weapons bonus further multiplies projectile damage.

### Storage Module
More storage lets you carry more loot home, but every unit of cargo in your hold **slows you down** and **increases fuel consumption**. If you're getting overwhelmed, you can press `r` to jettison scraps and lighten the load.

## Tips

- Toggle autofire (`a`) early so you can focus on dodging;
- The shield is powerful but drains charge fast. Use it in short bursts against heavy damage, not as a permanent barrier;
- Watch your charge meter. If it empties, you lose weapons, shield, and your collector magnet all at once;
- Don't get greedy. Press `x` to return to base before your durability gets too low;
- Sell or spend your Gold before a risky run: a hull breach takes everything in the hold, not just what you picked up;
- Enemy ships drop the best loot, but they're dangerous. A good shield and shooter make the fight much easier;
- Surviving past 90 seconds gives you a chance to claim an asteroid, which is one of the most valuable things in the game. Past 2 minutes an enemy ship joins in, so that window is where the good runs happen;
- A second ship doubles the firepower against the enemy ship, and a guest risks nothing when the host goes down.
