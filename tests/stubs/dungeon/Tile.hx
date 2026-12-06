package dungeon;

class Tile {
	var mNPCGameObjects = new collections.Set();

	@:isVar public var NPCGameObjects(get, never):collections.Set;

	public function new(actors:Array<Dynamic>) {
		mNPCGameObjects.items = actors;
	}

	public function get_NPCGameObjects():collections.Set
		return mNPCGameObjects;
}
