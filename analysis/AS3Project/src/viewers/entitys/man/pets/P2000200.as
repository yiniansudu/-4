package viewers.entitys.man.pets
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class P2000200 extends PetEntity
   {
      
      private var _aoyiSkill:SkillConfigVO;
      
      public function P2000200()
      {
         super();
      }
      
      override protected function aoyiSkill() : void
      {
         super.aoyiSkill();
         if(!_aoyiSkill)
         {
            _aoyiSkill = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addAoyiSkill1,726,this.direction * 1);
         GameFrame.juggler.delayCall(addAoyiSkill1,1353,this.direction * -1);
         GameFrame.juggler.delayCall(addAoyiSkill1,1980,this.direction * 1);
      }
      
      private function addAoyiSkill1(param1:int) : void
      {
         var _loc2_:SkillEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 756)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _aoyiSkill.clone();
         var _loc5_:Vector2D = this.position.clone();
         var _loc3_:PlayerEntity = this.getHatredEntity();
         if(_loc3_)
         {
            _loc5_.x = _loc3_.position.x;
         }
         _loc2_ = addSKillEntity(_loc4_.assetLink[0],_loc4_,_loc5_,false,this.userVo.campId,1,2,2,-1,null,param1);
      }
   }
}

