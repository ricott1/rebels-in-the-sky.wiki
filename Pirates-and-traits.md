Pirates are the core of your crew. They come from different populations across the galaxy, each with unique lifespans. Some pirates are born with special traits that give them powerful abilities.

## Populations

The galaxy is home to seven populations. Each has a different lifespan, which affects how long a pirate stays in their prime and how much you can get out of them before they retire.

| Population | | Age Range | Best Skills |
|-----------|---|-----------|-------------|
| Human | ![Human](images/human.png) | 16-65 | Balanced, regional height variations |
| Yardalaim | ![Yardalaim](images/yardalaim.png) | 35-120 | Strength, Brawl |
| Polpett | ![Polpett](images/polpett.png) | 14-41 | Aggression, Steal |
| Juppa | ![Juppa](images/juppa.png) | 50-110 | Long Range |
| Galdari | ![Galdari](images/galdari.png) | 80-220 | Vision, Charisma, Steal |
| Pupparoll | ![Pupparoll](images/pupparoll.png) | 6-45 | Vertical, Rebounds, Brawl |
| Octopulp | ![Octopulp](images/octopulp.png) | 3-18 | Close Range, Steal, Brawl |

A pirate's age affects their hiring cost: younger pirates (relative to their population's lifespan) are more expensive because you'll get more years out of them. Pirates hit peak performance about 70% of the way through their age range (around 50 for a Human, 13 for an Octopulp).

Pirates get one year older every 10 real days. Once a pirate is in the last few percent of their age range they can retire at any moment, and a pirate past their maximum age can no longer be hired.

## Special Traits

Some pirates are born with a special trait. These are rare, make the pirate more valuable, and synergize with specific [crew roles](Crew-roles).

### Killer
A natural brawler. Killers are better at fighting during games based on their reputation. They also boost the team's Weapons bonus by 25%, making them a great pick for Engineer.

### Relentless
Never gets fully exhausted. A Relentless pirate's tiredness caps out at 80% instead of 100%, meaning they can keep going when others need rest. The only thing that can still knock them out is Rum: getting [wasted](#drinking-and-drunkenness) ignores the cap. They boost the team's Tiredness Recovery bonus by 25%, synergizing well with the Doctor role.

### Showpirate
A crowd favorite. Showpirates attract bigger audiences to games based on their personal reputation, and they're more likely to dunk. They boost the team's Reputation bonus by 25%, making them a natural fit for Captain.

### Spugna

<img src="images/portal.gif" alt="Portal" width="56" />

A legendary drinker. A Spugna gets drunk ten times more slowly than any other pirate, so they can keep drinking for the morale boost with very little risk of passing out, and when they do get wasted they are back on their feet in half the time. It is said that a drunk Spugna pilot could bring you somewhere unexpected...

### Crumiro
The legendary trait of the Emperor's crew. Crumiros have a floor on their morale (it won't drop below 15%) and their tiredness caps at 85%. They work for free and never get fed up enough to leave. However, they cannot be trained and their reputation is fixed at 0. You won't find these in the wild.

## Hiring Pirates

Free pirates can be found on planets and hired from the Pirates panel (`H`). The panel has four views, cycled with `Tab`:

| View | Shows |
|------|-------|
| All | Every pirate you know of |
| Free pirates | Every pirate without a crew, anywhere in the galaxy |
| Open for trade | Pirates of the other crews on your planet, which you can [trade](#trading-pirates) for |
| Own team | Your own crew |

Since v1.9.0 the Free pirates view lists the free agents of the whole galaxy, not just the ones on your planet, so you can find a pirate first and then go and get them. The only ones left out are those sitting in another crew's [Space Cove](Space-Cove) tavern, which only that crew can hire.

To hire a pirate your crew has to be on the same planet, with a free spot on the [spaceship](Spaceships) and enough Satoshi. The hiring cost depends on:
- The pirate's average skill level (this dominates everything else)
- How good their best court positions are - a specialist who fits somewhere is worth more than a generalist who fits nowhere
- Their age relative to their population's lifespan (younger costs more, past their peak costs less). The premium for youth is bigger the higher the pirate's potential
- Their reputation, and whether they have a special trait (special-trait pirates cost more, scaled by their reputation)

Your team's reputation doesn't affect hiring costs. A newly hired pirate starts out reasonably happy with the crew and with at least 50% morale, and their whole card is revealed at once. They join as a Mozzo.

You can't hire while your crew is playing a game, travelling, or exploring. You can't fire a pirate (`F`) while the crew is playing a game, confirmed in a tournament, or away from a planet.

## Trading pirates

You can swap one of your pirates for a pirate of another crew, one for one, as long as both crews are on the same planet and neither is playing a game or is in a tournament. In the Pirates panel:

1. Select the pirate you want from the other crew and lock their card with `L`;
2. Select the pirate of yours that you offer in exchange;
3. Press `P` to propose the trade.

A local crew answers on the spot: it accepts if your pirate is worth at least as much as theirs (going by hiring cost), and refuses otherwise. An offer to a network crew is sent to the other player, who can accept or decline it from the Requests view of the Swarm panel. That is also where the offers you receive show up. See [Playing online](Playing-online).

## Scouting

You don't automatically see everything about a pirate outside your own crew. Their card is partly hidden until you've **scouted** them, and each pirate has their own scouting level that rises the more you learn about them.

A pirate's overall star rating and their reputation are always visible. Hidden until scouted are:

- **Individual skill values**, which show as `--`. They are revealed a few at a time, in an order that's random but fixed per pirate, until the whole card is exposed;
- **Court position fitness**, revealed best-position-first: you learn where a pirate shines before you learn where they're useless;
- **Special traits**, which stay hidden until the pirate is about half scouted.

**Potential** is never shown for other pirates: you only see it, as a star rating, on the cards of your own crew.

The pirates you start with and the ones you hire are fully scouted: hiring a pirate reveals everything about them at once. For everyone else, scouting builds up in a few ways:

- **Reputation**: well-known pirates start out more scouted, so a famous free agent already shows more than an unknown one;
- **Playing games**: every game against a team scouts that team's pirates a little, at a rate set by your Pilot's [Scouting bonus](Crew-roles#pilot) - a better Pilot learns opponents faster;
- Pirates you meet over the P2P network keep the highest scouting level you've reached for them.

## Salaries

Every pirate in your crew is paid once a day out of your treasury, and the info subpanel shows the daily total (in red if you can't cover it). A pirate's salary scales with what they'd cost to hire, their average skill, their reputation, and how much they [care about gold](#opinions-and-satisfaction) - a greedy star is the most expensive thing you can own.

If your balance doesn't cover the bill, the game takes whatever you have and every unpaid pirate loses satisfaction, in proportion to how much of the payroll you missed. Keep playing games: gate receipts are what pays the crew. [Crumiros](#crumiro) work for free.

## Opinions and satisfaction

Every pirate is born with a few strong opinions (up to four) about the galaxy: **space**, **drinking**, **games**, **gold**, and the various [populations](#populations) - Galdari in particular tend to look down on everyone else, humans included. The cards of your own pirates list what they like and dislike, and how strongly.

Doing something a pirate cares about "satisfies" that opinion and makes them happier with the crew:

- Playing a game satisfies **games**;
- Drinking Rum satisfies **drinking**;
- Getting a Kg of Gold (`g` from the pirate's card, costs 1 Gold) satisfies **gold**, and so does getting paid on time;
- Finishing an exploration or a trip between planets satisfies **space**, and so does coming back from a [space adventure](Space-adventures) with a new asteroid. Teleporting doesn't count, and neither does an adventure that finds nothing.

Repeating the same thing twice in a row does little: an opinion only pays out in full once it hasn't been touched for about a day. The more a pirate likes something, the more it pays, and one who merely dislikes it still gets a little out of it. Only a pirate who truly *hates* something gets unhappier when you make them do it - dragging that kind of homebody on trip after trip is not a favour.

Population opinions work differently: they don't get satisfied, they just colour how pirates treat each other. On the court, a pirate passes more often to teammates from a population they like, and less often to the ones they don't.

**Satisfaction** is the pirate's overall opinion of your crew, shown on their card ("content with the crew", "fed up with the crew", ...). It matters a lot:

- It **caps the morale that counts in games**: a pirate's performance floor uses their morale or their satisfaction plus half their Charisma, whichever is lower, so an unhappy pirate can drink all the Rum in the galaxy and still play flat. It also cushions morale losses;
- It drifts slowly downward every day, and drops faster when a pirate sits out a game, when their morale hits zero, or when salaries go unpaid;
- Below a low threshold (20% satisfaction), a pirate can **quit your crew** at any moment, and the chance grows the unhappier they are. It is not a slow risk: a pirate left that unhappy is almost sure to be gone within a day. They won't walk out while the crew is travelling, playing a game, or in a tournament.

Firing a pirate leaves a grudge: they remember how they felt about your crew, minus a hefty malus. Pirates remember their old crews in general, so a pirate you rehire picks up roughly where you left off (plus a small honeymoon bonus).

## Training

Pirates train by playing. Each one has their own training focus, set from the Training column of the roster table (or with `T` on the selected pirate), which steers where the experience goes:
- **Athletics**: Quickness, Vertical, Strength, Stamina
- **Offense**: Brawl, Close Range, Medium Range, Long Range
- **Defense**: Steal, Block, Perimeter, Interior
- **Technical**: Passing, Handling, Post Moves, Rebounds
- **Mental**: Vision, Aggression, Intuition, Charisma
- **A court position**: builds that position's fitness faster, and spreads the skill training according to what the position needs
- **General**: no focus, everything trains at the normal rate

A focus is a trade-off: the skills in focus train about one and a half times as fast, and all the others train about a quarter slower.

Training speed is affected by the [Doctor's Training bonus](Crew-roles#doctor), and by how far the pirate still is from their potential. Gains are applied once a day with a bit of randomness on top, so two identical days won't give identical results, and a skill can't grow by more than 0.3 points a day. [Tournament](Tournaments) games train less than half as much as regular ones. Skills also decay slightly every day, faster for old pirates, so a crew that never plays slowly rots.

## Drinking and drunkenness

Pirates can drink rum to keep their spirits up. From a pirate's panel, the **Drink** action (`D`) downs one liter of [Rum](Resources-and-trading) for a big morale boost, but it also raises that pirate's **drunkenness**.

The drunker a pirate is, the higher the chance the next drink leaves them **wasted**: their tiredness shoots straight to maximum and they pass out drunk. They recover no tiredness while drunk, so they stay knocked out until they sober up, after which their tiredness wears off as usual. Sobering up from wasted takes about 10 hours, less with a good [Doctor](Crew-roles#doctor), whose Recovery bonus speeds it up. High Stamina pirates hold their liquor better and get wasted less often. Drunkenness otherwise wears off slowly over time. Neither drunkenness nor tiredness wears off while the crew is in a game or in a tournament.

Drunkenness matters in games too: drunk pirates on the court raise the chance of a [brawl](Games#brawls) breaking out, so a tipsy lineup is a rowdy one.

Pirates also drink on their own, without asking you. While the crew is idle (not in a game or a tournament), someone will occasionally raid the Rum stock, and the pirates who love drinking are the likeliest culprits.

The same happens during games: your team's [in-game drinking](Games#in-game-drinking-r) setting controls how much rum the crew brings to a match and how readily benched pirates take a swig, with low-morale pirates and heavy drinkers going first. The usual wasted risk applies, so a pirate can drink themselves out of the rest of the game.

The [Spugna](#spugna) trait is the exception. Spugnas get drunk ten times more slowly, sober up from wasted in half the time, and a Spugna **Pilot** who gets wasted while travelling or exploring can open a portal to a random planet.
