package viewers.entitys.horses
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   import viewers.entitys.horses.skills.DTSkill3;
   import viewers.entitys.man.RoleEntity;
   
   public class DTEntity extends HorseEntity
   {
      
      private var _eff3:Boolean;
      
      private var _eff2:Boolean;
      
      public function DTEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 72)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 12)
            {
               addEffect2_1();
            }
         }
         else if(currentActionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 30)
            {
               addEffect3_1();
            }
         }
      }
      
      private function addEffect2_1() : void
      {
         var _loc2_:int = 0;
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc3_:Vector2D = this.position.clone();
         var _loc1_:int = 540;
         _loc3_.x -= _loc1_ / 2;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            addSKillEntity("effect2_3",skillConfigVo,_loc3_,false,this.userVo.campId,1,2,2,1000);
            _loc3_.x += 180;
            _loc2_++;
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _eff2 = false;
         skillConfigVo.shootThrough = 1;
         skillConfigVo.shootTime = 0;
         skillConfigVo.shootFrame = -1;
         skillConfigVo.arrow = 0;
         skillConfigVo.alone = 1;
         skillConfigVo.x = skillConfigVo.y = 0;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         _eff3 = false;
      }
      
      private function addEffect3_1() : void
      {
         var _loc5_:int = 0;
         var _loc3_:Entity = null;
         var _loc4_:Vector2D = null;
         var _loc1_:DTSkill3 = null;
         if(_eff3)
         {
            return;
         }
         _eff3 = true;
         skillConfigVo.shootThrough = 1;
         skillConfigVo.shootTime = 594;
         skillConfigVo.shootFrame = -1;
         skillConfigVo.arrow = 1;
         skillConfigVo.alone = 1;
         skillConfigVo.x = skillConfigVo.y = 0;
         var _loc2_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_] as RoleEntity;
            if(_loc3_)
            {
               _loc4_ = _loc3_.position.clone();
               if(this.position.subtract(_loc4_).length < 1200)
               {
                  _loc4_.y -= 100;
                  _loc1_ = addSKillEntity("effect3_2",skillConfigVo,_loc4_,false,this.userVo.campId,1,2,2,1000,DTSkill3) as DTSkill3;
                  _loc1_.parentPos = new Vector2D(this.position.x,this.position.y - 120);
                  _loc1_.parent = this;
               }
            }
            _loc5_++;
         }
      }
   }
}

