package viewers.entitys.man.skills.szs
{
   import flash.utils.Dictionary;
   import models.managers.ManResourceManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class SZSkill2 extends SkillEntity
   {
      
      public function SZSkill2(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         this._assetDict = ManResourceManager.getIns().getResourceByManId(this.skillConfigVo.id);
         if(!this._assetDict && this.skillConfigVo.parent)
         {
            this._assetDict = ManResourceManager.getIns().getResourceByManId(this.skillConfigVo.parent.id);
         }
         onNormalTextureReady();
      }
      
      override protected function canReleaseSkillParam() : Boolean
      {
         return false;
      }
   }
}

