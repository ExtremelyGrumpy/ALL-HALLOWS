on(release){
   saved_game_obj = SharedObject.getLocal("all_hallows_eve_save_game");
   if(saved_game_obj.data.level != "undefined")
   {
      _root.saved_gbl_level = saved_game_obj.data.gbl_level;
      _root.saved_opt_difficulty = saved_game_obj.data.opt_difficulty;
      _root.saved_ar_player = saved_game_obj.data.ar_player;
      ar_temp = Array("","Easy","Normal","Hard");
      _root.game_loaded_desc = "Game loaded successfully!\nThe next assault will be #" + (_root.saved_gbl_level + 1) + "\nGame difficulty: " + ar_temp[_root.saved_opt_difficulty];
      _root.saved_game_loaded_flag = 1;
      nextFrame();
   }
   else
   {
      _root.game_loaded_desc = "No saved game found.";
   }
}
