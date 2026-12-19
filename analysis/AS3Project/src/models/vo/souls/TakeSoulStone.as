package models.vo.souls
{
   import com.game.engine.character.ActionState;
   import models.managers.BuffModelManager;
   import models.vo.module.SoulStoneVo;
   import viewers.entitys.man.RoleEntity;
   
   public class TakeSoulStone
   {
      
      public var config:Object;
      
      public var id:Number;
      
      public var time:Number;
      
      public var param:Object;
      
      public var player:RoleEntity;
      
      public var cd:Number = 0;
      
      private var st:SoulStoneVo;
      
      public var playerId:Number;
      
      public var value:Number = 0;
      
      public function TakeSoulStone(param1:RoleEntity, param2:SoulStoneVo, param3:Object)
      {
         var _loc4_:Array = null;
         super();
         time = 0;
         cd = 0;
         this.player = param1;
         this.param = param3;
         this.st = param2;
         this.playerId = param1.Id;
         if(param2.effect == "Buff")
         {
            _loc4_ = param2.number.split(";");
            BuffModelManager.getIns().createBuff(_loc4_,null,1,param1.userVo);
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(st.effect == "Buff")
         {
            _loc1_ = st.number.split(";");
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               BuffModelManager.getIns().delByconfigId(this.player.userVo.entitieId,_loc1_[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         if(param.type == "do1sec")
         {
            if(this.cd > 0)
            {
               this.cd -= param1;
               return;
            }
            if(param.ac)
            {
               if(param.ac != ActionState.getName(player.currentActionState))
               {
                  this.onBreak();
                  return;
               }
            }
            this.time += param1;
            _loc3_ = param.triggers || [];
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc4_];
               if(_loc2_.maxTime)
               {
                  if(this.time >= _loc2_.maxTime)
                  {
                     this.time = _loc2_.maxTime;
                     if(this.param.cd && _loc2_.type == "time")
                     {
                        this.cd = this.param.cd;
                     }
                     this.onMaxTime(_loc2_);
                     this.time = 0;
                  }
               }
               _loc4_++;
            }
         }
      }
      
      protected function onBreak() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         this.cd = 0;
         var _loc2_:Array = param.triggers || [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            if(_loc1_.minTime)
            {
               if(this.time >= _loc1_.minTime)
               {
                  this.onMinTime(_loc1_);
                  if(this.param.cd)
                  {
                     this.cd = this.param.cd;
                  }
               }
            }
            _loc3_++;
         }
         this.time = 0;
      }
      
      protected function onMinTime(param1:Object) : void
      {
      }
      
      protected function onMaxTime(param1:Object) : void
      {
      }
      
      public function ToTrigger() : void
      {
      }
      
      public function onValue0() : void
      {
      }
   }
}

