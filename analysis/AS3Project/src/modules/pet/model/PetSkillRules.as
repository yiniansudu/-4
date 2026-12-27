package modules.pet.model
{
   public class PetSkillRules
   {
      public static function getLearnableSkillIds(config:Object) : Array
      {
         var ids:Array = [];
         if(!config) return ids;
         var nativeIds:Array = String(config.skillId).split(",");
         for each(var row:Object in PetModelManager.getIns().petSkillConfigVos)
         {
            if(row.id <= 0) continue;
            if(row.type == 1 || nativeIds.indexOf(String(row.id)) >= 0)
            {
               if(ids.indexOf(int(row.id)) < 0) ids.push(int(row.id));
            }
         }
         var aoyiSkill:int = int(config.aoyiSkill);
         if(aoyiSkill > 0 && ids.indexOf(aoyiSkill) < 0) ids.push(aoyiSkill);
         return ids;
      }

      public static function isRandomLearnCandidate(row:Object, config:Object, type:int) : Boolean
      {
         var nativeIds:Array = String(config.skillId).split(",");
         return row.type == 1 ? type == 0 : nativeIds.indexOf(String(row.id)) >= 0;
      }
   }
}
