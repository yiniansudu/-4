package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3309 extends MonsterEntity
   {
      
      public function E3309()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = 10, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9);
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc5_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc1_:Number = NaN;
         var _loc4_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc4_)
         {
         }
         var _loc3_:Number = skillConfigVo.shootSpeedX;
         var _loc6_:Array = [37,53,74,92];
         var _loc2_:Array = [7,14,11,8];
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc1_ = 3.141592653589793 * _loc6_[_loc7_] / 180;
            _loc5_ = skillConfigVo.clone();
            _loc5_.shootSpeedX = Math.cos(_loc1_) * _loc3_;
            _loc5_.shootSpeedY = Math.sin(_loc1_) * _loc3_;
            GameFrame.juggler.delayCall(shoot1,_loc2_[_loc7_] * 33,_loc5_);
            _loc7_++;
         }
         super.onBeginSkil();
      }
      
      private function shoot1(param1:SkillConfigVO) : void
      {
         addSKillEntity(param1.assetLink[0],param1,this.position.clone(),true,this.userVo.campId);
      }
   }
}

