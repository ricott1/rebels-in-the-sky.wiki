<img src="images/spinning_ball.gif" alt="Basketball" width="72" />

Games are auto-simulated basketball matches: 4 quarters of 10 minutes each with 2-minute breaks between quarters. You set the lineup and tactic beforehand, then watch the action unfold through play-by-play commentary.

## Starting a Game

- Challenge a crew from the Crews panel with `C`. Both crews must be on the same planet, and neither can be playing already
- You need at least 5 pirates to play
- Games can be played against local AI teams and network (P2P) teams
- A local crew answers right away: the game starts, unless that crew is too tired (average tiredness above 50%)
- A challenge to a network crew has to be accepted by the other player. The challenges you sent and received are listed in the Requests view of the Swarm panel, where you accept or decline them. Both games must be on the same version (major and minor number). See [Playing online](Playing-online)
- You can't hire, fire, or trade while a game is running

In the Game Settings view of the My Team panel, the **Accept challenges** checkboxes put your crew on autopilot:

| Checkbox | Key | Effect |
|---|---|---|
| local | `l` | Your crew gets matched against local crews on the same planet from time to time |
| network | `n` | Challenges from network crews are accepted automatically |

Either way, the crew only plays on its own when it is rested (average tiredness of at most 22.5%). An automatically accepted network challenge is played with your roster shuffled, so the lineup is not the one you set.

## Money and Fans

Games are how you pay the bills. Each team takes home **500 satoshi plus 24 per fan in attendance**, so turnout is everything.

Attendance starts from a base of 60 and grows steeply with the combined reputation of the two crews, multiplied by the population of the planet you're playing on, give or take 20% of randomness. [Showpirates](Pirates-and-traits#showpirate) in the lineup pull in extra fans on top of that.

Two practical consequences: playing on a busy planet pays much better than playing in the middle of nowhere, and a good [Captain](Crew-roles#captain) pays for themselves twice over, since the Reputation bonus grows your reputation faster and reputation is what fills the stands. The effect of reputation tops out when the two crews' reputations add up to 20: past that, more reputation brings no extra fans.

On top of the gate money, the winner gets 1 Rum for every pirate in its game squad and the loser gets a single bottle. A win also raises your crew's reputation (more for a win against a network crew), and a loss lowers it a little.

## Positions

| Position | Key Skills |
|---|---|
| PG (Point Guard) | Perimeter Defense, Quickness, Long Range, Steal, Passing, Ball Handling, Vision, Intuition |
| SG (Shooting Guard) | Ball Handling, Quickness, Medium Range, Long Range, Steal, Perimeter Defense, Vision |
| SF (Small Forward) | Vertical, Medium Range, Stamina, Charisma |
| PF (Power Forward) | Post Moves, Strength, Block, Interior Defense, Rebounds, Brawl, Aggression |
| C (Center) | Post Moves, Rebounds, Close Range, Strength, Block, Interior Defense |

Assign positions from the Position column of the roster table (hotkeys `1` to `7` on the selected pirate), or let the game sort it out with auto-assign (`a`). The first five pirates in the list start, the next two are your bench, and anyone further down stays out of the game.

On top of raw skills, each pirate has a **position fitness** for every spot on the court. Their effective rating in a position is their skill there scaled by how fit they are for it, so a pirate played out of position underperforms until they settle in. Fitness rises the more a pirate plays a position and slowly fades over time, so it drops in the positions they don't use. The [game position fluidity](#game-position-fluidity-p) setting decides how strictly the game respects it.

## Tactics

| Tactic | Style | Brawl Rate | Tiredness | Best For |
|---|---|---|---|---|
| Balanced | Equal mix of all plays | Low | Gentle | Low-stamina crews, general use |
| Big Pirates | Heavy posting, some brawling | Moderate | Normal | Strong/tall rosters with good post moves |
| Arrembaggio | Isolation, pick-and-roll, very aggressive | Very high | Extreme | High-stamina brawlers, Killer trait pirates |
| Shooters | Off-the-screen and pick-and-roll focus | Low | Moderate | Long-range shooters, off-ball movement |

Each tactic changes the probability of different plays being called and gives bonuses/penalties to different action types.

Set your tactic from the Game Settings view of the My Team panel with the `t` hotkey.

## Team Settings

Besides the tactic, the Game Settings view of the My Team panel lets you tune three more settings that shape how your crew behaves during games. Each is a dropdown; like the tactic, they're set beforehand and can't be changed while you're mid-game or confirmed in a [tournament](Tournaments).

### Substitution tendency (`S`)

Controls how readily tired starters are swapped out for rested bench players.

| Setting | Effect |
|---|---|
| Low | Substitute players less frequently during games |
| Normal | Default substitution frequency |
| High | Substitute players more often during games |

A higher tendency keeps fresh legs on the court at the cost of giving your starters fewer minutes; a lower tendency rides your best five harder. See **Tiredness and Substitutions** below for how fatigue works.

### Game position fluidity (`P`)

Controls how strictly the game keeps pirates in the positions they're most fit for, both when setting the lineup and when substituting.

| Setting | Effect |
|---|---|
| Low | Keep players in their best (fittest) positions as much as possible |
| Normal | Default behavior |
| High | Allow players to play in more positions |

Low fluidity leans hard on each pirate's fittest positions to get the most out of them right now. High fluidity is more willing to field pirates out of position: that performs worse immediately, but it lets them build fitness in new spots over time.

### In-game drinking (`r`)

Decides how much rum your crew brings to a game and how freely benched pirates drink it during the match.

| Setting | Effect |
|---|---|
| None | Bring no rum; pirates never drink on the bench |
| Normal | Bring 1 liter of rum per pirate, for the occasional bench swig |
| High | Bring 2 liters of rum per pirate; the bench drinks often |

The rum is set aside from your stock when the game starts, and whatever isn't drunk is returned afterwards, so you only lose the bottles actually downed. When a pirate is substituted out, they may take a swig on the bench: low-morale pirates and pirates who [love drinking](Pirates-and-traits#opinions-and-satisfaction) reach for the bottle most readily, and each drink follows the usual rules - a morale boost, but a chance of getting **wasted** (tiredness maxed, knocking them out of the game). A pirate drinks at most once per game on Normal and twice on High. More rum flowing also means more [drunkenness](Pirates-and-traits#drinking-and-drunkenness) on the floor, which raises the brawl chance.

## How Plays Work

- **Isolation**: Ball handler vs perimeter defender. Uses Ball Handling, Quickness, Aggression vs Perimeter Defense, Quickness, Steal. If the defender contains the drive, a ball handler with enough Vision and Passing can kick the ball out to an open teammate rather than force a contested shot. It doesn't save them from a turnover or a steal.
- **Pick and Roll**: Playmaker + screener combo. Uses the playmaker's Passing, Ball Handling, and Vision plus the screener's Intuition vs the playmaker defender's Perimeter Defense and Steal plus the screener defender's Quickness and Intuition.
- **Off the Screen**: Off-ball movement into a shooting opportunity.
- **Post**: Big man backs down defender. Uses Post Moves, Strength vs Interior Defense, Strength, Steal.
- **Fastbreak**: Quick transition. Uses Quickness, Ball Handling, Aggression vs Quickness, Aggression, Intuition, Steal.

Each play can result in an attacking advantage (open shot), neutral contest, defensive stop, or steal/turnover. The outcome leads to a shot attempt or change of possession.

Who gets the ball isn't purely tactical either: a pirate is more likely to pass to teammates from a population they like, and passes up to half as often to one they can't stand. A crew full of mutual grudges shares the ball badly. See [opinions](Pirates-and-traits#opinions-and-satisfaction).

## Shooting

- **Close shots** (layups/dunks): 2 points, easiest to make. Layups use the Close Range skill. Dunks are possible with high Vertical + height (Showpirate doubles dunk probability): they use Vertical and Strength instead, and are the easiest shot of all.
- **Medium shots** (mid-range): 2 points, moderate difficulty. Uses Medium Range skill.
- **Long shots** (3-pointers): 3 points, hardest to make. Uses Long Range skill.
- Block skill from the defender affects all shot types.
- Shots taken with an attacking advantage are much more likely to go in.

## Rebounds

After a missed shot, a rebound battle happens. Uses Vertical, height, and Rebounds skill. The closer to the basket a pirate's position is, the bigger their bonus: none for the PG, growing through SG, SF, and PF up to +33% for the C.

## Brawls

Physical confrontations that can break out whenever play restarts from the backcourt: after a basket, after a substitution, or at the start of a quarter. The chance depends on both crews' tactics: 6% each time with two Balanced crews, 11% with one of them on Arrembaggio, and 16% when both are. Uses Brawl, Strength, Aggression. Both pirates take tiredness damage; the winner gains morale and the loser loses noticeably more than the winner gained, so a crew that keeps losing fights spirals. A draw leaves both slightly worse off. Killer trait pirates add their reputation to brawl rolls and are about twice as likely to be selected for brawls.

Drunk pirates on the court also raise the brawl chance: the drunker your lineup, the more likely a fight breaks out (see [Drinking and drunkenness](Pirates-and-traits#drinking-and-drunkenness)).

## Settling a Draw

Games never end in a draw. If regulation ends with the score level, there's no coin flip to break the tie - the crews settle it the pirate way. A **Total Brawl** erupts: one last all-out fight between the two teams, and whoever comes out holding the ball when the dust clears takes the win. A crew built on strong, aggressive, high-Brawl pirates (especially [Killers](Pirates-and-traits#killer)) has a real edge when a game comes down to fists.

## Knockouts

A pirate at max tiredness is knocked out for the rest of the game. If every pirate of a crew's game squad is knocked out, bench included, the game stops right there:

- **One crew is out**: it loses, whatever the score, and its share of the gate money goes to the opponent;
- **Both crews are out**: the winner is picked by chance. Each crew's odds are proportional to its reputation plus 1, so the more reputable crew is the favourite. Neither crew gets any gate money.

## Tiredness and Substitutions

- Players accumulate tiredness during play. Stamina reduces how quickly tiredness builds.
- Performance starts declining once tiredness exceeds 50% (skill rolls get worse).
- At max tiredness a player is knocked out and can't play.
- Bench players (up to 2 extra beyond the starting 5) rest and recover tiredness. During the breaks between quarters everyone recovers a little, the players on the court too.
- Substitutions happen automatically when a starter gets too tired and a rested bench player is available. Your **substitution tendency** setting (see Team Settings above) nudges how eagerly this happens.
- Relentless trait caps tiredness at 80%, so playing can't knock them out. Rum still can: a Relentless pirate who gets wasted on the bench is out like anyone else.
- Tactic choice affects tiredness rate: Balanced is gentlest, Arrembaggio is most draining.

## Morale in Games

- Higher morale = higher floor on performance rolls (players with good morale won't have bad rolls).
- That floor is capped by a pirate's [satisfaction](Pirates-and-traits#opinions-and-satisfaction) with your crew plus half their Charisma: a fed-up pirate plays as if their morale were that low, no matter how much Rum you pour.
- Morale changes during games from brawl outcomes, scoring runs, etc.
- Satisfaction also cushions morale penalties: the happier a pirate is with the crew, the less each malus stings.
- Pirates get a morale bump right before tip-off based on how many of their own people live on the planet hosting the game: playing in front of your own kind feels good. Tournament games don't give it.
- **Team momentum**: scoring without reply builds momentum that adds a morale bonus to your shots. The longer the unanswered run, the bigger the boost, and your [Captain](Crew-roles#captain)'s Reputation bonus amplifies it, as long as the Captain is in the game squad and not knocked out. Conceding a basket resets the run.

## After the Game

Everyone in the game squad gets a morale boost and has their **games** opinion satisfied - pirates want to play, and sitting on the bench counts. Experience toward [training](Pirates-and-traits#training) and reputation only come with minutes on the court. The flip side: crew members left out of the squad entirely (beyond the 7 who travel to the game) lose a bit of [satisfaction](Pirates-and-traits#opinions-and-satisfaction) each time. Playing a game also scouts the opposing crew a little.

## Special Traits in Games

See [Pirates and traits](Pirates-and-traits) for full details.

- **Killer**: Reputation bonus to brawl attacks, more likely to be in brawls
- **Showpirate**: More likely to dunk, increases game attendance
- **Relentless**: Can't be exhausted by playing (tiredness caps at 80%)
- **Spugna**: Gets drunk 10 times slower, so bench drinking is far less likely to leave them wasted or to stir up brawls

## Tips

- Games pay the bills. If your daily [salaries](Pirates-and-traits#salaries) are outrunning your treasury, the answer is usually "play more games, on busier planets"
- More than 5 pirates means bench players who can sub in - this matters in long or tiring games
- Match your tactic to your roster: Shooters if you have Long Range specialists, Big Pirates if your crew is strong and tall
- Balanced is the safest default - it's the gentlest on stamina
- Arrembaggio can win games through brawling but will exhaust your crew fast
- Keep morale high before games (Rum helps) - morale sets the floor on player performance
- Assign [crew roles](Crew-roles) before games: your Captain's Reputation bonus boosts momentum during the game, and the Doctor's Recovery bonus gets your pirates back on their feet faster between games
