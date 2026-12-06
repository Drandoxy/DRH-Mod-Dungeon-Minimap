package collections;

/** Same members as the game's collections.Set (DRH 20) that the minimap uses. */
class Set {
	public var items:Array<Dynamic> = [];

	public function new() {}

	public function iterator(cursor:Dynamic = null):IIterator {
		return new ArrayIterator(items);
	}
}

class ArrayIterator implements IIterator {
	var items:Array<Dynamic>;
	var index = 0;

	public function new(items:Array<Dynamic>) {
		this.items = items;
	}

	public function next():Dynamic {
		return items[index++];
	}

	public function hasNext():Bool {
		return index < items.length;
	}
}
