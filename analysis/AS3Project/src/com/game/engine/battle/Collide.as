package com.game.engine.battle
{
   import com.game.engine.battle.interfaces.ICollide;
   
   public class Collide
   {
      
      private static var temp:Vector.<ICollide> = new Vector.<ICollide>();
      
      public function Collide()
      {
         super();
      }
      
      public static function check(param1:Vector.<ICollide>, param2:Vector.<ICollide>) : void
      {
         var _loc7_:int = 0;
         var _loc4_:ICollide = null;
         var _loc3_:Boolean = false;
         var _loc6_:int = 0;
         var _loc5_:ICollide = null;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc4_ = param1[_loc7_];
            _loc3_ = false;
            _loc4_.startCollide();
            if(_loc4_.canAttCollide() != false)
            {
               _loc6_ = 0;
               while(_loc6_ < param2.length)
               {
                  _loc5_ = param2[_loc6_];
                  if(_loc5_.canCollide() != false)
                  {
                     if(_loc4_.canCollide() != false)
                     {
                        if(_loc4_.getCollidedWidth(_loc5_))
                        {
                           _loc4_.collided(_loc4_,_loc5_);
                           _loc5_.collided(_loc4_,_loc5_);
                           _loc3_ = true;
                        }
                     }
                  }
                  _loc6_++;
               }
               _loc4_.endCollide();
            }
            _loc7_++;
         }
         remove(param1);
         remove(param2);
      }
      
      private static function remove(param1:Vector.<ICollide>) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ICollide = null;
         if(!param1)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(_loc2_.isDeleteCollide())
            {
               param1.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
   }
}

