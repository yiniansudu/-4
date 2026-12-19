package viewers.entitys.man.pets
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class P2000600 extends PetEntity
   {
      
      private var _aoyiSkill:SkillConfigVO;
      
      public function P2000600()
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
         GameFrame.juggler.delayCall(addAoyiSkill1,693,this.direction * 1);
         GameFrame.juggler.delayCall(addAoyiSkill1,1122,this.direction * -1);
         GameFrame.juggler.delayCall(addAoyiSkill1,1551,this.direction * 1);
         GameFrame.juggler.delayCall(addAoyiSkill1,1980,this.direction * -1);
         GameFrame.juggler.delayCall(addAoyiSkill1,2409,this.direction * 1);
         GameFrame.juggler.delayCall(addAoyiSkill1,2838,this.direction * -1);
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
         var _loc3_:SkillConfigVO = _aoyiSkill.clone();
         var _loc4_:Vector2D = this.position.clone();
         _loc2_ = addSKillEntity(_loc3_.assetLink[0],_loc3_,_loc4_,false,this.userVo.campId,1,2,2,-1,null,param1);
      }
   }
}

