on(release){
   saved_game_obj = SharedObject.getLocal("all_hallows_eve_save_game");
   saved_game_obj.data.gbl_level = _root.gbl_level;
   saved_game_obj.data.opt_difficulty = _root.opt_difficulty;
   saved_game_obj.data.ar_player = _root.ar_player;
   item_description = "Your game has been saved.";
}
