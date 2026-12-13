Rebels in the sky is an offline-first game: your crew and your galaxy live on your computer, and everything works with no connection. When you are online, the game also joins a P2P network of other players, and their crews show up in your galaxy next to the local ones.

## Getting connected

There is nothing to set up. The game connects to the network when it starts, and your crew is shared with the other players that are online.

| Option | Effect |
|--------|--------|
| `-l` | Start with networking disabled |
| `-p <port>` | Use a different network port (the default is 37202) |
| `-s <ip>` | Connect through a different seed node |
| `-f` | Don't generate the local computer-controlled crews, for a galaxy of real players only |

You can also try the game without installing it, with `ssh frittura.org`.

## The Swarm panel

The Swarm panel is your window on the network. It lists the peers you are connected to and has four views, cycled with `Tab`:

| View | Shows |
|------|-------|
| Chat | The chat of the network. Just type and press `Enter` to send a message to everybody |
| Requests | The challenges and the trade offers you sent and received, with the buttons to accept or decline them |
| Log | What is happening on the network |
| Ranking | The top 10 crews by Elo, which goes up and down with the results of the games against other players, and the top 20 pirates by reputation |

The crews of the other players are listed in the Crews panel (its **From swarm** view shows only them), their pirates in the Pirates panel, and their asteroids in the Galaxy panel. Network crews are shown in a different colour from the local ones.

## What you can do with other players

| Activity | What it takes |
|----------|---------------|
| [Games](Games#starting-a-game) | Both crews on the same planet with at least 5 pirates. Challenge from the Crews panel (`C`), and the other player accepts from the Requests view |
| [Trading pirates](Pirates-and-traits#trading-pirates) | Both crews on the same planet. Propose from the Pirates panel (`P`), and the other player accepts from the Requests view |
| [Space adventures together](Space-adventures#flying-with-another-crew) | Both crews on the same planet. One starts an open adventure, the other joins it from the launch popup |
| [Space Coves](Space-Cove) | Build one to open your asteroid to visitors, or travel to the coves of other crews |
| [Tournaments](Tournaments) | A crew with a Stadium in its cove organizes, the others register at that cove |

Almost everything needs the two crews to be **on the same planet**, so playing together starts with agreeing in the chat on where to meet. Crews from different star systems can't fly to each other (see [Galaxy](Galaxy#travelling)): for them the meeting point is a Space Cove whose owner allows external teleports, or the other side of a lucky portal.

## Game versions

The games you play with another crew are simulated on both computers, and both must get the same result. For this reason the two players need compatible versions of the game:

| Activity | Versions must match on |
|----------|------------------------|
| Challenges and games | Major and minor number (any v1.9.x with any other v1.9.x) |
| Space adventures together | Major and minor number |
| Tournaments | The exact version. Tournaments organized on a different version are not shown at all |

If you can't challenge someone or you don't see a tournament everybody is talking about, check that you are on the latest release.

## Being online at the right time

- A challenge or a trade offer needs the other player to be online to answer it, unless they turned on automatic acceptance of [network challenges](Games#starting-a-game);
- A shared space adventure runs on the host's computer in real time, so both players are there from start to finish. If the connection drops for more than 5 seconds, the guest is sent home with its cargo;
- For a tournament, both the organizer and the registered crews must be online at the moment registrations close. See [Tournaments](Tournaments#registering-and-getting-a-spot).

## Tips

- Say hello in the chat. It is the easiest way to find someone to play with and to agree on a planet;
- A [Teleportation Pad](Asteroids#teleportation-pad) network makes it much easier to show up where the others are;
- If you own a Space Cove and want visitors, tick **Allow external teleport** in its Teleportation Pad panel, so other crews can reach you without a long flight.
