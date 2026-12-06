import distributedObjects.NPCGameObject;
import dungeon.Tile;
import gameMasterDictionary.GMNpc;
import mods.dungeon_minimap.GateColors;

/** Run with src copied as mods/dungeon_minimap/: haxe -cp <copy> -cp tests/stubs -cp tests -main GateChecks --interp */
class GateChecks {
	static function main() {
		var smash = new NPCGameObject(2000201, true, new GMNpc("CASTLE_ARENA_GATE_B", true));
		if (GateColors.forTile(new Tile([smash]), "PLATE_KILLS_TRAP") != 0x2EC4D6)
			throw "mixed mode overrode smashable gate";
		smash.triggerState = false;
		if (GateColors.forTile(new Tile([smash]), "PLATE_KILLS_TRAP") != 0x3FB950)
			throw "open gate still kill-locked";
		var locked = new NPCGameObject(2000101, true, new GMNpc("CASTLE_ARENA_GATE_A", false));
		if (GateColors.forTile(new Tile([locked]), "KILLS") != 0x9B59D0)
			throw "real combat gate misclassified";
		if (GateColors.forTile(new Tile([locked]), "PLATE") != 0xF0A030)
			throw "plate gate misclassified";
		if (GateColors.forTile(new Tile([locked]), null) != 0xD93636)
			throw "closed gate without a mode is not red";
		var enemy = new NPCGameObject(1214, true, new GMNpc("GOBLIN", true));
		if (GateColors.forTile(new Tile([locked, enemy]), "PLATE_KILLS_TRAP") != 0x9B59D0)
			throw "attackable enemy mistaken for gate";
		if (GateColors.forTile(new Tile([]), "PLATE_KILLS_TRAP") != 0x9B59D0)
			throw "unknown mixed gate claimed open";
		if (GateColors.forTile(new Tile([]), "PLATE") != GateColors.UNKNOWN)
			throw "missing gate actor not unknown";
		var plate = new NPCGameObject(2000301, false, new GMNpc("PLATE", false));
		if (GateColors.forTile(new Tile([plate]), "PLATE_TRAP") != 0xF0A030)
			throw "untriggered trap plate not orange";
		var dino = new NPCGameObject(2000101, true, new GMNpc("JURASSIC_DINO_EXIT_GATE_A", false));
		if (GateColors.resolveMode(new Tile([dino]), "124.1320354772680", "KILLS") != "PLATE")
			throw "dino plate tile not resolved";
		if (GateColors.forTile({}, "PLATE") != GateColors.UNKNOWN)
			throw "non-tile object not unknown";
		var detail = mods.dungeon_minimap.GateDetails.describe("1.2", "KILLS", 0x9B59D0, new Tile([locked, enemy]));
		if (detail.indexOf("2000101 | CASTLE_ARENA_GATE_A") < 0 || detail.indexOf("Triggered: true | Breakable: false") < 0
			|| detail.indexOf("GOBLIN") >= 0)
			throw "gate details wrong: " + detail;
		trace("PASS: 12 gate colour checks through typed tile and NPC members");
	}
}
