package modules.backPack
{
   import models.managers.UserModelManager;
   import models.vo.module.PropVo;
   import modules.utils.prop.PropType;

   public final class DirectItemUse
   {
      public static function supports(prop:PropVo) : Boolean
      {
         if(!prop || prop.openModule != "-1" || (!prop.isUse && prop.propType != 99))
         {
            return false;
         }
         const type:int = prop.propType;
         // These backpack actions open another panel, target picker or confirmation.
         switch(type)
         {
            case 8:
            case 19:
            case 27:
            case 29:
            case 30:
            case 37:
            case 44:
            case 50:
            case 75:
            case 95:
            case 96:
               return false;
            case 49:
            case 99:
               if(UserModelManager.getIns().getCurretPlayerInfo().p2)
               {
                  return false;
               }
         }
         return !PropType.isHorsePropTpye(type) && !PropType.isPetFeedTpye(type) &&
                !PropType.isPetFosterTpye(type) && !PropType.isPetSkillPropTpye(type) &&
                !PropType.isWingPropTpye(type);
      }
   }
}
