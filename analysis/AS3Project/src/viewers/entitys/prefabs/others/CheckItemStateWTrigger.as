package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.StringUtil;
   import modules.skywars.RigidBody;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   import viewers.entitys.others.BattleItemEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class CheckItemStateWTrigger extends WTrigger
   {
      
      private var currTime:Number = 0;
      
      private var conditionObjectNames:Array;
      
      private var completeDeleteNames:Array;
      
      private var completePlayNames:Array;
      
      private var currDelay:Number;
      
      public function CheckItemStateWTrigger(param1:ObjectVO)
      {
         var _loc2_:int = 0;
         super(param1);
         if(param1.properties.hasOwnProperty("conditionObjectNames"))
         {
            conditionObjectNames = param1.properties.conditionObjectNames.split(",");
         }
         if(param1.properties.hasOwnProperty("completeDeleteNames"))
         {
            completeDeleteNames = StringUtil.getSepArray(param1.properties.completeDeleteNames);
         }
         completePlayNames = [];
         if(param1.properties.hasOwnProperty("completePlayNames"))
         {
            completePlayNames = StringUtil.getSepArray(param1.properties.completePlayNames);
            _loc2_ = 0;
            while(_loc2_ < completePlayNames.length)
            {
               completePlayNames[_loc2_] = completePlayNames[_loc2_].split("-");
               _loc2_++;
            }
         }
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         randItem();
      }
      
      private function randItem() : void
      {
         var _loc4_:int = 0;
         var _loc2_:* = undefined;
         var _loc1_:int = 0;
         var _loc3_:Array = MathUtil.randNum(1,6);
         _loc4_ = 0;
         while(_loc4_ < conditionObjectNames.length)
         {
            _loc2_ = Prefab.getObjByName(conditionObjectNames[_loc4_]);
            if(!(_loc2_ is WTrigger))
            {
               if(!_loc2_)
               {
                  _loc2_ = BattleMap.Ins.map.getEntityByName(conditionObjectNames[_loc4_]);
                  if(_loc2_)
                  {
                     _loc1_ = int(_loc3_[_loc4_]);
                     BattleItemEntity(_loc2_).SetHurtNum(_loc1_);
                  }
               }
            }
            _loc4_++;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         this.currTime += param1;
         if(this.currTime >= 1000)
         {
            this.currTime -= 1000;
            check();
         }
      }
      
      private function check() : void
      {
         var _loc10_:int = 0;
         var _loc3_:* = undefined;
         var _loc7_:int = 0;
         var _loc5_:TMXLayer = null;
         var _loc4_:Entity = null;
         _loc3_ = undefined;
         var _loc9_:int = 0;
         var _loc2_:String = null;
         var _loc1_:String = null;
         _loc4_ = null;
         _loc3_ = undefined;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         _loc10_ = 0;
         for(; _loc10_ < conditionObjectNames.length; _loc10_++)
         {
            _loc3_ = Prefab.getObjByName(conditionObjectNames[_loc10_]);
            if(!(_loc3_ is WTrigger))
            {
               if(!_loc3_)
               {
                  _loc3_ = BattleMap.Ins.map.getEntityByName(conditionObjectNames[_loc10_]);
                  if(_loc3_)
                  {
                     try
                     {
                        if(_loc3_.hurtNum == _loc10_ + 1)
                        {
                           _loc8_++;
                        }
                     }
                     catch(error:Error)
                     {
                        continue;
                     }
                  }
               }
            }
         }
         if(objvo.properties.test)
         {
            _loc8_ = int(conditionObjectNames.length);
         }
         if(_loc8_ >= conditionObjectNames.length)
         {
            _loc7_ = 0;
            while(_loc7_ < completeDeleteNames.length)
            {
               _loc5_ = getBgByName(completeDeleteNames[_loc7_]);
               if(_loc5_)
               {
                  _loc5_.destroy();
               }
               else
               {
                  _loc4_ = this.getMapEntityByName(completeDeleteNames[_loc7_]);
                  if(_loc4_)
                  {
                     _loc4_.destory();
                  }
                  if(!_loc4_)
                  {
                     _loc3_ = Prefab.getObjByName(completeDeleteNames[_loc7_]);
                     if(_loc3_ is WTrigger)
                     {
                        WTrigger(_loc3_).destroy();
                     }
                     if(_loc3_ is RigidBody)
                     {
                        RigidBody(_loc3_).Destroy();
                     }
                  }
               }
               _loc7_++;
            }
            _loc9_ = 0;
            while(_loc9_ < completePlayNames.length)
            {
               _loc2_ = completePlayNames[_loc9_][0];
               _loc1_ = completePlayNames[_loc9_][1];
               _loc4_ = this.getMapEntityByName(_loc2_);
               if(_loc4_)
               {
                  BattleItemEntity(_loc4_).playLink(_loc1_);
               }
               if(!_loc4_)
               {
                  _loc3_ = Prefab.getObjByName(_loc2_);
                  if(_loc3_ is WTrigger)
                  {
                     WTrigger(_loc3_).PlayAni(_loc1_);
                  }
               }
               _loc9_++;
            }
            _loc6_ = int(this.objvo.properties.completeObjectNames || -1);
            if(_loc6_ > -1)
            {
               BattleMap.Ins.map.findEntityByTriggerID(_loc6_);
            }
            this.destroy();
         }
      }
      
      private function getMapEntityByName(param1:String) : Entity
      {
         var _loc2_:Map = BattleMap.Ins.map;
         if(!_loc2_)
         {
            return null;
         }
         return _loc2_.getEntityByName(param1);
      }
   }
}

