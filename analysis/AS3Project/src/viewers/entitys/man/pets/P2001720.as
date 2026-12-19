package viewers.entitys.man.pets
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.EBack_Attack;
   
   public class P2001720 extends PetEntity
   {
      
      private var _aoyiSkill:SkillConfigVO;
      
      public function P2001720()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function aoyiSkill() : void
      {
         super.aoyiSkill();
         if(!_aoyiSkill)
         {
            _aoyiSkill = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addAoyiSkill1,396);
      }
      
      private function addAoyiSkill1() : void
      {
         var _loc5_:Vector2D = null;
         var _loc2_:SkillEntity = null;
         var _loc4_:SkillConfigVO = _aoyiSkill.clone();
         _loc4_.x = 0;
         var _loc1_:Vector2D = this.position.clone();
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc3_)
         {
            _loc1_ = _loc3_.position.clone();
         }
         _loc5_ = _loc1_.clone();
         _loc5_.x = _loc5_.x + _aoyiSkill.x;
         _loc2_ = addSKillEntity(_loc4_.assetLink[0],_loc4_,_loc5_,true,this.userVo.campId,1,2,2,-1,EBack_Attack,-1);
         _loc5_ = _loc1_.clone();
         _loc5_.x = _loc5_.x - _aoyiSkill.x;
         _loc2_ = addSKillEntity(_loc4_.assetLink[0],_loc4_,_loc5_,true,this.userVo.campId,1,2,2,-1,EBack_Attack,1);
      }
   }
}

