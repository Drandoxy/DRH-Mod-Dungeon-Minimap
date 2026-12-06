package distributedObjects;

/** Same typed members as the game's NPCGameObject (DRH 20) that the minimap reads. */
class NPCGameObject {
	@:isVar public var type(get, set):UInt;
	@:isVar public var triggerState(get, set):Bool;
	@:isVar public var gmNpc(get, never):gameMasterDictionary.GMNpc;
	@:isVar public var isAttackable(get, never):Bool;

	var mType:UInt;
	var mTrigger:Bool;
	var mGmNpc:gameMasterDictionary.GMNpc;

	public function new(type:UInt, trigger:Bool, gm:gameMasterDictionary.GMNpc) {
		mType = type;
		mTrigger = trigger;
		mGmNpc = gm;
	}

	function get_type():UInt
		return mType;

	function set_type(v:UInt):UInt
		return mType = v;

	public function get_triggerState():Bool
		return mTrigger;

	function set_triggerState(v:Bool):Bool
		return mTrigger = v;

	public function get_gmNpc():gameMasterDictionary.GMNpc
		return mGmNpc;

	public function get_isAttackable():Bool
		return mGmNpc != null && mGmNpc.IsAttackable && mTrigger;
}
