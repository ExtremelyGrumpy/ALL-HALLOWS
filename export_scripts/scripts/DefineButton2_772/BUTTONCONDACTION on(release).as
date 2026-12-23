on(release){
   if(_root.ar_player[_root.pmon] >= _root.repair_cost(number))
   {
      _root.ar_player[_root.pmon] -= _root.repair_cost(number);
      _root.ar_player[_root.pd0 + number] = _root.gbl_ar_defenses[number][2];
   }
   else
   {
      repair_percent = _root.ar_player[_root.pmon] / _root.repair_cost(number);
      _root.ar_player[_root.pmon] = 0;
      _root.ar_player[_root.pd0 + number] += _root.repair_cost(number) * repair_percent;
   }
   if(_root.gbl_sound_music == 1)
   {
      _root.upkeep.gotoAndPlay("defense_repair");
   }
   _root.display_costs();
   _root.update_weapon_buttons();
   _root.update_defense_buttons();
   _root.set_tally_values();
}
