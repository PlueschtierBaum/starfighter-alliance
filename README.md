# Starfighter Alliance

A 2D endless flight game built with **Godot 4.3 (.NET)** as my individual project in the software engineering course (Softwaregrundprojekt) at Ulm University, winter semester 2024/25.

You fly a starship through an asteroid belt and try to survive as many waves of meteorites and satellites as possible.

![Gameplay](docs/screenshots/3-gameplay.png)

| Start screen | Ship selection |
|---|---|
| ![Start screen](docs/screenshots/1-startbildschirm.png) | ![Ship selection](docs/screenshots/2-schiffsauswahl.png) |
| **Upgrade shop** | **Game over** |
| ![Upgrade shop](docs/screenshots/4-upgrade-shop.png) | ![Game over](docs/screenshots/5-game-over.png) |

## Features

- **Three starships** with different stats for lives, speed, damage and fire rate
- **Endless waves** of meteorites and satellites that get faster and denser over time
- **Upgrade shop:** spend points earned in-game on speed, damage or fire rate
- **Ship colours from a server:** a C# component requests a random colour via WebSocket, with a 5-second timeout and an offline fallback
- **High scores** stored in a local SQLite database
- **Load configuration** from a JSON file
- Custom shaders for the animated backgrounds, sound effects and music

Controls: `WASD` or arrow keys to move, `Space` to shoot, `Esc` to pause, `P` for the shop.

## Tech stack

- Godot 4.3 .NET (GDScript + C# on .NET 8)
- [Websocket.Client](https://github.com/Marfusios/websocket-client) and Newtonsoft.Json for the server connection
- [godot-sqlite](https://github.com/2shady4u/godot-sqlite) for high scores
- [gdUnit4](https://github.com/MikeSchulze/gdUnit4) for unit tests (`test/`)

## Running it

1. Install [Godot 4.3 .NET](https://godotengine.org/download/archive/4.3-stable/) and the .NET 8 SDK.
2. The native godot-sqlite libraries are not part of this repository. Download the godot-sqlite release matching v4.4 and copy its `addons/godot-sqlite/bin/` folder into `addons/godot-sqlite/`. Without it the game runs, but high scores are not saved.
3. Open `project.godot` in Godot, build the C# project and press Play.

## Design documents

The project started with a requirements specification. The UML diagrams from it (class diagram plus diagrams for game states, ship behaviour, shooting and wave generation) are in [`docs/uml/`](docs/uml/).

## Assets and licensing

Sound effects are third-party assets under CC0 or the Pixabay Content License; the menu music is by [Oblidi VM Music](http://oblidivmmusic.blogspot.com/) (CC BY 3.0).

This is a non-commercial student project. The starship names and designs are a fan reference to Star Wars; Star Wars and all related names are trademarks of Lucasfilm Ltd. This project is not affiliated with or endorsed by Lucasfilm or Disney.

ChatGPT was used as an assistant during implementation and while writing the specification.
