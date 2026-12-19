package viewers.entitys.man.pets
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   
   public class P2001010 extends PetEntity
   {
      
      public function P2001010()
      {
         super();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         GameFrame.juggler.delayCall(toSkill2,627);
      }
      
      private function toSkill2() : void
      {
         if(isDie || deleted || this.currentActionState != 72)
         {
            return;
         }
         var _loc3_:Vector2D = this.position.clone();
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0)
         {
            _loc2_ = _loc1_[0];
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(RoleConfigVO(_loc2_.manConfigVo).targetCenter)
            {
               _loc3_.x += _loc2_.direction * RoleConfigVO(_loc2_.manConfigVo).targetCenter.x;
               _loc3_.y -= RoleConfigVO(_loc2_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc2_.manConfigVo).targetCenter.y == 0)
               {
                  _loc3_.y -= 60;
               }
            }
            else
            {
               _loc3_.y -= 60;
            }
            if(this.body)
            {
               this.body.position = new Vec2(_loc3_.x,_loc3_.y);
            }
         }
      }
   }
}

