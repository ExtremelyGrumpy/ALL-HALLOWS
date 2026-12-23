on(release){
   if(_root.ar_player[_root.pwp1 + (_root.weapon_fired - 1) * 2] < 7)
   {
      _root.gbl_suicide = 1;
      _root.gbl_game_over = 1;
   }
}
