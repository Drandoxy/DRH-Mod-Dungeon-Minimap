package gameMasterDictionary;

class GMNpc {
	public var Constant:String;
	public var IsAttackable:Bool = false;

	public function new(constant:String, attackable:Bool) {
		Constant = constant;
		IsAttackable = attackable;
	}
}
