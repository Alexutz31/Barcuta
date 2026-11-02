# Barcuța game art assets

These PNGs are reusable visual assets for the Flutter UI. Build text, controls, card faces, and interactive layout as Flutter widgets so they stay sharp and accessible.

- `room_background.png` — full-screen overhead room background with wood floor, rug edges, plants, and warm lights. Place it behind the transparent table background.
- `table_oval_felt.png` — top-down oval felt table and wooden rim; transparent outside the table. Use as a scaled layer above the room background and behind player seats and card widgets.
- `home_table_hero.png` — direct crop from the original home-screen artwork containing the complete table scene, players, cards, and surrounding room art. Only the top logo fragment and white space above/below the scene were trimmed; no artwork was recolored or retouched.
- `player_avatars_8.png` — 8-avatar sprite sheet, 4 columns × 2 rows, ordered left to right then top to bottom. Use source-rectangle clipping to render an individual avatar.
- `barcuta_logo.png` — standalone transparent lockup with the boat and BARCUȚA title.
- `boat_emblem.png` — standalone rowboat emblem for places where the title should be separate, such as small boat markers.
- `card_back_blue.png` — blue patterned card back; transparent outside the card silhouette.

The transparent PNGs and all image files are registered through the `assets/images/game/` directory in `pubspec.yaml`.

- `home_table_hero_transparent.png` — oval table-scene cutout with transparent outside area and antialiased edges.
