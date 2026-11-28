package mods.dungeon_minimap;

import mods.api.Context;

/** Errors from optional reads go to the game log, at most three times per place, so a repeating one stays short. */
class ErrorLog {
	static var counts = new Map<String, Int>();

	public static function report(ctx:Context, place:String, error:Dynamic):Void {
		var count = counts.exists(place) ? counts.get(place) + 1 : 1;
		counts.set(place, count);
		if (count <= 3)
			ctx.log(place + " failed: " + Std.string(error) + (count == 3 ? " (further errors here are not logged)" : ""));
	}
}
