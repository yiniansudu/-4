package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3121 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      public function E3121()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo.clone();
         }
         var _loc4_:Number = Math.cos(1.75 * 3.141592653589793);
         var _loc3_:Number = Math.sin(1.75 * 3.141592653589793);
         var _loc2_:Number = Math.cos(1.25 * 3.141592653589793);
         var _loc1_:Number = Math.sin(1.25 * 3.141592653589793);
         GameFrame.juggler.delayCall(s1,(_skillConfigVo1.shootFrame + 0) * 33,_loc4_ * _skillConfigVo1.shootSpeedX,_loc3_ * _skillConfigVo1.shootSpeedX);
         GameFrame.juggler.delayCall(s1,(_skillConfigVo1.shootFrame + 0) * 33,0,-_skillConfigVo.shootSpeedX);
         GameFrame.juggler.delayCall(s1,(_skillConfigVo1.shootFrame + 0) * 33,_loc2_ * _skillConfigVo1.shootSpeedX,_loc1_ * _skillConfigVo1.shootSpeedX);
         GameFrame.juggler.delayCall(s1,(_skillConfigVo1.shootFrame + 0) * 33,-_skillConfigVo.shootSpeedX,0);
      }
      
      private function s1(param1:Number, param2:Number) : void
      {
         var _loc3_:SkillConfigVO = _skillConfigVo1.clone();
         _loc3_.shootSpeedX = param1;
         _loc3_.shootSpeedY = param2;
         var _loc4_:Vector2D = this.position.clone();
         addSKillEntity(_loc3_.assetLink[0],_loc3_,_loc4_,true,this.userVo.campId);
      }
   }
}

