foreground.duplicateMovieClip("foreground_top",10000);
foreground_top._width = 1000;
foreground_top._height = 900;
foreground_top._x = 0;
foreground_top._y = 0;
foreground_top.fog._alpha = 0;
background_image.moon._rotation = -45;
stopAllSounds();
gbl_level = gbl_kills = gbl_points = gbl_money = 0;
gbl_level_win = 35;
gbl_level_max = gbl_kills_max = gbl_points_max = gbl_money_max = 0;
gbl_game_over = gbl_suicide = 0;
opt_quality = "MEDIUM";
gbl_sound_music = gbl_sound_effects = 1;
opt_difficulty = 2;
opt_detail = 1;
_quality = "HIGH";
gbl_game_mode = "title";
if(gbl_sound_music == 1)
{
   music.gotoAndPlay("title");
}
