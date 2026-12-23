function repair_cost(num)
{
   return Math.ceil((gbl_ar_defenses[num][2] - ar_player[pd0 + num]) / 2);
}
function display_costs()
{
   weap_name = "";
   weap_shots = "";
   weap_damage = "";
   weap_cost = "";
   q = 0;
   while(q < 9)
   {
      weap_name += gbl_ar_weapons[q][0] + "\n";
      weap_shots += gbl_ar_weapons[q][2] + "\n";
      weap_damage += gbl_ar_weapons[q][4] + "\n";
      weap_cost += "$" + gbl_ar_weapons[q][1] + "\n";
      q++;
   }
   def_name = "";
   def_power = "";
   def_cost = "";
   q = 0;
   while(q < 10)
   {
      def_name += gbl_ar_defenses[q][0] + "\n";
      if(ar_player[pd0 + q] == -1 or q >= 7)
      {
         def_cost += "$" + gbl_ar_defenses[q][1] + "\n";
      }
      else
      {
         def_cost += "$" + repair_cost(q) + "\n";
      }
      if(ar_player[pd0 + q] > -1)
      {
         def_power += Math.ceil(ar_player[pd0 + q]) + "\n";
      }
      else
      {
         def_power += "+" + gbl_ar_defenses[q][2] + "\n";
      }
      q++;
   }
}
function update_weapon_buttons()
{
   q = 0;
   while(q < 9)
   {
      if(ar_player[pw0 + q] == -1)
      {
         tellTarget("weap_" + q)
         {
            gotoAndStop(1);
         }
         if(ar_player[pmon] >= gbl_ar_weapons[q][1] and ar_player[pw0 + q] == -1)
         {
            tellTarget("weap_" + q + ".buy")
            {
               gotoAndStop(1);
            }
         }
         else
         {
            tellTarget("weap_" + q + ".buy")
            {
               gotoAndStop(2);
            }
         }
      }
      else
      {
         tellTarget("weap_" + q)
         {
            gotoAndStop(2);
         }
         tellTarget("weap_" + q + ".main")
         {
            gotoAndStop(1);
         }
         tellTarget("weap_" + q + ".alt")
         {
            gotoAndStop(1);
         }
         if(_root.ar_player[pwp1] == q)
         {
            tellTarget("weap_" + q + ".main")
            {
               gotoAndStop(2);
            }
            tellTarget("weap_" + q + ".alt")
            {
               gotoAndStop(1);
            }
         }
         else if(_root.ar_player[pwp2] == q)
         {
            tellTarget("weap_" + q + ".main")
            {
               gotoAndStop(1);
            }
            tellTarget("weap_" + q + ".alt")
            {
               gotoAndStop(2);
            }
         }
         else if(_root.ar_player[pw0 + q] == -1)
         {
         }
      }
      q++;
   }
}
function update_defense_buttons()
{
   q = 0;
   while(q < 9)
   {
      if(ar_player[pmon] >= gbl_ar_defenses[q][1] and ar_player[pd0 + q] == -1)
      {
         tellTarget("def" + q)
         {
            gotoAndStop(1);
         }
      }
      else
      {
         tellTarget("def" + q)
         {
            gotoAndStop(2);
         }
      }
      if(ar_player[pd0 + q] != -1 and q < 7)
      {
         if(ar_player[pmon] > 0 and repair_cost(q) > 0)
         {
            tellTarget("def" + q)
            {
               gotoAndStop(3);
            }
         }
         else
         {
            tellTarget("def" + q)
            {
               gotoAndStop(4);
            }
         }
      }
      q++;
   }
   if(ar_player[pmon] >= gbl_ar_defenses[q][1])
   {
      tellTarget("def" + q)
      {
         gotoAndStop(1);
      }
   }
   else
   {
      tellTarget("def" + q)
      {
         gotoAndStop(2);
      }
   }
}
if(gbl_sound_music == 1)
{
   stopAllSounds();
   music.gotoAndPlay("upkeep");
}
gbl_game_mode = "upkeep";
foreground_top.fog._alpha = 0;
background_image.stop();
if(opt_quality == "LOW")
{
   _quality = "MEDIUM";
}
else
{
   _quality = "HIGH";
}
display_costs();
update_weapon_buttons();
update_defense_buttons();
item_description = "";
