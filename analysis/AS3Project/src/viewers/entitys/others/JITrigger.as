package viewers.entitys.others
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.engine.utils.Timer;
   import flash.geom.Rectangle;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.vo.HorseVO;
   import modules.ApplicationFacade;
   import viewers.component.Trigger;
   import viewers.component.WeatherTrigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.horses.HorseEntity;
   
   public class JITrigger extends Trigger
   {
      
      private var _e:Entity;
      
      private var _triggers:Array;
      
      private var _waitTime:int = 0;
      
      private var _nowWaitTime:int = 0;
      
      private var _initWait:Boolean = false;
      
      private var _timer:Timer;
      
      private var _outed:Boolean;
      
      public function JITrigger()
      {
         super();
      }
      
      override public function trigger(param1:Entity) : void
      {
         var _loc7_:int = 0;
         var _loc8_:WeatherTrigger = null;
         var _loc3_:String = null;
         var _loc2_:Entity = null;
         var _loc4_:Rectangle = null;
         var _loc10_:String = null;
         var _loc9_:Array = null;
         if(this.properties.properties.hasOwnProperty("horseFlyToDie"))
         {
            if(param1 is HorseEntity)
            {
               if(param1.userVo.type == ManType.HORSE && param1.getMoveType() == 2)
               {
                  HorseVO(param1.userVo).fatigue = HorseVO(param1.userVo).fatigueMax;
               }
            }
            return;
         }
         if(properties.properties.hasOwnProperty("triggerAtScreenMonsterDead") && properties.properties.triggerAtScreenMonsterDead == "1")
         {
            if(BattleModelManager.getIns().monsterTotal != 0)
            {
               return;
            }
         }
         else if(BattleMap.Ins.isComplete)
         {
            return;
         }
         if(_triggers && _triggers.length == 0)
         {
            if(_timer)
            {
               _timer.destroy();
               _timer = null;
            }
            BattleModelManager.getIns().removeEntityByUid(this.Id,true);
            return;
         }
         if(properties.properties.hasOwnProperty("waitTime"))
         {
            if(_initWait == false)
            {
               _initWait = true;
               _waitTime = properties.properties.waitTime;
               _nowWaitTime = _waitTime;
               _timer = new Timer(wait1,1000,0);
               _timer.start();
            }
         }
         if(_nowWaitTime < 0)
         {
            _nowWaitTime = _waitTime;
         }
         if(_nowWaitTime < _waitTime)
         {
            return;
         }
         var _loc6_:int = int(properties.properties.trigger);
         if(properties.properties.hasOwnProperty("triggers"))
         {
            if(!_triggers)
            {
               _triggers = String(properties.properties.triggers).split(",");
            }
            _loc6_ = _triggers.shift();
         }
         if(properties.properties.hasOwnProperty("triggerCommand"))
         {
            "CMD_CREATE_TENWATER";
            ApplicationFacade.getInstance().sendNotification(properties.properties.triggerCommand);
            return;
         }
         if(_loc6_ == 0)
         {
            if(properties.properties.hasOwnProperty("targetTo"))
            {
               param1.ChangeByTriggerAfter(properties.properties.targetTo);
            }
            if(properties.properties.hasOwnProperty("targetSkill2"))
            {
               param1.AddSkill(param1.properties.properties.skillId2);
            }
            if(properties.properties.hasOwnProperty("triggerWeater"))
            {
               _loc7_ = int(properties.properties.triggerWeater);
               _loc8_ = BattleMap.Ins.map.getWeather();
               if(_loc8_)
               {
                  _loc8_.start(_loc7_);
               }
            }
            if(properties.properties.hasOwnProperty("triggerJi"))
            {
               _loc3_ = properties.properties.triggerJi;
               _loc2_ = BattleMap.Ins.map.getJIEntityByName(_loc3_);
               if(_loc2_)
               {
                  _loc4_ = new Rectangle(_loc2_.properties.x + _loc2_.properties.width / 2,_loc2_.properties.y + _loc2_.properties.height / 2,_loc2_.properties.width,_loc2_.properties.height);
                  _loc2_.setPhysicsBody(BattleMap.Ins.map.createJITrigger(_loc4_));
               }
               _loc2_;
            }
            return;
         }
         var _loc5_:Entity = BattleMap.Ins.map.findEntityByTriggerID(_loc6_);
         if(!_loc5_)
         {
            if(_e)
            {
               _e.trigger(param1);
               return;
            }
            SimpleTextLog.getIns().log("找不到_" + _loc6_);
            return;
         }
         _loc5_.trigger(param1);
         _e = _loc5_;
         _outed = false;
         if(this.properties.properties.hasOwnProperty("fixCamera"))
         {
            try
            {
               _loc10_ = this.properties.properties.fixCamera;
               _loc9_ = _loc10_.split(",");
               BattleMap(BattleMap.Ins).camera.fixed = new Rectangle(_loc9_[0],_loc9_[1]);
            }
            catch(error:Error)
            {
            }
         }
         if(_nowWaitTime > 0)
         {
            _nowWaitTime -= 1;
         }
      }
      
      private function wait1() : void
      {
         _nowWaitTime -= 1000;
         if(_nowWaitTime < 0)
         {
            if(_e && _outed == false)
            {
               _outed = true;
               _e.outTrigger(null);
            }
         }
      }
      
      override public function destory() : void
      {
         if(_timer)
         {
            _timer.destroy();
            _timer = null;
         }
         super.destory();
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         if(_nowWaitTime < _waitTime)
         {
            return;
         }
         if(_e && _outed == false)
         {
            _e.outTrigger(param1);
         }
      }
   }
}

