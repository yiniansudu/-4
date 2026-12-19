package viewers.entitys.man.sw
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import modules.skywars.SWManEntity;
   
   public class E3536 extends SWManEntity
   {
      
      public function E3536()
      {
         super();
         this._maxAttak = 42;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 41 || currentActionState == 42)
         {
            goToDie();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function RelaseSkill(param1:int, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc5_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         if(param1 == 42)
         {
            _loc5_ = skillConfigVo;
            _loc5_.arrow = 1;
            _loc4_ = Vector2D.right;
            _loc4_.angle = Math.random() * 60 / 180 * 3.141592653589793;
            _loc5_.assetLink = ["attack2_1"];
            addSkillEntity(_loc5_,param2,_loc4_,null);
            _loc4_ = Vector2D.right;
            _loc4_.angle = (Math.random() * 60 + 60) / 180 * 3.141592653589793;
            _loc5_.assetLink = ["attack2_2"];
            addSkillEntity(_loc5_,param2,_loc4_,null);
            _loc4_ = Vector2D.right;
            _loc4_.angle = (Math.random() * 60 + 120) / 180 * 3.141592653589793;
            _loc5_.assetLink = ["attack2_3"];
            addSkillEntity(_loc5_,param2,_loc4_,null);
            _loc4_ = Vector2D.right;
            _loc4_.angle = (Math.random() * 60 + 180) / 180 * 3.141592653589793;
            _loc5_.assetLink = ["attack2_1"];
            addSkillEntity(_loc5_,param2,_loc4_,null);
            _loc4_ = Vector2D.right;
            _loc4_.angle = (Math.random() * 60 + 240) / 180 * 3.141592653589793;
            _loc5_.assetLink = ["attack2_2"];
            addSkillEntity(_loc5_,param2,_loc4_,null);
            _loc4_ = Vector2D.right;
            _loc4_.angle = (Math.random() * 60 + 300) / 180 * 3.141592653589793;
            _loc5_.assetLink = ["attack2_3"];
            addSkillEntity(_loc5_,param2,_loc4_,null);
         }
         else
         {
            super.RelaseSkill(param1,param2,param3);
         }
      }
   }
}

