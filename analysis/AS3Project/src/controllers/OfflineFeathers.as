package controllers
{
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.wing.FeatherVo;

   internal final class OfflineFeathers
   {
      private static var preview:Object;

      // The legacy service returns the same object it appends to the bag.
      // Repair before building ItemVos (including the login snapshot).
      private static var previousBag:Array;
      private static var previousLength:int;
      private static var previousLast:Object;

      public static function ensureIds(save:Object, login:Boolean) : void
      {
         if(!save || !save.featherBag || !(save.featherBag.items is Array)) return;
         var bag:Array = save.featherBag.items;
         var last:Object = bag.length ? bag[bag.length-1] : null;
         if(!login && bag === previousBag && previousLength == bag.length && previousLast === last) return;
         var reserved:Object = {};
         var seen:Object = {};
         var f:Object;
         var serial:int = 0;
         if(save.wingList)
         {
            for each(var side:String in ["p1","p2"])
            {
               if(!(save.wingList[side] is Array)) continue;
               for each(var wing:Object in save.wingList[side])
               {
                  if(!wing || !wing.featherInfo) continue;
                  for each(f in wing.featherInfo)
                     if(f && f.entityId) reserved["#"+f.entityId] = seen["#"+f.entityId] = true;
               }
            }
         }
         for each(f in bag)
            if(f && f.entityId) reserved["#"+f.entityId] = true;
         for each(f in bag)
         {
            if(!f) continue;
            if(!f.entityId || seen["#"+f.entityId])
            {
               var fresh:String;
               do { fresh = "feather-" + new Date().getTime() + "-" + (++serial); }
               while(reserved["#"+fresh]);
               f.entityId = fresh;
               reserved["#"+fresh] = true;
            }
            seen["#"+f.entityId] = true;
         }
         previousBag = bag;
         previousLength = bag.length;
         previousLast = last;
      }

      public static function handle(action:String, request:Object) : Object
      {
         switch(action)
         {
            case "disassembledFeather": return resolve(request,false);
            case "oneKeyDisassembledFeather": return resolve(request,true);
            case "tryResetFeather": return wash(request,false);
            case "resetFeather": return wash(request,true);
            case "confirmResetFeather": return confirm(request);
         }
         return null;
      }

      private static function resolve(request:Object, batch:Boolean) : Object
      {
         var bag:Array = LocalServerMethod.curSave.featherBag.items;
         var manager:ItemVoManager = ItemVoManager.getIns();
         var allowed:Array = CommonConfig.featherResolveQuality.split(";");
         var selected:Array = [];
         if(batch)
         {
            for each(var value:* in request.qualitys)
               if(allowed.indexOf(String(value)) >= 0) selected.push(int(value));
         }
         var indices:Array = [];
         var removed:Array = [];
         var totals:Object = {};
         var seen:Object = {};
         for(var i:int = bag.length - 1; i >= 0; --i)
         {
            var item:Object = bag[i];
            if(!item.entityId) continue;
            if(seen["#"+item.entityId]) return {code:500,error:"羽毛编号重复，已取消分解"};
            seen["#"+item.entityId] = true;
            var config:FeatherVo = manager.getFeatherVoById(item.id);
            if(!config || config.resolveNum <= 0 || !manager.getPropVoById(config.washItemId)) continue;
            if(batch ? selected.indexOf(config.quality) < 0 : item.entityId != request.eId) continue;
            indices.push(i);
            removed.push(item.entityId);
            totals[config.washItemId] = int(totals[config.washItemId]) + config.resolveNum;
         }
         if(!removed.length) return {code:500,error:"没有可分解的羽毛"};
         for each(i in indices) bag.splice(i,1);
         var added:Array = [];
         for(var key:String in totals)
         {
            var reward:Object = LocalServerEquipHandler.addItem(int(key),totals[key]);
            reward.itemType = "item";
            added.push(reward);
         }
         return {code:200,addItems:added,removeItems:removed,eId:removed[0],
            addItemId:added[0].id,addNum:added[0].count};
      }

      // Locks count only towards their own pool. Never mutate the request or
      // create a temporary inventory item while presenting the two choices.
      private static function roll(pool:Array, count:int, locks:Array, original:Object,
                                   config:FeatherVo, result:Object, keys:Array) : Boolean
      {
         var candidates:Array = [];
         for each(var key:String in pool)
         {
            result[key] = 0;
            if(locks.indexOf(key) >= 0)
            {
               if(!(Number(original[key]) > 0)) return false;
               result[key] = original[key];
               keys.push(key);
               count--;
            }
            else candidates.push(key);
         }
         if(count < 0 || count > candidates.length) return false;
         while(count-- > 0)
         {
            key = candidates.splice(int(Math.random() * candidates.length),1)[0];
            var range:Array = String(config[key]).split(";");
            result[key] = LocalServerEquipHandler.randMain(Number(range[0]),Number(range[1]),0);
            if(!(result[key] > 0)) return false;
            keys.push(key);
         }
         return true;
      }

      private static function wash(request:Object, immediate:Boolean) : Object
      {
         preview = null;
         var save:Object = LocalServerMethod.curSave;
         var side:String = request.pNum == 2 ? "p2" : "p1";
         var wings:Array = save.wingList[side];
         var wing:Object;
         for each(var w:Object in wings) if(w.id == request.wingId) wing = w;
         var invalid:Object = {code:500,error:"羽毛或锁定属性已改变"};
         if(!wing) return invalid;
         var old:Object;
         for each(var f:Object in wing.featherInfo)
            if(f.pos == request.pos && f.entityId == request.eId) old = f;
         if(!old) return invalid;
         var config:FeatherVo = ItemVoManager.getIns().getFeatherVoById(old.id);
         if(!config) return invalid;
         var locks:Array = request.lockAttrArray || [];
         var keys:Array = [];
         var next:Object = {};
         for(var k:String in old) next[k] = old[k];
         if(!roll(config.attributeDetails.split(";"),config.attributeNum,locks,old,config,next,keys)) return invalid;
         if(config.attributeNum2 > 0 &&
            !roll(config.attributeDetails2.split(";"),config.attributeNum2,locks,old,config,next,keys)) return invalid;
         for each(k in locks) if(keys.indexOf(k) < 0) return invalid;
         next.attributeDetails = keys.join(";");
         // Match the offline service: previews never debit inventory.
         preview = {save:save,side:side,wing:wing,old:old,next:next};
         if(immediate) confirm({isReplace:1});
         return {code:200,wing:wing,pNum:request.pNum,oldFeather:old,newFeather:next,
                 feather:immediate ? next : old,subItemId:config.washItemId,subNum:0,
                 resetFeatherNum:1};
      }

      private static function confirm(request:Object) : Object
      {
         var p:Object = preview;
         preview = null;
         if(!p || p.save !== LocalServerMethod.curSave || p.save.wingList[p.side].indexOf(p.wing) < 0 ||
            p.wing.featherInfo.indexOf(p.old) < 0) return {code:500,error:"洗炼预览已失效"};
         if(request.isReplace == 1) p.wing.featherInfo[p.wing.featherInfo.indexOf(p.old)] = p.next;
         return {code:200,wing:p.wing,pNum:p.side == "p2" ? 2 : 1,feather:request.isReplace == 1 ? p.next : p.old};
      }
   }
}
