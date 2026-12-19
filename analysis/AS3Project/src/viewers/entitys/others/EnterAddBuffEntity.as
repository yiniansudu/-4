package viewers.entitys.others
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BuffModelManager;
   import models.vo.UserVO;
   import viewers.component.Trigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class EnterAddBuffEntity extends Trigger
   {
      
      private var buffid:int;
      
      private var time:int;
      
      private var _ins:Array = [];
      
      private var buffids:Array;
      
      private var _delayTrigger:DelayedCall;
      
      private var entity:Entity;
      
      public function EnterAddBuffEntity()
      {
         super();
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         var _loc2_:UserVO = null;
         var _loc3_:* = 0;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:int = 0;
         super.outTrigger(param1);
         if(param1)
         {
            _loc2_ = param1.userVo;
            _loc3_ = -1;
            _loc5_ = 0;
            while(_loc5_ < _ins.length)
            {
               _loc4_ = _ins[_loc5_];
               if(_loc4_.uservo.entitieId == _loc2_.entitieId)
               {
                  _loc3_ = _loc5_;
                  if(_loc4_.delayCall)
                  {
                     GameFrame.juggler.remove(_loc4_.delayCall);
                  }
                  break;
               }
               _loc5_++;
            }
            if(_loc3_ > -1)
            {
               _ins.splice(_loc3_,1);
            }
            if(_delayTrigger)
            {
               GameFrame.juggler.remove(_delayTrigger);
               _delayTrigger = null;
            }
            if(this.properties.properties.exitRemove)
            {
               if(buffids && buffids.length > 0)
               {
                  _loc6_ = 0;
                  while(_loc6_ < buffids.length)
                  {
                     BuffModelManager.getIns().delByconfigId(_loc2_.entitieId,buffids[_loc6_]);
                     _loc6_++;
                  }
               }
            }
         }
      }
      
      override public function trigger(param1:Entity) : void
      {
         var _loc3_:UserVO = null;
         this.entity = param1;
         var _loc4_:Object = {};
         if(param1)
         {
            _loc3_ = param1.userVo;
            _loc4_.uservo = _loc3_;
         }
         var _loc2_:Array = String(this.properties.properties.who).split("|");
         var _loc5_:Boolean = true;
         if(_loc3_ && this.properties.properties.hasOwnProperty("sameCampId"))
         {
            _loc5_ = this.properties.properties.sameCampId == _loc3_.campId;
         }
         if(_loc3_ && _loc2_.indexOf(_loc3_.type) > -1 && _loc5_)
         {
            if(this.properties.properties.hasOwnProperty("delayTrigger"))
            {
               _delayTrigger = GameFrame.juggler.delayCall(delayTrigger,this.properties.properties.delayTrigger,_loc3_);
            }
            else
            {
               buffids = String(this.properties.properties.buffids).split("|");
               BuffModelManager.getIns().createBuff(buffids,null,1,_loc3_);
               if(this.properties.properties.hasOwnProperty("stayTrigger"))
               {
                  _loc4_.delayCall = GameFrame.juggler.delayCall(stayTrigger,this.properties.properties.stayTrigger,_loc3_);
               }
            }
            _ins.push(_loc4_);
         }
         super.trigger(param1);
      }
      
      private function delayTrigger(param1:UserVO) : void
      {
         stayTrigger(param1);
      }
      
      private function stayTrigger(param1:UserVO) : void
      {
         var _loc8_:int = 0;
         var _loc6_:Object = null;
         var _loc2_:Array = null;
         var _loc14_:Array = null;
         var _loc7_:Array = null;
         var _loc3_:Number = NaN;
         _loc7_ = null;
         var _loc11_:Number = NaN;
         var _loc13_:Array = null;
         var _loc10_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Entity = null;
         var _loc9_:Boolean = false;
         var _loc12_:Object = null;
         _loc8_ = 0;
         while(_loc8_ < _ins.length)
         {
            _loc6_ = _ins[_loc8_];
            if(_loc6_.uservo.entitieId == param1.entitieId)
            {
               _loc9_ = true;
               _loc12_ = _loc6_;
               break;
            }
            _loc8_++;
         }
         if(_loc9_)
         {
            _loc2_ = String(this.properties.properties.who).split("|");
            if(param1 && _loc2_.indexOf(param1.type) > -1)
            {
               _loc14_ = String(this.properties.properties.buffids).split("|");
               BuffModelManager.getIns().createBuff(_loc14_,null,1,param1);
               if(this.properties.properties.hasOwnProperty("stayTrigger"))
               {
                  _loc12_.delayCall = GameFrame.juggler.delayCall(stayTrigger,this.properties.properties.stayTrigger,param1);
               }
               if(properties.properties.hasOwnProperty("delayVelocity"))
               {
                  _loc7_ = this.properties.properties.delayVelocity.split(",");
                  if(Number(_loc7_[0]) > 0)
                  {
                     _loc3_ = _loc7_.shift();
                     GameFrame.juggler.delayCall(changeVel,_loc3_,_loc7_);
                  }
                  else
                  {
                     _loc7_.shift();
                     changeVel(_loc7_);
                  }
               }
               if(properties.properties.hasOwnProperty("delayBuffids"))
               {
                  _loc7_ = this.properties.properties.delayBuffids.split("|");
                  _loc11_ = _loc7_.shift();
                  GameFrame.juggler.delayCall(addDelayBuff,_loc11_,_loc7_,param1);
               }
               _loc13_ = [];
               if(properties.properties.hasOwnProperty("triggers"))
               {
                  _loc13_ = String(properties.properties.triggers).split(",");
               }
               _loc10_ = 0;
               while(_loc10_ < _loc13_.length)
               {
                  _loc5_ = int(_loc13_[_loc10_]);
                  _loc4_ = BattleMap.Ins.map.findEntityByTriggerID(_loc5_);
                  if(_loc4_)
                  {
                     _loc4_.trigger(entity);
                  }
                  _loc10_++;
               }
            }
         }
      }
      
      private function addDelayBuff(param1:Array, param2:UserVO) : void
      {
         BuffModelManager.getIns().createBuff(param1,null,1,param2);
      }
      
      private function changeVel(param1:Array) : void
      {
         var _loc2_:Vector2D = new Vector2D(param1[0],param1[1]);
         if(entity is RoleEntity)
         {
            RoleEntity(entity).notNormalVel = true;
            RoleEntity(entity).setOtherVelocity(0.1,Math.abs(_loc2_.y));
            RoleEntity(entity).additionalWinVelocity.setxy(_loc2_.x,_loc2_.y);
         }
      }
   }
}

