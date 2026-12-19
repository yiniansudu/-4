package models.vo
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EventManager;
   import models.managers.BuffModelManager;
   
   public class UserPropertyVo
   {
      
      public var reduce_hp_damge_per:Number = 1;
      
      public var reduce_hp_damge_petsBuff_per:Number = 1;
      
      public var reduce_debuff_per:Number = 1;
      
      public var reduce_m3027_damge:Number = 1;
      
      public var control1MinMax:Number = 0;
      
      public var currControl1MinCount:Number = 0;
      
      public var currControl1MinTime:Number = 0;
      
      public var currBleedXP:int = 0;
      
      public var current_bleedXPEffectLayer:int = 0;
      
      public var bleedXP_addEffectByXP:Number = 0;
      
      public var bleedXP_effectMaxLayer:int = 0;
      
      public var bleedXP_addEffect_suckBackPercent:Number = 0;
      
      private var userVo:UserVO;
      
      private var buffIds:Array;
      
      private var pet_buffs:Array;
      
      public function UserPropertyVo(param1:Object, param2:UserVO)
      {
         super();
         this.userVo = param2;
         for(var _loc3_:String in param1)
         {
            try
            {
               this[_loc3_] = param1[_loc3_];
            }
            catch(error:Error)
            {
            }
         }
         this.buffIds ||= [];
         this.pet_buffs ||= [];
         if(this.buffIds.length > 0)
         {
            GameFrame.juggler.delayCall(addBuff,33);
         }
      }
      
      public function resetBuff() : void
      {
         if(this.buffIds.length > 0)
         {
            GameFrame.juggler.delayCall(addBuff,33);
         }
      }
      
      private function addBuff() : void
      {
         BuffModelManager.getIns().createBuff(buffIds,null,1,this.userVo);
         EventManager.emit("on_pet_buffs",this.pet_buffs);
         EventManager.emit("on_pet_buffs2",this.userVo);
      }
      
      public function canAddControlBuff() : Boolean
      {
         if(control1MinMax > 0)
         {
            if(isNaN(currControl1MinTime))
            {
               currControl1MinTime = GameFrame.time;
            }
            if(GameFrame.time - currControl1MinTime < 60000 && currControl1MinCount >= control1MinMax)
            {
               return false;
            }
            if(GameFrame.time - currControl1MinTime > 60000)
            {
               currControl1MinTime = GameFrame.time;
               currControl1MinCount = 0;
            }
            currControl1MinCount = currControl1MinCount + 1;
         }
         return true;
      }
      
      public function addXP(param1:int) : void
      {
         if(this.bleedXP_addEffectByXP > 0)
         {
            this.currBleedXP += param1;
            SimpleTextLog.getIns().log2("this.currBleedXP",this.currBleedXP,"当前层数=" + this.current_bleedXPEffectLayer,"总层数=" + this.bleedXP_effectMaxLayer);
            if(this.currBleedXP >= this.bleedXP_addEffectByXP && this.current_bleedXPEffectLayer < this.bleedXP_effectMaxLayer)
            {
               this.currBleedXP -= this.bleedXP_addEffectByXP;
               this.current_bleedXPEffectLayer++;
               this.userVo.updatePropertyByBuff(this.userVo.suckBlood * this.bleedXP_addEffect_suckBackPercent,"suckBlood");
               this.userVo.updatePropertyByBuff(this.userVo.backLash * this.bleedXP_addEffect_suckBackPercent,"backLash");
            }
         }
      }
   }
}

