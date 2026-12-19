package viewers.entitys.others
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.tile.utils.TMXLayer;
   import models.managers.BattleModelManager;
   import modules.skywars.RigidBody;
   import viewers.component.Trigger;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class DeleteBgItemTrigger extends Trigger
   {
      
      private var items:Array;
      
      public function DeleteBgItemTrigger()
      {
         super();
      }
      
      override public function trigger(param1:Entity) : void
      {
         var _loc4_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:Vector.<ICollide> = undefined;
         super.trigger(param1);
         if(this.properties.properties.deleteBgs)
         {
            deleteBgs(this.properties.properties.deleteBgs.split(";"));
         }
         if(this.properties.properties.deleteItems)
         {
            this.items = this.properties.properties.deleteItems.split(";");
            deleteItems(this.items);
         }
         if(this.properties.properties.deleteGrounds)
         {
            _loc4_ = this.properties.properties.deleteGrounds.split(";");
            deleteGrounds(_loc4_);
         }
         if(this.properties.properties.deleteWTriggers)
         {
            _loc2_ = this.properties.properties.deleteWTriggers.split(";");
            deleteWTriggers(_loc2_);
         }
         if(this.properties.properties.hasOwnProperty("deleteMonster"))
         {
            if(int(this.properties.properties.deleteMonster) == 1)
            {
               _loc3_ = new Vector.<ICollide>();
               _loc3_ = _loc3_.concat(BattleModelManager.getIns().getCamp2());
               for each(var _loc5_:Entity in _loc3_)
               {
                  if(_loc5_.getType() == "monster")
                  {
                     if(PlayerEntity(_loc5_).userVo)
                     {
                        if(PlayerEntity(_loc5_).userVo.boss == 0)
                        {
                           PlayerEntity(_loc5_).goToDie();
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function deleteGrounds(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RigidBody = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = Prefab.getObjByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.Destroy();
            }
            Prefab.remove(param1[_loc3_]);
            _loc3_++;
         }
      }
      
      private function deleteWTriggers(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:WTrigger = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = Prefab.getObjByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.destroy();
            }
            Prefab.remove(param1[_loc3_]);
            _loc3_++;
         }
      }
      
      private function deleteItems(param1:Array) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Entity = null;
         var _loc3_:BattleMap = BattleMap.Ins as BattleMap;
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:Boolean = true;
         var _loc5_:Map = _loc3_.map;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = _loc5_.getEntityByName(param1[_loc6_]);
            if(_loc4_)
            {
               _loc4_.destory();
            }
            _loc6_++;
         }
      }
      
      private function deleteBgs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = this.getBgByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.destroy();
            }
            _loc3_++;
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < BattleMap.Ins.map.layers.length)
         {
            _loc2_ = BattleMap.Ins.map.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
   }
}

