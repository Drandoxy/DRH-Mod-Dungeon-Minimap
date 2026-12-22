# Dungeon Minimap

<!-- drh:show -->
A zoomable map with dungeon-specific palettes, walls, purple breakable-wall markers, chests, and party portraits. The footer shows gold and XP collected during the run.

Use the **mouse wheel** over the map (up zooms in, down zooms out) or **- / +** to zoom. At higher zoom, the map follows you. Drag inside the map to look around, or drag the header to move the panel. Drag a bottom corner to resize. Click the lock beside the zoom buttons to resize width and height independently. At 1x zoom, the whole floor fits the panel without stretching. The mod remembers your layout, zoom, and lock setting. Use **Reset minimap size and location** in Settings to restore the default panel size and position.

Turn on **Clean HUD** in Settings to show only the map and its border. Drag its top edge to move it and a bottom corner to resize it.

Click the **castle button** to show full gate type codes below the gold and XP counters. Green means gate details are enabled. For a color report, include the map, these details, and the gate in the game in your screenshot. Details show the exact tile ID, assigned mode, map color, full exit gate code/name, and trigger/breakable state, without listing unrelated props. Click again to hide them.

Exit colors follow Xk's Minimap: orange for a trigger, purple for enemy kills, cyan for a breakable blocker, green for open, red for closed, and grey for unknown. When a far gate has not loaded yet, its exit shows the color its room layout predicts, striped with grey, until the gate itself arrives.

Press **Ctrl + Shift + M** to turn the map on or off. You can rebind it in Settings -> Controls. Turning it off releases the map graphics and stops updates. The mod remembers whether it was on.

Based on [Xk's Minimap](https://github.com/Xkaka505/DRH-Mod-Minimap). Use one minimap mod at a time. This mod can run alongside [Party DPS Meter](https://github.com/Drandoxy/DRH-Mod-Party-DPS-Meter), which uses the same player colors.
<!-- /drh:show -->

## Preview

![Dungeon minimap](docs/images/knight-fortress.png)

### Zoomed view

![Zoomed minimap](docs/images/zoomed.png)

*Knight Fortress (zoomed in)*

### Hidden wall marker

![A cracked wall in the dungeon and its purple minimap marker](docs/images/hidden-wall.png)

*Breakable walls are marked with a purple crack on the minimap.*

### Map themes

One screenshot per palette, ordered by first appearance in the campaign.

<table>
  <tr>
    <td align="center" width="25%"><img src="docs/images/knight-fortress.png" alt="Knight Fortress / Arena minimap" width="180"><br><sub>Knight Fortress / Arena</sub></td>
    <td align="center" width="25%"><img src="docs/images/icewater-cavern.png" alt="Caverns / Icewater Caverns minimap" width="180"><br><sub>Caverns / Icewater Caverns</sub></td>
    <td align="center" width="25%"><img src="docs/images/barrows.png" alt="Dark Barrows / Barrows minimap" width="180"><br><sub>Dark Barrows / Barrows</sub></td>
    <td align="center" width="25%"><img src="docs/images/jungle.png" alt="Twisted Jungle / Jungle minimap" width="180"><br><sub>Twisted Jungle / Jungle</sub></td>
  </tr>
  <tr>
    <td align="center" width="25%"><img src="docs/images/prison.png" alt="Prisoner's Keep / Prison minimap" width="180"><br><sub>Prisoner's Keep / Prison</sub></td>
    <td align="center" width="25%"><img src="docs/images/battleheim.png" alt="Battleheim minimap" width="180"><br><sub>Battleheim</sub></td>
    <td align="center" width="25%"><img src="docs/images/dino-park.png" alt="Cretaceous Park / Dino Park minimap" width="180"><br><sub>Cretaceous Park / Dino Park</sub></td>
    <td align="center" width="25%"><img src="docs/images/frostgaard.png" alt="Frostgaard / Norse Nightmare minimap" width="180"><br><sub>Frostgaard / Norse Nightmare</sub></td>
  </tr>
  <tr>
    <td align="center" width="25%"><img src="docs/images/ruins.png" alt="The Lost Ruins / Ruins minimap" width="180"><br><sub>The Lost Ruins / Ruins</sub></td>
    <td width="25%"></td>
    <td width="25%"></td>
    <td width="25%"></td>
  </tr>
</table>

Requires DRH 18 to 21 and Mod API 1.4.0 or a compatible later 1.x version. [GPLv3](LICENSE).

Footer button icons are from [Lucide](https://lucide.dev), with their license included in `Resources/lucide-LICENSE.txt`.


Gate details remain available in the map controls. Automatic gate log collection is not included.
