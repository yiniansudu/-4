package viewers.entitys.man.pets
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class P2001320 extends P2000300
   {
      
      private var _aoyiSkillConfig:SkillConfigVO;
      
      public function P2001320()
      {
         super();
      }
      
      override protected function eff2() : void
      {
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function aoyiSkill() : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc1_:Number = NaN;
         super.aoyiSkill();
         if(!_aoyiSkillConfig)
         {
            _aoyiSkillConfig = skillConfigVo;
         }
         var _loc2_:PlayerEntity = this.getHatredEntity();
         var _loc4_:int = 15;
         if(!_loc2_)
         {
            _loc1_ = 0 * 3.141592653589793;
            _loc3_ = _aoyiSkillConfig.clone();
            _loc3_.shootSpeedY = _loc3_.shootSpeedX * Math.sin(_loc1_);
            _loc3_.shootSpeedX *= Math.cos(_loc1_);
            GameFrame.juggler.delayCall(addeff4_1,_loc4_ * 33 + 0,_loc3_);
            _loc1_ = 0.027777777777777776 * 3.141592653589793;
            _loc3_ = _aoyiSkillConfig.clone();
            _loc3_.shootSpeedY = _loc3_.shootSpeedX * Math.sin(_loc1_);
            _loc3_.shootSpeedX *= Math.cos(_loc1_);
            GameFrame.juggler.delayCall(addeff4_1,_loc4_ * 33 + 396,_loc3_);
            _loc1_ = -0.027777777777777776 * 3.141592653589793;
            _loc3_ = _aoyiSkillConfig.clone();
            _loc3_.shootSpeedY = _loc3_.shootSpeedX * Math.sin(_loc1_);
            _loc3_.shootSpeedX *= Math.cos(_loc1_);
            GameFrame.juggler.delayCall(addeff4_1,_loc4_ * 33 + 792,_loc3_);
            _loc1_ = 0.03611111111111111 * 3.141592653589793;
            _loc3_ = _aoyiSkillConfig.clone();
            _loc3_.shootSpeedY = _loc3_.shootSpeedX * Math.sin(_loc1_);
            _loc3_.shootSpeedX *= Math.cos(_loc1_);
            GameFrame.juggler.delayCall(addeff4_1,_loc4_ * 33 + 1188,_loc3_);
            _loc1_ = 0.03888888888888889 * 3.141592653589793;
            _loc3_ = _aoyiSkillConfig.clone();
            _loc3_.shootSpeedY = _loc3_.shootSpeedX * Math.sin(_loc1_);
            _loc3_.shootSpeedX *= Math.cos(_loc1_);
            GameFrame.juggler.delayCall(addeff4_1,_loc4_ * 33 + 1584,_loc3_);
            _loc1_ = 0.06666666666666667 * 3.141592653589793;
            _loc3_ = _aoyiSkillConfig.clone();
            _loc3_.shootSpeedY = _loc3_.shootSpeedX * Math.sin(_loc1_);
            _loc3_.shootSpeedX *= Math.cos(_loc1_);
            GameFrame.juggler.delayCall(addeff4_1,_loc4_ * 33 + 1980,_loc3_);
         }
         else
         {
            _loc3_ = _aoyiSkillConfig.clone();
            GameFrame.juggler.delayCall(addeff4_12,_loc4_ * 33 + 0,_loc3_);
            GameFrame.juggler.delayCall(addeff4_12,_loc4_ * 33 + 396,_loc3_);
            GameFrame.juggler.delayCall(addeff4_12,_loc4_ * 33 + 792,_loc3_);
            GameFrame.juggler.delayCall(addeff4_12,_loc4_ * 33 + 1188,_loc3_);
            GameFrame.juggler.delayCall(addeff4_12,_loc4_ * 33 + 1584,_loc3_);
            GameFrame.juggler.delayCall(addeff4_12,_loc4_ * 33 + 1980,_loc3_);
         }
      }
      
      private function addeff4_12(param1:SkillConfigVO) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 756)
         {
            return;
         }
         var _loc4_:Vector2D = this.position.clone();
         var _loc3_:PlayerEntity = this.getHatredEntity();
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:Vector2D = new Vector2D(_loc3_.position.x,_loc3_.position.y - 40).subtract(new Vector2D(this.position.x + this.direction * param1.x,this.position.y + param1.y));
         param1.shootSpeedY = Math.sin(_loc2_.angle) * param1.shootSpeedX;
         param1.shootSpeedX = Math.abs(Math.cos(_loc2_.angle) * param1.shootSpeedX);
         addSKillEntity(_aoyiSkillConfig.assetLink[0],param1,_loc4_,true,this.userVo.campId);
      }
      
      private function addeff4_1(param1:SkillConfigVO) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 756)
         {
            return;
         }
         var _loc2_:Vector2D = this.position.clone();
         addSKillEntity(_aoyiSkillConfig.assetLink[0],param1,_loc2_,true,this.userVo.campId);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:PlayerEntity = null;
         if(param1 == "effect2_2")
         {
            _loc14_ = this.getHatredEntity();
            if(_loc14_)
            {
               param3 = _loc14_.position.clone();
            }
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

