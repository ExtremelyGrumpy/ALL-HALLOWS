on(release){
   if(_root.ar_player[_root.pwp1] == number)
   {
      temp = _root.ar_player[_root.pwp2];
      _root.ar_player[_root.pwp2] = number;
      _root.ar_player[_root.pwp1] = temp;
      temp = _root.ar_player[_root.prw2];
      _root.ar_player[_root.prw2] = _root.ar_player[_root.prw1];
      _root.ar_player[_root.prw1] = temp;
      nextFrame();
   }
   else
   {
      _root.ar_player[_root.pwp2] = number;
      _root.ar_player[_root.prw2] = _root.gbl_ar_weapons[_root.ar_player[_root.pwp2]][3];
      nextFrame();
   }
   if(_root.gbl_sound_music == 1)
   {
      _root.upkeep.gotoAndPlay("gun_select");
   }
   _root.item_description = "The " + _root.gbl_ar_weapons[number][0] + " is now your alternate weapon.\nHold down Control or Space to use it instead of your main weapon.";
   _root.display_costs();
   _root.update_weapon_buttons();
   _root.update_defense_buttons();
   _root.set_tally_values();
}
