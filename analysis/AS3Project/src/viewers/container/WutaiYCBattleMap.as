package viewers.container
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.tile.utils.TMXLayer;
   import flash.events.Event;
   import models.constants.GroupType;
   import models.managers.BattleModelManager;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import utils.Physics;
   import viewers.component.CreateMonsterTrigger;
   import viewers.entitys.Entity;
   
   public class WutaiYCBattleMap extends CatchBattleMap
   {
      
      private var _items:Vector.<ICollide>;
      
      private var _monsterTrigger:CreateMonsterTrigger;
      
      private var _monsterCreated:Boolean;
      
      public function WutaiYCBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         _items = BattleModelManager.getIns().getCamp2().concat();
         _monsterTrigger = BattleModelManager.getIns().screenMonsterTrigger[1][0];
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc9_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:Body = null;
         var _loc7_:int = 0;
         var _loc4_:TMXLayer = null;
         var _loc8_:int = 0;
         super.onEnter(param1);
         if(_monsterCreated)
         {
            return;
         }
         var _loc3_:Boolean = true;
         _loc9_ = 0;
         while(_loc9_ < _items.length)
         {
            if(Entity(_items[_loc9_]).isDie == false)
            {
               _loc3_ = false;
               break;
            }
            _loc9_++;
         }
         if(_loc3_)
         {
            _loc5_ = [];
            _loc6_ = 0;
            while(_loc6_ < Physics.Ins.space.bodies.length)
            {
               _loc2_ = Physics.Ins.space.bodies.at(_loc6_);
               if(_loc2_.userData && _loc2_.userData.data.group == GroupType.SAND)
               {
                  _loc5_.push(_loc2_);
               }
               _loc6_++;
            }
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               Physics.Ins.space.bodies.remove(_loc5_[_loc7_]);
               _loc7_++;
            }
            _loc5_ = null;
            ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",_monsterTrigger);
            _monsterTrigger.destory();
            _monsterCreated = true;
            _loc8_ = 0;
            while(_loc8_ < _map.layers.length)
            {
               _loc4_ = _map.layers[_loc8_];
               if(_loc4_.name == "bg11" || _loc4_.name == "bg12" || _loc4_.name == "bg13" || _loc4_.name == "bg14" || _loc4_.name == "bg15" || _loc4_.name == "bg16")
               {
                  _loc4_.visible = false;
               }
               _loc8_++;
            }
         }
      }
   }
}

