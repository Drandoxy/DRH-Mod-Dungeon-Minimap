import mods.dungeon_minimap.GateColors;
class GateChecks {
 static function main() {
  var smash:Dynamic={type:2000201,triggerState:true,isAttackable:true,gmNpc:{Constant:"CASTLE_ARENA_GATE_B",IsAttackable:true}};
  var tile:Dynamic={NPCGameObjects:[smash]};
  if(GateColors.forTile(tile,"PLATE_KILLS_TRAP")!=0x2EC4D6)throw "mixed mode overrode smashable gate";
  Reflect.deleteField(smash,"isAttackable");
  if(GateColors.forTile(tile,"KILLS")!=0x2EC4D6)throw "native getter fallback lost smashable gate";
  smash.triggerState=false;if(GateColors.forTile(tile,"PLATE_KILLS_TRAP")!=0x3FB950)throw "open gate still kill-locked";
  var locked:Dynamic={type:2000101,triggerState:true,isAttackable:false,gmNpc:{Constant:"CASTLE_ARENA_GATE_A",IsAttackable:false}};
  tile.NPCGameObjects=[locked];if(GateColors.forTile(tile,"KILLS")!=0x9B59D0)throw "real combat gate misclassified";
  tile.NPCGameObjects=[locked,{type:1214,triggerState:true,isAttackable:true}];
  if(GateColors.forTile(tile,"PLATE_KILLS_TRAP")!=0x9B59D0)throw "attackable enemy mistaken for gate";
  if(GateColors.forTile({NPCGameObjects:[]},"PLATE_KILLS_TRAP")!=0x9B59D0)throw "unknown mixed gate claimed open";
  trace("PASS: 6 breakable, mixed-condition, unknown and combat-gate regressions");
 }
}
