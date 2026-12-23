if(enemies.enemy.health > 0)
{
   top_y = 185;
   defense_damage = 0;
   if(_root.ar_player[_root.pd0 + 3] > 0)
   {
      top_y = 195;
   }
   if(_root.ar_player[_root.pd0 + 4] > 0)
   {
      top_y = 210;
      defense_damage = 0.1;
   }
   if(_root.ar_player[_root.pd0 + 5] > 0)
   {
      top_y = 220;
      defense_damage = 0.3;
   }
   if(_root.ar_player[_root.pd0 + 6] > 0)
   {
      top_y = 230;
      defense_damage = 0;
   }
   if(_Y > top_y)
   {
      _Y = _Y - ya;
      percent = (max_y - _Y) / max_y;
      this._width = max_width * (1 - percent);
      this._height = max_height * (1 - percent);
      if(_X < 240)
      {
         _X = _X + xa / 2;
         if(_X < 200)
         {
            _X = _X + xa / 2;
         }
      }
      if(_X > 260)
      {
         _X = _X - xa / 2;
         if(_X > 300)
         {
            _X = _X - xa / 2;
         }
      }
   }
   else
   {
      enemies.enemy.attack = 1;
      enemies.enemy.health -= defense_damage;
      q = 6;
      while(q >= 0)
      {
         if(_root.ar_player[_root.pd0 + q] > 0)
         {
            _root.ar_player[_root.pd0 + q] -= _root.gbl_ar_enemies[enemy_type][2];
            if(_root.ar_player[_root.pd0 + q] <= 0)
            {
               _root.ar_player[_root.pd0 + q] = -1;
               if(q == 0)
               {
                  _root.gbl_game_over = 1;
               }
            }
            break;
         }
         q--;
      }
   }
   if(_root.gbl_sound_effects == 1)
   {
      if(speak_timer > 0)
      {
         speak_timer -= 1;
      }
      else
      {
         tellTarget("_root.enemy_" + enemy_type)
         {
            play();
         }
         speak_timer = Math.ceil(Math.random() * 90) + 60;
      }
   }
}
if(step_test.hitTest(_root.defense7) && enemies.enemy.health > 0 && _root.ar_player[_root.pd0 + 7] > 0)
{
   if(Math.random() * 20 < 1)
   {
      enemies.enemy.health -= 1;
      health_old -= 1;
      _root.ar_player[_root.pd0 + 7] -= 1;
      if(_root.ar_player[_root.pd0 + 7] == 0)
      {
         _root.ar_player[_root.pd0 + 7] = -1;
      }
      blood._y = 30;
      blood.play();
   }
}
if(_root.defense8.hitTest(_X + step_test._x,_Y + step_test._y * 0.66,true) && enemies.enemy.health > 0 && _root.ar_player[_root.pd0 + 8] > 0)
{
   if(Math.random() * 10 < 9)
   {
      name = "landmine" + _root.ar_player[_root.pd0 + 8];
      enemies.enemy.health -= 30;
      health_old -= 30;
      _root.ar_player[_root.pd0 + 8] -= 1;
      if(_root.ar_player[_root.pd0 + 8] == 0)
      {
         _root.ar_player[_root.pd0 + 8] = -1;
      }
      _root.explosion_container.explosion.duplicateMovieClip("" + name,3000 + Math.round(Math.random() * 1000));
      _root.temp1 = _X + step_test._x;
      _root.temp2 = _Y + step_test._y * 0.66;
      _root.explosion_container.explosion._x = _root.temp1;
      _root.explosion_container.explosion._y = _root.temp2;
      tellTarget("_root.explosion_container." + name)
      {
         _X = _root.temp1;
         _Y = _root.temp2;
      }
      blood._y = 15;
      blood.play();
      if(_root.gbl_sound_effects == 1)
      {
         _root.gun_fire.gotoAndPlay(20);
      }
   }
}
if((this.hitTest(_root.explosion_container.landmine0) || this.hitTest(_root.explosion_container.landmine1) || this.hitTest(_root.explosion_container.landmine2) || this.hitTest(_root.explosion_container.landmine3) || this.hitTest(_root.explosion_container.landmine4) || this.hitTest(_root.explosion_container.landmine5) || this.hitTest(_root.explosion_container.landmine6) || this.hitTest(_root.explosion_container.landmine7) || this.hitTest(_root.explosion_container.landmine8) || this.hitTest(_root.explosion_container.landmine9)) && enemies.enemy.health > 0)
{
   if(Math.random() * 10 < 9)
   {
      enemies.enemy.health -= _root.gbl_ar_weapons[8][4] / 10;
      health_old -= _root.gbl_ar_weapons[8][4] / 10;
      blood._y = 15 * _root.gbl_ar_enemies[enemy_type][4];
      blood.play();
      enemies.enemy.burning.play();
   }
}
if(_root.fire_container.hitTest(_X + step_test._x,_Y + step_test._y * 0.66,true) && enemies.enemy.health > 0)
{
   if(Math.random() * 10 < 3)
   {
      enemies.enemy.health -= _root.gbl_ar_weapons[7][4] / 5;
      health_old -= _root.gbl_ar_weapons[7][4] / 5;
      blood._y = 15 * _root.gbl_ar_enemies[enemy_type][4];
      blood.play();
      enemies.enemy.burning.play();
   }
}
if((this.hitTest(_root.explosion_container.explosion0) || this.hitTest(_root.explosion_container.explosion1) || this.hitTest(_root.explosion_container.explosion2)) && enemies.enemy.health > 0)
{
   if(Math.random() * 10 < 10)
   {
      enemies.enemy.health -= _root.gbl_ar_weapons[8][4] / 10;
      health_old -= _root.gbl_ar_weapons[8][4] / 10;
      blood._y = 15 * _root.gbl_ar_enemies[enemy_type][4];
      blood.play();
      enemies.enemy.burning.play();
   }
}
if(enemies.enemy.health != health_old)
{
   if(defense_damage == 0)
   {
      blood._x = _root._xmouse - _X;
      blood._y = _root._ymouse - _Y;
      if(_root.gbl_sound_effects == 1)
      {
         _root.enemy_hit.play();
      }
   }
   else
   {
      blood._y = 10 * _root.gbl_ar_enemies[enemy_type][4];
   }
   blood.play();
}
if(enemies.enemy.health <= 0 or _root.gbl_game_over == 1)
{
   _alpha = _alpha - 2;
   if(_alpha <= 0)
   {
      _root.ar_player[_root.plkl] += 1;
      _root.ar_player[_root.ppts] += _root.gbl_ar_enemies[enemy_type][0];
      _root.ar_player[_root.pmon] += _root.gbl_ar_enemies[enemy_type][1] * (4 - _root.opt_difficulty);
      this.removeMovieClip();
   }
}
health_old = enemies.enemy.health;
if(_root.gbl_game_over == 1 || _root.gbl_game_mode != "game")
{
   this.removeMovieClip();
}
gotoAndStop("enemy_loop");
play();
