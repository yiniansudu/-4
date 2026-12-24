package controllers
{
   import models.vo.module.FashionVo;
   import modules.utils.Unify;
   import models.vo.module.ItemVoManager;

   // local-services.swc accepts only ordinary equipment in equip1.
   internal final class OfflineFashion
   {
      private static function slot(item:Object) : String
      {
         if(!item || !item.entityId) return null;
         var config:FashionVo = ItemVoManager.getIns().getFashionVoById(int(item.id));
         if(!config || (config.part != "suit" && config.part != "fashionWeapon")) return null;
         return config.part;
      }

      private static function alreadyWorn(record:Object, entityId:String) : Boolean
      {
         for each(var role:Object in [record.p1, record.p2])
         {
            if(!role || !role.equipments) continue;
            for each(var key:String in ["suit","fashionWeapon"])
            {
               var worn:Object = role.equipments[key];
               if(worn && worn != -1 && worn.entityId == entityId) return true;
            }
         }
         return false;
      }

      public static function recoverBag(record:Object) : void
      {
         if(!record || !record.equipsBag || !record.fashionsBag) return;
         var ordinary:Array = record.equipsBag.items as Array;
         var outfits:Array = record.fashionsBag.items as Array;
         if(!ordinary || !outfits) return;
         for(var i:int = 0; i < ordinary.length; i++)
         {
            var item:Object = ordinary[i];
            if(!item || (item.part != "suit" && item.part != "fashionWeapon") || slot(item) != item.part) continue;
            if(outfits.length >= int(record.fashionsBag.itemCount)) break;
            if(alreadyWorn(record,item.entityId)) continue;
            if(LocalServerPlayerHandler.getObjFromArrayById("entityId",item.entityId,outfits,false)) continue;
            outfits.push(ordinary.splice(i--,1)[0]);
         }
      }

      public static function equip(request:Object) : Object
      {
         var record:Object = LocalServerMethod.curSave;
         if(!record || !record.fashionsBag || !request.entityId) return null;
         var items:Array = record.fashionsBag.items;
         for(var i:int = 0; i < items.length; i++)
         {
            var item:Object = items[i];
            if(!item || item.entityId != request.entityId) continue;
            var part:String = slot(item);
            var key:String = request.pNum == 2 ? "p2" : "p1";
            var player:Object = record[key];
            if(!part || !player || !player.equipments)
               return {code:500,error:"当前角色或时装部位无效"};
            var config:FashionVo = ItemVoManager.getIns().getFashionVoById(int(item.id));
            if(config.roleConditions != Unify.getRoleFrame(player.charID) || alreadyWorn(record,item.entityId))
               return {code:500,error:"请检查时装职业及穿戴状态"};
            var old:Object = player.equipments[part];
            item.part = part;
            items.splice(i,1);
            if(old && old != -1) items.push(old);
            player.equipments[part] = item;
            LocalServerPlayerHandler.refreshRole(key);
            return {code:200,pNum:request.pNum,entityId:item.entityId,buffs:LocalServerPlayerHandler.getCurBuffs()};
         }
         return null;
      }

      public static function visibility(request:Object) : Object
      {
         var player:Object = LocalServerMethod.curSave[request.pNum == 2 ? "p2" : "p1"];
         if(!player || (request.showFashion != 1 && request.showFashion != 2))
            return {code:500,error:"时装显示设置无效"};
         player.showFashion = request.showFashion;
         return {code:200,pNum:request.pNum,showFashion:player.showFashion};
      }
   }
}
