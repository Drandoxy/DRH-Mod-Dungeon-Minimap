package mods.dungeon_minimap;

/** Full raw identifiers for screenshot reports; deliberately independent of color classification. */
class GateDetails {
	public static function describe(tileId:String, mode:String, color:Null<Int>, tile:Dynamic):String {
		var lines = ["Tile: " + tileId,
			"Mode: "
			+ (mode == null ? "UNKNOWN" : mode)
			+ " | Color: "
			+ (color == null ? "UNKNOWN" : "#" + StringTools.hex(color, 6))];
		var seen:Array<String> = [];
		for (actor in GateColors.actorsOn(tile)) {
			var type:Int = cast actor.type;
			var constant = GateColors.constantOf(actor);
			var name = constant == null ? "UNKNOWN" : constant;
			var suffix = type % 10000;
			if (name.indexOf("EXIT_GATE") < 0 && (type < 2000000 || type >= 3000000 || (suffix != 101 && suffix != 201)))
				continue;
			var detail = Std.string(type) + " | " + name;
			if (seen.indexOf(detail) >= 0)
				continue;
			seen.push(detail);
			lines.push(detail);
			lines.push("Triggered: " + actor.triggerState + " | Breakable: " + actor.isAttackable);
		}
		if (seen.length == 0)
			lines.push(mode == "BOSS_CLEAR" ? "Objective: defeat the boss (no exit gate actor)" : "Exit gate: not available yet");
		return lines.join("\n");
	}
}
