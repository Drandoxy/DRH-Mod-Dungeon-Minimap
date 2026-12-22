package mods.dungeon_minimap;

import mods.api.Context;

/** Panel layout is UI state, stored separately from gameplay settings. */
class PanelPlacement {
	public static inline final DEFAULT_MAP_WIDTH = 180.;
	public static inline final DEFAULT_MAP_HEIGHT = 180.;

	public var enabled = true;
	public var hasPosition = false;
	public var left = 0.;
	public var top = 0.;
	public var scale = 1.;
	public var zoom = 1.;
	public var mapWidth = DEFAULT_MAP_WIDTH;
	public var mapHeight = DEFAULT_MAP_HEIGHT;
	public var aspectLocked = true;

	/** Only the map and its border, without header and footer. Kept by the mod's setting, not in the layout file. */
	public var clean = false;

	var path:String;
	var ctx:Context;

	public function new() {}

	public function load(context:Context, name:String):Void {
		ctx = context;
		path = context.data + "/" + name + "_layout.json";
		try {
			if (!sys.FileSystem.exists(path))
				return;
			var data:Dynamic = haxe.Json.parse(sys.io.File.getContent(path));
			left = number(data.left, 0, 0, 100000);
			top = number(data.top, 0, 0, 100000);
			scale = number(data.scale, 1, 0.55, 2.5);
			zoom = number(data.zoom, 1, 1, 3);
			mapWidth = number(data.mapWidth, DEFAULT_MAP_WIDTH, 100, 100000);
			mapHeight = number(data.mapHeight, DEFAULT_MAP_HEIGHT, 70, 100000);
			aspectLocked = data.aspectLocked != false;
			enabled = data.enabled != false;
			hasPosition = data.hasPosition == true;
		} catch (error:Dynamic) {
			context.log("Could not load panel layout: " + Std.string(error));
		}
	}

	static function number(value:Dynamic, fallback:Float, minimum:Float, maximum:Float):Float {
		if (!Std.isOfType(value, Float) && !Std.isOfType(value, Int))
			return fallback;
		var n:Float = value;
		if (!Math.isFinite(n))
			return fallback;
		return Math.max(minimum, Math.min(maximum, n));
	}

	public function resetGeometry():Bool {
		hasPosition = false;
		left = 0;
		top = 0;
		scale = 1;
		mapWidth = DEFAULT_MAP_WIDTH;
		mapHeight = DEFAULT_MAP_HEIGHT;
		return save();
	}

	/** Changes the look and moves the panel's corner by (dx, dy), so the map itself stays where it was. */
	public function setClean(on:Bool, dx:Float, dy:Float):Void {
		if (clean == on)
			return;
		clean = on;
		if (!hasPosition)
			return;
		var side = on ? 1 : -1;
		left = Math.max(0, left + side * dx * scale);
		top = Math.max(0, top + side * dy * scale);
		save();
	}

	public function save():Bool {
		if (path == null)
			return false;
		try {
			sys.io.File.saveContent(path, haxe.Json.stringify({
				enabled: enabled,
				hasPosition: hasPosition,
				left: left,
				top: top,
				scale: scale,
				zoom: zoom,
				mapWidth: mapWidth,
				mapHeight: mapHeight,
				aspectLocked: aspectLocked
			}));
			return true;
		} catch (error:Dynamic) {
			ctx.log("Could not save panel layout: " + Std.string(error));
			return false;
		}
	}
}
