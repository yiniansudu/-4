package controllers
{
   import modules.skill.model.SkillUpgradeModel;

   internal final class OfflinePassive
   {
      public static function applyLevel(req:Object,learning:Boolean,expected:int) : Object
      {
         var id:int = req.skillId;
         if(id < 10001 || id > 10005) return null;
         var save:Object = LocalServerMethod.curSave;
         var role:Object = save["p" + req.pNum];
         var stale:Object = {code:500,error:"技能状态已变化，请重新打开技能面板"};
         if(!role || !(role.fightSkills is Array)) return stale;
         var row:Object;
         for each(var entry:Object in role.fightSkills)
         {
            if(entry.skillId != id) continue;
            if(row != null) return stale;
            row = entry;
         }
         var level:int = row ? row.level : 0;
         var config:Object = SkillUpgradeModel.getIns().getSkillLev(id);
         if(!config || level < 0 || level >= config.maxLevel || learning != (level == 0) || expected != level) return stale;
         if(!(save.spirit >= config.getConsumeSpirit(level + 1))) return {code:500,error:"灵魂不足"};
         var prop:int = config.getPropId(level + 1);
         if(prop > 0)
         {
            var item:Object = LocalServerPlayerHandler.getObjFromArrayById("id",String(prop),save.itemsBag.items,false);
            if(!item || item.count < config.getPropNum(level + 1)) return {code:500,error:"道具不足"};
         }
         if(!row) return LocalServerPlayerHandler.learnSkill(req);
         // The SWC treats even level-zero rows as learned. Upgrade the existing
         // row through its normal debit/attribute refresh, then adapt the reply.
         var result:Object = LocalServerPlayerHandler.upgradeSkill(req);
         if(learning && result.code == 200) result.skill = row;
         return result;
      }
   }
}
