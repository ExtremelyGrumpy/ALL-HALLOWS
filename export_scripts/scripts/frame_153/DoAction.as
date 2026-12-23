check_weapons_fired();
reload_weapons();
move_player();
auto_repair();
show_defenses();
show_hud();
if(gbl_level_timer > 0)
{
   gbl_level_timer--;
   create_new_enemy();
}
if(gbl_game_over == 1)
{
   recall_max_scores();
   set_tally_values();
   gotoAndStop("game_over");
   play();
}
else if(gbl_level_timer > 0 or gbl_enemy_total > ar_player[plkl])
{
   gotoAndStop("game_loop");
   play();
}
else
{
   ar_player[pgkl] += ar_player[plkl];
   play();
}
