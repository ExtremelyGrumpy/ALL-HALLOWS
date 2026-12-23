function level_setup()
{
   gbl_level += 1;
   gbl_level_timer_max = gbl_level_timer = 1000 + gbl_level * (20 * opt_difficulty);
   gbl_enemy_birth_timer = get_enemy_birth_rate();
   gbl_enemy_type_limit = Math.min(Math.ceil(gbl_level / (5 - opt_difficulty)),9);
   gbl_enemy_total = ar_player[plkl] = 0;
   gbl_game_over = gbl_suicide = 0;
   show_hud();
   show_defenses();
   foreground_top.fog._alpha = gbl_level * 5;
   background_image.play();
   gbl_game_mode = "game";
}
stopAllSounds();
background_image.gotoAndStop((opt_detail - 1) * 2 + 1);
background_image.moon.gotoAndStop(opt_detail);
saved_game_loaded_flag = 0;
if(saved_game == 0)
{
   ar_player = Array(0,0,-1,-1,-1,-1,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1);
}
ppts = 0;
pmon = 1;
pwp1 = 2;
prw1 = 3;
pwp2 = 4;
prw2 = 5;
pgkl = 6;
plkl = 7;
pw0 = 8;
pd0 = 17;
pdar = pd0 + 9;
temp = Array("B.B. Gun",0,900,30,100,".22 Pistol",1,900,60,100,"Colt 45",1,900,90,100,"9mm Beretta",1,900,120,100,"Shotgun",1,900,150,100,"Sniper Rifle",1,900,180,100,"Uzi Carbine",1,9000,120,100,"Molotov C.T.",1,900,180,100,"Frag. Grenade",1,900,150,100);
gbl_ar_weapons = Array();
q = 0;
while(q * 5 < temp.length)
{
   gbl_ar_weapons[q] = Array(temp[q * 5],temp[q * 5 + 1],temp[q * 5 + 2],temp[q * 5 + 3],temp[q * 5 + 4]);
   q++;
}
if(saved_game == 0)
{
   ar_player[pwp1] = gbl_ar_weapons[0][1];
   ar_player[pw0 + ar_player[pwp1]] = gbl_ar_weapons[0][2];
   ar_player[prw1] = gbl_ar_weapons[0][3];
}
temp = Array("House",0,100000,"Boards",1,10000,"Sand Bags",1,10000,"Barricade",1,10000,"Barbed Wire",1,10000,"Razor Wire",1,10000,"Iron Gate",1,10000,"Bed of Nails",1,10000,"Land Mines",1,10,"Auto Repair",1,0);
gbl_ar_defenses = Array();
q = 0;
while(q * 3 < temp.length)
{
   gbl_ar_defenses[q] = Array(temp[q * 3],temp[q * 3 + 1],temp[q * 3 + 2]);
   q++;
}
if(saved_game == 0)
{
   ar_player[pd0] = gbl_ar_defenses[0][2];
}
temp = Array(10,3,0.3,0.8,1.5,15,5,0.4,0.9,2,25,8,0.5,1,1.9,40,12,0.6,1.1,2.2,50,18,0.7,1.2,2.3,75,24,0.8,1.3,2.2,150,32,0.9,1.4,2.3,250,40,1,1.5,2.4,400,50,1.1,1.6,2.4);
gbl_ar_enemies = Array();
q = 0;
while(q * 5 < temp.length)
{
   gbl_ar_enemies[q] = Array(temp[q * 5],temp[q * 5 + 1],temp[q * 5 + 2],temp[q * 5 + 3],temp[q * 5 + 4]);
   q++;
}
