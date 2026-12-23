on(release){
   if(_root.gbl_sound_music == 1)
   {
      _root.upkeep.gotoAndPlay("weapon_buy");
   }
   _root.ar_player[_root.pmon] -= _root.gbl_ar_weapons[number][1];
   _root.ar_player[_root.pw0 + number] = _root.gbl_ar_weapons[number][2];
   _root.item_description = "";
   _root.display_costs();
   _root.update_weapon_buttons();
   _root.update_defense_buttons();
   _root.set_tally_values();
}
