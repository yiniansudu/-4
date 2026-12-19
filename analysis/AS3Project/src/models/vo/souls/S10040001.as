package models.vo.souls
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.MathUtils;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.module.SoulStoneVo;
   import viewers.entitys.man.RoleEntity;
   
   public class S10040001 extends TakeSoulStone
   {
      
      public function S10040001(param1:RoleEntity, param2:SoulStoneVo, param3:Object)
      {
         super(param1,param2,param3);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(this.cd > 0)
         {
            this.cd -= param1;
            if(this.cd < 0)
            {
               this.cd = 0;
            }
         }
      }
      
      override public function ToTrigger() : void
      {
         var _loc10_:int = 0;
         var _loc2_:Object = null;
         var _loc4_:Array = null;
         var _loc6_:BuffVO = null;
         var _loc9_:Number = NaN;
         var _loc1_:Number = NaN;
         if(this.cd > 0)
         {
            return;
         }
         var _loc5_:Number = BattleModelManager.getIns().getGameTimer() - player.userVo.lastHurtedTime;
         var _loc3_:int = int(param.minTime || 0);
         var _loc7_:int = int(param.maxTime || 2147483647);
         var _loc8_:Array = param.triggers || [];
         _loc10_ = 0;
         while(_loc10_ < _loc8_.length)
         {
            _loc2_ = _loc8_[_loc10_];
            _loc4_ = _loc2_.addBuff;
            if(_loc5_ >= _loc3_)
            {
               if(_loc5_ > _loc7_)
               {
                  _loc5_ = _loc7_;
               }
               _loc5_ /= 1000;
               BuffModelManager.getIns().createBuff(_loc4_,null,1,this.player.userVo);
               _loc6_ = BuffModelManager.getIns().getManBuffById(this.player.entitieId,_loc4_[0]);
               _loc1_ = _loc9_ = _loc5_ * BuffModelManager.getIns().getBuffById(_loc4_[0]).attributeV1;
               _loc1_ = MathUtils.decimal(_loc1_,3);
               _loc6_.value = _loc1_;
               player.userVo.updatePropertyBySoul(_loc1_,"dmgRate");
            }
            _loc10_++;
         }
         this.cd = this.param.cd;
         SimpleTextLog.getIns().log2("距离上次被打时间=" + _loc5_);
      }
   }
}

