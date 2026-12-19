package viewers.entitys.man.skills.szs
{
   import flash.utils.Dictionary;
   import models.managers.ManResourceManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class ZYSkill2 extends SkillEntity
   {
      
      public function ZYSkill2(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         this._assetDict = ManResourceManager.getIns().getResourceByManId(this.skillConfigVo.zyId);
         if(!this._assetDict && this.skillConfigVo.parent)
         {
            this._assetDict = ManResourceManager.getIns().getResourceByManId(this.skillConfigVo.parent.zyId);
         }
         onNormalTextureReady();
      }
      
      override protected function canReleaseSkillParam() : Boolean
      {
         return false;
      }
   }
}

