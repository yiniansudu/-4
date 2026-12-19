package viewers.entitys.man.skills.szs
{
   import flash.utils.Dictionary;
   import models.managers.ManResourceManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class SZSkill extends SkillEntity
   {
      
      public function SZSkill(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         this._assetDict = ManResourceManager.getIns().getResourceByManId(this.skillConfigVo.id);
         onNormalTextureReady();
      }
      
      override protected function canReleaseSkillParam() : Boolean
      {
         return true;
      }
   }
}

