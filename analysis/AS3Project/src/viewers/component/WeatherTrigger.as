package viewers.component
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   
   public class WeatherTrigger extends Entity
   {
      
      private var _wes:Vector.<Entity> = new Vector.<Entity>();
      
      private var bd:BitmapData;
      
      private var na:String;
      
      public function WeatherTrigger()
      {
         super();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         this.display.mouseChildren = this.display.mouseEnabled = false;
      }
      
      public function start(param1:int = 0) : void
      {
         var _loc10_:int = 0;
         var _loc9_:WeatherEntity = null;
         var _loc3_:Bitmap = null;
         var _loc5_:UserVO = null;
         var _loc8_:int = 0;
         var _loc6_:Entity = null;
         var _loc7_:int = 0;
         if(deleted || isDie)
         {
            return;
         }
         if(this.properties.properties.hasOwnProperty("triggerID") && param1 != this.properties.properties.triggerID)
         {
            return;
         }
         na = this.properties.properties.name;
         var _loc4_:Class = AssetManager.getIns().getClass("mission",na);
         if(properties.properties.hasOwnProperty("bdClass"))
         {
            _loc4_ = properties.properties.bdClass;
         }
         bd = new _loc4_();
         var _loc2_:int = int(this.properties.properties.total);
         _loc10_ = 0;
         while(_loc10_ < _loc2_)
         {
            _loc9_ = new WeatherEntity(na);
            _wes.push(_loc9_);
            _loc3_ = new Bitmap(bd);
            _loc9_.display.addChild(_loc3_);
            _loc9_.display.x = -300 + (940 + 300) * Math.random();
            _loc9_.display.y = 590 * Math.random();
            _loc9_.setMaxSpeed(this.properties.properties.speedX,this.properties.properties.speedY,590);
            _loc9_.setTime(this.properties.properties.time);
            GameFrame.juggler.add(_loc9_);
            this.display.addChild(_loc9_.display);
            _loc10_++;
         }
         if(this && this.properties.properties.hasOwnProperty("toRoleBuffs"))
         {
            BuffModelManager.getIns().createBuff(String(this.properties.properties.toRoleBuffs).split(","),null,1,UserModelManager.getIns().playerUserVo1.getCurrentUVO());
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               BuffModelManager.getIns().createBuff(String(this.properties.properties.toRoleBuffs).split(","),null,1,UserModelManager.getIns().playerUserVo2.getCurrentUVO());
            }
         }
         if(this.properties.properties.hasOwnProperty("toMonsterBuffs"))
         {
            _loc8_ = 0;
            while(_loc8_ < BattleModelManager.getIns().getCamp2().length)
            {
               _loc6_ = BattleModelManager.getIns().getCamp2()[_loc8_] as Entity;
               if(_loc6_ && _loc6_.userVo.type == "monster")
               {
                  _loc5_ = _loc6_.userVo;
                  if(_loc5_ && _loc5_.isDie == false)
                  {
                     BuffModelManager.getIns().createBuff(String(this.properties.properties.toMonsterBuffs).split(","),null,1,_loc5_);
                  }
               }
               _loc8_++;
            }
         }
         if(this.properties.properties.hasOwnProperty("interval"))
         {
            if(GameFrame.getCurrentFrame())
            {
               _loc7_ = 0;
               if(this.properties.properties.hasOwnProperty("triggerID"))
               {
                  _loc7_ = int(this.properties.properties.triggerID);
               }
               GameFrame.juggler.delayCall(start,this.properties.properties.interval,_loc7_);
            }
         }
      }
      
      public function triggerByParam(param1:int, param2:Array, param3:Array, param4:Array) : void
      {
         var _loc5_:Entity = null;
         var _loc10_:WeatherEntity = null;
         var _loc6_:Bitmap = null;
         var _loc7_:UserVO = null;
         var _loc9_:int = 0;
         var _loc8_:Entity = null;
         _loc7_ = null;
         _loc9_ = 0;
         _loc8_ = null;
         while(_wes.length > param1)
         {
            _loc5_ = _wes.shift();
            _loc5_.destory();
         }
         while(_wes.length < param1)
         {
            _loc10_ = new WeatherEntity(na);
            _wes.push(_loc10_);
            _loc6_ = new Bitmap(bd);
            _loc10_.display.addChild(_loc6_);
            _loc10_.display.x = -300 + (940 + 300) * Math.random();
            _loc10_.display.y = 590 * Math.random();
            _loc10_.setMaxSpeed(this.properties.properties.speedX,this.properties.properties.speedY,590);
            _loc10_.setTime(this.properties.properties.time);
            GameFrame.juggler.add(_loc10_);
            this.display.addChild(_loc10_.display);
         }
         if(param2)
         {
            BuffModelManager.getIns().createBuff(param2,null,1,UserModelManager.getIns().playerUserVo1.getCurrentUVO());
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               BuffModelManager.getIns().createBuff(param2,null,1,UserModelManager.getIns().playerUserVo2.getCurrentUVO());
            }
         }
         if(param3)
         {
            _loc9_ = 0;
            while(_loc9_ < BattleModelManager.getIns().getCamp2().length)
            {
               _loc8_ = BattleModelManager.getIns().getCamp2()[_loc9_] as Entity;
               if(_loc8_ && _loc8_.userVo.type == "monster")
               {
                  _loc7_ = _loc8_.userVo;
                  if(_loc7_ && _loc7_.isDie == false)
                  {
                     BuffModelManager.getIns().createBuff(param3,null,1,_loc7_);
                  }
               }
               _loc9_++;
            }
         }
         if(param4)
         {
            _loc9_ = 0;
            while(_loc9_ < BattleModelManager.getIns().getCamp1().length)
            {
               _loc8_ = BattleModelManager.getIns().getCamp1()[_loc9_] as Entity;
               if(_loc8_ && _loc8_.userVo.type == "pet")
               {
                  _loc7_ = _loc8_.userVo;
                  if(_loc7_ && _loc7_.isDie == false)
                  {
                     BuffModelManager.getIns().createBuff(param4,null,1,_loc7_);
                  }
               }
               _loc9_++;
            }
         }
      }
      
      override public function destory() : void
      {
         var _loc1_:int = 0;
         if(_wes)
         {
            _loc1_ = 0;
            while(_loc1_ < _wes.length)
            {
               _wes[_loc1_].destory();
               _loc1_++;
            }
            _wes = null;
         }
         super.destory();
      }
      
      public function triggerBackByParam() : void
      {
         var _loc1_:int = int(this.properties.properties.total);
         this.triggerByParam(_loc1_,null,null,null);
      }
   }
}

