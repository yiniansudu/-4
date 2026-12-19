package viewers.container
{
   import com.game.engine.tile.model.ObjectVO;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import models.constants.GroupType;
   import nape.phys.Body;
   import utils.Physics;
   import viewers.entitys.Entity;
   
   public class TaiXuXingHeTeamBattleMap extends TeamBattleMap
   {
      
      public function TaiXuXingHeTeamBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Body = null;
         var _loc3_:Entity = null;
         var _loc4_:Dictionary = null;
         var _loc6_:int = 0;
         super.onMapComplete(param1);
         _loc5_ = 0;
         while(_loc5_ < Physics.Ins.space.bodies.length)
         {
            _loc2_ = Physics.Ins.space.bodies.at(_loc5_);
            if(_loc2_.userData && _loc2_.userData.data.group == GroupType.SAND)
            {
               if(_loc2_.userData.data.entity == null)
               {
                  _loc3_ = new Entity();
                  _loc3_.properties = new ObjectVO();
                  _loc4_ = new Dictionary();
                  _loc4_.velocity = "-10,0";
                  _loc3_.properties.properties = _loc4_;
                  _loc2_.userData.data.entity = _loc3_;
               }
               else
               {
                  _loc2_.userData.data.entity.properties.properties.velocity = "-10,0";
               }
               _loc6_ = 0;
               while(_loc6_ < _loc2_.shapes.length)
               {
                  _loc2_.shapes.at(_loc6_).filter.collisionMask = 1 | 2 | 0x010000;
                  _loc6_++;
               }
            }
            _loc5_++;
         }
      }
      
      override protected function creteExitGateway() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Body = null;
         var _loc4_:int = 0;
         super.creteExitGateway();
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < Physics.Ins.space.bodies.length)
         {
            _loc1_ = Physics.Ins.space.bodies.at(_loc3_);
            if(_loc1_.userData && _loc1_.userData.data.group == GroupType.SAND)
            {
               _loc2_.push(_loc1_);
            }
            _loc3_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            Physics.Ins.space.bodies.remove(_loc2_[_loc4_]);
            _loc4_++;
         }
         _loc2_ = null;
      }
   }
}

