package viewers.entitys.man.enemys.skills
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.SkillEntity;
   
   public class E3616_Effect1 extends SkillEntity
   {
      
      private var _isFirst:Boolean = true;
      
      private var _wait:Boolean = false;
      
      public function E3616_Effect1(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function shootEnd() : void
      {
         if(_isFirst == false)
         {
            super.shootEnd();
            return;
         }
         if(_isFirst == true)
         {
            if(!_wait)
            {
               if(this._body)
               {
                  this._body.gravMass = 0;
               }
               clearShoot();
               maxVelocity.y = 0;
               onClearShootAfter();
               setVelocity(0,0);
               _wait = true;
               GameFrame.juggler.delayCall(back,4950);
            }
         }
      }
      
      override public function toIdle() : void
      {
         if(_wait)
         {
            return;
         }
         super.toIdle();
      }
      
      private function back() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         _isFirst = false;
         var _loc2_:SkillConfigVO = getSkillconfig2();
         _loc2_.shootTime = -1;
         _loc2_.shootFrame = -1;
         _loc2_.assetLink = null;
         _loc2_.x = 0;
         _loc2_.y = 0;
         _loc2_.arrow = 0;
         _loc2_.gravity = 0;
         _loc2_.shootTime = 0;
         _loc2_.shootSpeedX = 0;
         _loc2_.shootSpeedY = 0;
         _loc2_.assetLink = ["effect1_2"];
         var _loc1_:SkillEntity = addSKillEntity(_loc2_.assetLink[0],_loc2_,this.position,false,this.userVo.campId);
         this._wait = false;
         this.shootEnd();
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         if(_isFirst == false)
         {
            param1.x *= -1;
            param1.y *= -1;
         }
         super.onShootByVel(param1);
      }
   }
}

