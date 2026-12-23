set_tally_values();
if(gbl_level == gbl_level_win - 5 * opt_difficulty)
{
   recall_max_scores();
   gotoAndStop("game_win");
   play();
}
