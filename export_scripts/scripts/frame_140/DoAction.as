function show_hud()
{
   temp = temp2 = 0;
   q = 0;
   while(q < 7)
   {
      if(ar_player[pd0 + q] >= 0)
      {
         temp += ar_player[pd0 + q];
         temp2 += gbl_ar_defenses[q][2];
      }
      q++;
   }
   hud_defenses = "Defenses:" + Math.ceil(temp);
   total_defense_bar.percent = temp / temp2;
   if(temp == 0)
   {
      gbl_game_over = 1;
   }
   time_bar.percent = gbl_level_timer / gbl_level_timer_max;
   hud_money = "$:" + _root.ar_player[pmon];
   hud_points = "Pts:" + _root.ar_player[ppts];
   hud_kills = "Kills:" + _root.ar_player[plkl];
   hud_time = "Assault:" + (_root.gbl_level_win - 5 * _root.opt_difficulty - _root.gbl_level) + "-" + Math.ceil(gbl_level_timer / 30);
   weapon_1.rounds_all.gotoAndStop(ar_player[pwp1] + 2);
   weapon_1.rounds_all.rounds.gotoAndStop(gbl_ar_weapons[ar_player[pwp1]][2] - ar_player[pw0 + ar_player[pwp1]] + 1);
   weapon_1.reload_bar.percent = ar_player[prw1] / gbl_ar_weapons[ar_player[pwp1]][3];
   weapon_2.rounds_all.gotoAndStop(ar_player[pwp2] + 2);
   weapon_2.rounds_all.rounds.gotoAndStop(gbl_ar_weapons[ar_player[pwp2]][2] - ar_player[pw0 + ar_player[pwp2]] + 1);
   weapon_2.reload_bar.percent = ar_player[prw2] / gbl_ar_weapons[ar_player[pwp2]][3];
}
function auto_repair()
{
   if(ar_player[pdar] > 0)
   {
      q = 6;
      while(q >= 0)
      {
         if(ar_player[pd0 + q] >= 0 and ar_player[pd0 + q] < gbl_ar_defenses[q][2])
         {
            ar_player[pd0 + q] += ar_player[pdar] / 20;
            ar_player[pd0 + q] = Math.min(ar_player[pd0 + q],gbl_ar_defenses[q][2]);
            break;
         }
         q--;
      }
   }
}
function show_defenses()
{
   q = 0;
   while(q < 9)
   {
      _root.temp = q;
      if(ar_player[pd0 + q] > 0)
      {
         tellTarget("defense" + q)
         {
            _alpha = 100;
         }
         tellTarget("defbar" + q)
         {
            _alpha = 100;
            defense_power = Math.ceil(_root.ar_player[_root.pd0 + _root.temp]);
         }
         tellTarget("defbar" + q + ".defense_bar")
         {
            percent = _root.ar_player[_root.pd0 + _root.temp] / _root.gbl_ar_defenses[_root.temp][2];
         }
         if(ar_player[pd0 + q] < gbl_ar_defenses[q][2] / 2)
         {
            tellTarget("defense" + _root.temp)
            {
               nextFrame();
            }
         }
         else
         {
            tellTarget("defense" + _root.temp)
            {
               gotoAndStop(1);
            }
         }
      }
      else
      {
         ar_player[pd0 + q] == -1;
         tellTarget("defense" + q)
         {
            _alpha = 0;
         }
         tellTarget("defbar" + q)
         {
            _alpha = 0;
            defense_power = "";
            gotoAndStop(1);
         }
      }
      q++;
   }
}
function get_enemy_birth_rate()
{
   temp = Math.max(5 - opt_difficulty,40 - gbl_level * opt_difficulty + Math.round(Math.random() * (90 - 2 * gbl_level)));
   return temp;
}
function create_new_enemy()
{
   gbl_enemy_birth_timer -= 1;
   if(gbl_enemy_birth_timer == 0)
   {
      _root.temp = Math.ceil(Math.random() * _root.gbl_enemy_type_limit) - 1;
      enemy_container.duplicateMovieClip("enemy" + gbl_enemy_total,gbl_enemy_total);
      tellTarget("enemy" + gbl_enemy_total)
      {
         enemy_type = _root.temp;
         gotoAndPlay(2);
         enemies.enemy.burning.stop();
      }
      gbl_enemy_birth_timer = get_enemy_birth_rate();
      gbl_enemy_total++;
   }
}
function move_player()
{
   if(_root._xmouse < _root.player._x - 40 and _root.player._x > 225)
   {
      _root.player._x -= 1;
      _root.player.gotoAndStop("left");
      return undefined;
   }
   if(_root._xmouse > _root.player._x + 40 and _root.player._x < 275)
   {
      _root.player._x += 1;
      _root.player.gotoAndStop("right");
      return undefined;
   }
   _root.player.gotoAndStop("aim");
}
function check_ammo()
{
   if(Key.isDown(17) || Key.isDown(32))
   {
      if(ar_player[pw0 + ar_player[pwp2]] > 0)
      {
         return 2;
      }
      return 0;
   }
   if(ar_player[pw0 + ar_player[pwp1]] > 0)
   {
      return 1;
   }
   return 0;
}
function check_weapons_fired()
{
   cursor.onMouseDown = function()
   {
      weapon_fired = check_ammo();
      if(gbl_sound_effects == 1)
      {
         if(weapon_fired == 0)
         {
            gun_empty.gotoAndPlay(2);
         }
         else
         {
            frame = ar_player[pwp1 + (weapon_fired - 1) * 2] * 2 + 2;
            gun_fire.gotoAndPlay(frame);
         }
      }
      if(weapon_fired == 1)
      {
         ar_player[pw0 + ar_player[pwp1]] -= 1;
         if(ar_player[pw0 + ar_player[pwp1]] == 0)
         {
            ar_player[prw1] = 0;
         }
         show_shot();
      }
      if(weapon_fired == 2)
      {
         ar_player[pw0 + ar_player[pwp2]] -= 1;
         if(ar_player[pw0 + ar_player[pwp2]] == 0)
         {
            ar_player[prw2] = 0;
         }
         show_shot();
      }
   };
}
function show_shot()
{
   if(ar_player[pwp1 + (weapon_fired - 1) * 2] < 7)
   {
      if(_root._xmouse > _root.player._x)
      {
         bullet_tracer_right._height = _root._ymouse - _root.player._y;
         bullet_tracer_right._width = _root._xmouse - _root.player._x;
         bullet_tracer_right.play();
         bullet_tracer_right._y = _root.player._y;
         bullet_tracer_right._x = _root.player._x;
      }
      else
      {
         bullet_tracer_left._height = _root._ymouse - _root.player._y;
         bullet_tracer_left._width = _root.player._x - _root._xmouse;
         bullet_tracer_left.play();
         bullet_tracer_left._y = _root.player._y;
         bullet_tracer_left._x = _root.player._x;
      }
   }
   if(ar_player[pwp1 + (weapon_fired - 1) * 2] == 7)
   {
      name = "fire" + Math.round(Math.random() * 10000);
      fire_container.fire.duplicateMovieClip("" + name,4000 + Math.round(Math.random() * 1000));
      tellTarget("_root.fire_container." + name)
      {
         _X = _root._xmouse;
         _Y = Math.max(_root._ymouse,200);
         play();
      }
   }
   if(ar_player[pwp1 + (weapon_fired - 1) * 2] == 8)
   {
      number = ar_player[pw0 + ar_player[pwp1 + (weapon_fired - 1) * 2]];
      explosion_container.explosion.duplicateMovieClip("explosion" + number,3000 + number);
      tellTarget("_root.explosion_container.explosion" + number)
      {
         _X = _root._xmouse;
         _Y = Math.max(_root._ymouse,200);
         play();
      }
   }
}
function reload_weapons()
{
   if(ar_player[pw0 + ar_player[pwp1]] == 0)
   {
      ar_player[prw1] += 1;
      if(ar_player[prw1] >= gbl_ar_weapons[ar_player[pwp1]][3])
      {
         ar_player[pw0 + ar_player[pwp1]] = gbl_ar_weapons[ar_player[pwp1]][2];
         ar_player[prw1] = gbl_ar_weapons[ar_player[pwp1]][3];
         if(gbl_sound_effects == 1)
         {
            frame = ar_player[pwp1] * 2 + 2;
            gun_reload.gotoAndPlay(frame);
         }
      }
   }
   if(ar_player[pw0 + ar_player[pwp2]] == 0 and ar_player[pwp2] != -1)
   {
      ar_player[prw2] += 1;
      if(ar_player[prw2] >= gbl_ar_weapons[ar_player[pwp2]][3])
      {
         ar_player[pw0 + ar_player[pwp2]] = gbl_ar_weapons[ar_player[pwp2]][2];
         ar_player[prw2] = gbl_ar_weapons[ar_player[pwp2]][3];
      }
   }
}
function set_tally_values()
{
   upkeep_money = ar_player[pmon];
   upkeep_points = ar_player[ppts];
   upkeep_level = gbl_level + "/" + (gbl_level_win - 5 * opt_difficulty);
   upkeep_level_kills = ar_player[plkl];
   upkeep_game_kills = ar_player[pgkl];
}
function recall_max_scores()
{
   if(gbl_money_max < ar_player[pmon])
   {
      gbl_money_max = ar_player[pmon];
   }
   if(gbl_points_max < ar_player[ppts])
   {
      gbl_points_max = ar_player[ppts];
   }
   if(gbl_kills_max < ar_player[pgkl])
   {
      gbl_kills_max = ar_player[pgkl];
   }
   if(gbl_level_max < gbl_level)
   {
      gbl_level_max = gbl_level;
   }
}
level_setup();
