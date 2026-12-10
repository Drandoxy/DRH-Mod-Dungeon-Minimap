package mods.dungeon_minimap;

import distributedObjects.NPCGameObject;
import dungeon.Tile;

/** Gate lookup and color convention adapted from Xk's Minimap (GPLv3). */
class GateColors {
	static inline final ORANGE = 0xF0A030;
	static inline final PURPLE = 0x9B59D0;
	static inline final CYAN = 0x2EC4D6;
	static inline final GREEN = 0x3FB950;
	static inline final RED = 0xD93636;
	public static inline final UNKNOWN = 0x8A8F98;

	public static function isGateColor(color:Int):Bool {
		return color == ORANGE || color == PURPLE || color == CYAN || color == GREEN || color == RED || color == UNKNOWN;
	}

	/**
	 * The NPCs standing on a tile, read through the game's typed members, not Reflect: on DRH 20 every door showed
	 * the grey "unknown" colour with the reflected reads.
	 */
	public static function actorsOn(tile:Dynamic):Array<NPCGameObject> {
		var entries:Array<NPCGameObject> = [];
		var typed:Tile = Std.downcast(tile, Tile);
		if (typed == null || typed.NPCGameObjects == null)
			return entries;
		var iterator = typed.NPCGameObjects.iterator();
		while (iterator.hasNext()) {
			var raw:Dynamic = iterator.next();
			var npc:NPCGameObject = Std.downcast(raw, NPCGameObject);
			if (npc != null)
				entries.push(npc);
		}
		return entries;
	}

	public static function constantOf(npc:NPCGameObject):Null<String> {
		var gm = npc.gmNpc;
		return gm == null || gm.Constant == null ? null : Std.string(gm.Constant);
	}

	/** This tile ID is shared by Dino (three plates) and Tribal (NPC life trigger). */
	public static function resolveMode(tile:Dynamic, tileId:String, mode:String):String {
		if (tileId != "124.1320354772680" || tile == null)
			return mode;
		for (actor in actorsOn(tile))
			if (constantOf(actor) == "JURASSIC_DINO_EXIT_GATE_A")
				return "PLATE";
		return mode;
	}

	/**
	 * The colour the exit tile's own layout asks for, used while its gate has not reached the game yet (the game
	 * sends far objects only once a hero comes near). The real gate state replaces it as soon as the gate arrives.
	 */
	public static function predicted(mode:String):Int {
		return switch (mode) {
			case "PLATE", "PLATE_TRAP": ORANGE;
			case "KILLS", "PLATE_KILLS", "PLATE_KILLS_TRAP", "BOSS_CLEAR": PURPLE;
			default: UNKNOWN;
		};
	}

	/** Whether any gate-like NPC (gate, door or exit gate type) stands on the tile. */
	public static function hasGate(tile:Dynamic):Bool {
		for (actor in actorsOn(tile)) {
			var type:Int = cast actor.type;
			if (type < 2000000 || type >= 3000000)
				continue;
			var suffix = type % 10000;
			var constant = constantOf(actor);
			if (suffix == 101 || suffix == 201 || suffix == 301 || (constant != null && constant.indexOf("EXIT_GATE") >= 0))
				return true;
		}
		return false;
	}

	public static function forTile(tile:Dynamic, mode:String):Int {
		if (mode == "BOSS_CLEAR")
			return PURPLE;
		if (tile == null || Std.downcast(tile, Tile) == null)
			return UNKNOWN;
		if (mode == "NONE")
			return UNKNOWN;
		var found = false;
		var closed = false;
		var breakable = false;
		// Plate trap tiles: the trap plate's state, used unless the exit itself can be broken already.
		var plate = -1;
		for (actor in actorsOn(tile)) {
			var type:Int = cast actor.type;
			if (type < 2000000 || type >= 3000000)
				continue;
			var suffix = type % 10000;
			var triggered = actor.triggerState;
			if (mode == "PLATE_TRAP" && suffix == 301) {
				plate = triggered ? 1 : 0;
				continue;
			}
			var constant = constantOf(actor);
			var isExit = constant != null && constant.indexOf("EXIT_GATE") >= 0;
			if (suffix != 101 && suffix != 201 && !isExit)
				continue;
			found = true;
			if (!triggered)
				continue;
			closed = true;
			// The native getter is gmNpc.IsAttackable && triggerState.
			if (actor.isAttackable)
				breakable = true;
		}
		if (breakable)
			return CYAN;
		if (plate >= 0)
			return plate == 1 ? GREEN : ORANGE;
		if (closed || mode == "PLATE_TRAP") {
			return switch (mode) {
				case "PLATE", "PLATE_TRAP": ORANGE;
				case "KILLS", "PLATE_KILLS", "PLATE_KILLS_TRAP": PURPLE;
				default: RED;
			};
		}
		if (found)
			return GREEN;
		return mode == "PLATE_KILLS_TRAP" ? PURPLE : UNKNOWN;
	}
}
