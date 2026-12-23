on(release){
   if(_root.weapon_fired)
   {
      _parent._parent.health -= _root.gbl_ar_weapons[_root.ar_player[_root.pwp1 + (_root.weapon_fired - 1) * 2]][4] * damage_percent;
      tellTarget("_parent." + movie_clip_name)
      {
         nextFrame();
      }
      if(_parent._parent._parent._parent.health_old - _parent._parent.health >= _parent._parent._parent._parent.health_max / 2)
      {
         tellTarget("_parent." + movie_clip_name)
         {
            nextFrame();
         }
      }
      if(_parent.health == 0)
      {
         gotoAndStop("die");
         play();
      }
   }
}
