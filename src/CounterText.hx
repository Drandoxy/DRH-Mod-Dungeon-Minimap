package mods.dungeon_minimap;

class CounterText {
	public static function format(amount:Float):String {
		if (!Math.isFinite(amount))
			return "0";
		var magnitude = Math.floor(Math.abs(amount));
		var sign = amount < 0 && magnitude > 0 ? "-" : "";
		if (magnitude < 1000)
			return sign + magnitude;
		var tenths = Math.floor(magnitude / 100);
		var whole = Math.floor(tenths / 10);
		var decimal = Std.int(tenths % 10);
		return sign + whole + (decimal == 0 ? "" : "." + decimal) + "k";
	}
}
