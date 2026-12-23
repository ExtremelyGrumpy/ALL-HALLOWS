on(release){
   _root.ar_player[_root.pmon] -= _root.gbl_ar_defenses[number][1];
   if(number < _root.pdar - _root.pd0)
   {
      _root.ar_player[_root.pd0 + number] = _root.gbl_ar_defenses[number][2];
      if(_root.gbl_sound_music == 1)
      {
         _root.upkeep.gotoAndPlay("defense_buy");
      }
   }
   else if(_root.ar_player[_root.pd0 + number] == -1)
   {
      _root.ar_player[_root.pd0 + number] = 1;
   }
   else
   {
      _root.ar_player[_root.pd0 + number] += 1;
   }
   _root.display_costs();
   _root.update_weapon_buttons();
   _root.update_defense_buttons();
   _root.set_tally_values();
}
