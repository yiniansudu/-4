package viewers.entitys.man
{
   import models.DragonParamLoader;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   
   public class PetDisplay extends RoleDisplay
   {
      
      public function PetDisplay()
      {
         super();
      }
      
      override protected function getRes() : void
      {
         var _loc2_:* = ManModelManager.getIns().getPetConfigById(roleId);
         if(!_loc2_)
         {
            _loc2_ = ManModelManager.getIns().getHorse(roleId);
         }
         var _loc1_:int = _loc2_.resourcesId;
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         if(_loc3_.resourceType == 12)
         {
            _normalUrl2 = _loc3_.getManBattleURL();
            this._isDragon = true;
            new DragonParamLoader(_normalUrl2,this.onFacComplete);
         }
         else if(_loc3_.resourceType == 13)
         {
            _normalUrl2 = _loc3_.getManBattleURL();
            this._isDragon = true;
            new DragonParamLoader(_normalUrl2,this.onFacComplete,13);
         }
         else
         {
            _normalUrl = _loc3_.getManNormalURL();
         }
      }
      
      public function setNoClick() : void
      {
         this.display.mouseChildren = false;
         this.display.mouseEnabled = false;
      }
      
      override public function reWing() : void
      {
      }
   }
}

