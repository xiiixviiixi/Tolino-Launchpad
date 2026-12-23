# 2048 module

An offline, E-Ink-optimized 2048 puzzle inside Tolino Launchpad. It opens from the
**2048** tile in the Apps page and runs as `Game2048Activity` inside the launcher
process. No extra APK, no network.

## Files

| Path | Purpose |
| :--- | :--- |
| `game2048_src/src/de/telekom/epub/ui/game2048/Game2048Activity.java` | Screen wiring, swipe input, Undo/New Game, win and game-over modals, 15-move GC16 refresh, persistence. |
| `game2048_src/src/de/telekom/epub/ui/game2048/Game2048Engine.java` | Pure 4x4 rules: slide, single merge per tile, score, 2/4 spawn, game-over check, validation. |
| `game2048_src/src/de/telekom/epub/ui/game2048/Game2048Store.java` | SharedPreferences `tolino_game2048`: board, score, previousBoard/previousScore, bestScore, hasWon, beatBest, moves. |
| `game2048_src/src/de/telekom/epub/ui/game2048/Game2048BoardView.java` | Custom Canvas board: 2px grid, empty 1px cells, white/hatch/black/inner-ring tile styles, dynamic bold font. |
| `game2048_src/src/de/telekom/epub/ui/game2048/Game2048Ui.java` | Dynamic resource lookup, crisp text, instant press inversion. |
| `game2048_src/src/de/telekom/epub/ui/game2048/Game2048Eink.java` | Reflection call to stock `ScreenHelper.refreshPartial` for a full GC16 refresh. |
| `game2048_src/src/de/telekom/epub/ui/game2048/Game2048Header.java` | Binds the shared header (`chess_header.xml`): back, title `2048`, clock, light, Wi-Fi, battery. |
| `game2048_src/build.sh` | Compiles `game2048_src` with `javac -encoding UTF-8`, `d8`, `baksmali`, copies Smali to `tolino_src/smali_classes2/de/telekom/epub/ui/game2048/`. |
| `tolino_src/res/layout/activity_game2048.xml` | Header include, SCORE/BEST boxes, centered square board, Undo/New Game, win and game-over modals. |
| `tolino_src/res/drawable/game2048_*.xml` | Box, button, primary button, dialog card, badge and icon-pressed drawables. |
| `tolino_src/res/color/game2048_*.xml` | Button text selectors. |
| `tolino_src/res/drawable-nodpi/ic_game2048_launchpad.png` | Apps page 2048 icon (128px, monochrome 2x2 tile mark). |

## Integration

1. Build the 2048 Smali after any Java change:
   ```bash
   bash game2048_src/build.sh
   ```
   It prints `GAME2048_JAVA_OK`.
2. `tolino_src/AndroidManifest.xml` declares `Game2048Activity` (`portrait`, `singleTop`,
   label `2048`, theme `Theme.WhiteBackgroundNoStatus`). It is not exported.
3. `AppsCardView.collectApps` (in `news_src`) adds the **2048** tile after Chess:
   label `2048`, subtitle `Offline E-Ink Puzzle`, icon `ic_game2048_launchpad`,
   action `Game2048Activity`. Rebuild with `bash news_src/build.sh`.
4. Build, sign and install as usual: `bash _deploy.sh` (run `bash _setup.sh` only for a first install with no backup).

## Behaviour

- Palette: pure `#FFFFFF` paper, `#000000` ink, no gradients, no animations. Score boxes,
  buttons and modal cards use 2px black borders with 3px/4px hard offset shadows.
- Header reuses `@layout/chess_header`; the hidden centered status label is shown as title
  `2048`. Back arrow returns to the Apps page.
- Score row: compact `SCORE` and `BEST` boxes side by side.
- Board: centered square (`min(width, height)`), fills the main viewport. Tiles:
  - Empty: white with 1px light border.
  - 2, 4, 8: white, 2px black border, bold black text.
  - 16, 32, 64: white with light diagonal hatch, 2px black border, bold black text.
  - 128, 256, 512: solid black, bold white text.
  - 1024, 2048+: solid black with a thick inner white ring, bold white text.
  - Text size shrinks to fit 4- and 5-digit values.
- Input: swipes on the board only (`ACTION_DOWN` / `ACTION_UP`, threshold at least 40dp
  and 2x touch slop). No arrow buttons and no hint text.
- Bottom row: equal `Undo` (restores previous board and score, one step) and `New Game`.
- Win modal on first reaching 2048: `You Win!`, score, `Keep Playing`, `New Game`.
- Game-over modal when no moves remain: `Game Over`, score, `NEW BEST <score>` badge when
  the run beat the old best, and `Play Again`.
- E-Ink control: full-screen GC16 refresh (`FULL_REFRESH`) every 15 valid moves, on game
  over, and when a modal opens. Logs use tag `TOLINO_2048`.
- Persistence: SharedPreferences `tolino_game2048` stores board, score, previous board/score,
  best score, win flag, beat-best flag and move counter. The game resumes on reopen.
