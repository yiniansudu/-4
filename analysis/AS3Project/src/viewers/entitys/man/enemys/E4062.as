package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class E4062 extends MonsterEntity
   {
      
      private var buffIds:Array;
      
      private var myBuffIds:Array;
      
      private var timeBuffIds:Array;
      
      public function E4062()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:Vector.<ICollide> = undefined;
         var _loc4_:int = 0;
         var _loc2_:RoleEntity = null;
         var _loc3_:int = 0;
         _loc2_ = null;
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.buffIds = this.userVo.configVo.param2.buffIds;
               this.myBuffIds = this.userVo.configVo.param2.myBuffIds;
               this.timeBuffIds = this.userVo.configVo.param2.timeBuffIds;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!this.buffIds)
         {
            this.buffIds = [];
         }
         if(!this.myBuffIds)
         {
            this.myBuffIds = [];
         }
         if(this.buffIds.length > 0)
         {
            _loc1_ = BattleModelManager.getIns().getCamp1();
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc4_] as RoleEntity;
               if(_loc2_)
               {
                  BuffModelManager.getIns().createBuff(this.buffIds,null,1,_loc2_.userVo,this.userVo);
               }
               _loc4_++;
            }
         }
         if(this.myBuffIds.length > 0)
         {
            _loc1_ = BattleModelManager.getIns().getCamp2();
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc3_] as RoleEntity;
               if(_loc2_)
               {
                  BuffModelManager.getIns().createBuff(this.myBuffIds,null,1,_loc2_.userVo,this.userVo);
               }
               _loc3_++;
            }
         }
      }
      
      override public function destory() : void
      {
         BuffModelManager.getIns().delByAttackId(this.userVo.entitieId);
         super.destory();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Vector.<ICollide> = undefined;
         var _loc4_:int = 0;
         var _loc3_:RoleEntity = null;
         super.advanceTime(param1);
         if(this.timeBuffIds)
         {
            _loc5_ = 0;
            while(_loc5_ < this.timeBuffIds.length)
            {
               if(!this.timeBuffIds[_loc5_].currTime)
               {
                  this.timeBuffIds[_loc5_].currTime = this.timeBuffIds[_loc5_].time;
               }
               this.timeBuffIds[_loc5_].currTime -= param1;
               if(this.timeBuffIds[_loc5_].currTime <= 0)
               {
                  _loc2_ = BattleModelManager.getIns().getCamp1();
                  _loc4_ = 0;
                  while(_loc4_ < _loc2_.length)
                  {
                     _loc3_ = _loc2_[_loc4_] as RoleEntity;
                     if(_loc3_)
                     {
                        BuffModelManager.getIns().createBuff(this.timeBuffIds[_loc5_].buffIds,null,1,_loc3_.userVo,this.userVo);
                     }
                     _loc4_++;
                  }
                  this.timeBuffIds[_loc5_].currTime = this.timeBuffIds[_loc5_].time;
               }
               _loc5_++;
            }
         }
      }
   }
}

