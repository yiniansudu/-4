package
{
   import com.game.utils.Vector2D;
   import flash.events.*;
   import flash.net.*;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseInfoVo;
   import models.vo.module.ItemVoManager;
   import modules.horse.model.HorseModelManager;
   import modules.pet.model.PetModelManager;
   import modules.petPk.model.PetPkModelManager;
   import models.managers.SkillModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.ItemPart;
   import org.puremvc.as3.patterns.facade.Facade;
   import viewers.entitys.man.PlayerEntity;
   
   public class LocalServerAnimalHandler
   {
      
      public function LocalServerAnimalHandler()
      {
         super();
      }
      
      public static function updateHorseLevel(pickExp:int, horseSelect:Object = null) : *
      {
         gainExperience(horseSelect || getNowHorse(),pickExp,false);
      }

      private static function gainExperience(animal:Object, amount:int, isPet:Boolean) : void
      {
         if(!animal || amount <= 0) return;
         var limit:int = Math.min(200,int(LocalServerMethod.curSave.p1.level));
         if(animal.level >= limit) return;
         var total:Number = int(animal.exp) + Number(amount);
         var learned:Array = [];
         var cfg:Object = isPet ? ManModelManager.getIns().getPetConfigById(animal.id) :
            ManModelManager.getIns().getManById(animal.id,ManType.HORSE);
         if(!cfg) return;
         var chances:Array = isPet ? [] : String(cfg.openProbability).split(";");
         var initial:int = animal.level;
         while(animal.level < limit)
         {
            var row:Object = isPet ? PetModelManager.getIns().getPetExpById(animal.level) :
               ItemVoManager.getIns().getHorseExpVoByLevel(animal.level);
            if(!row || int(row.upgradeEXP) <= 0 || total < int(row.upgradeEXP)) break;
            total -= int(row.upgradeEXP);
            animal.level++;
            if(isPet)
            {
               if(Math.random() < cfg.levelUpSkillProbability)
                  recordLearned(addPetSkill(animal,1),learned);
            }
            else
            {
               for(var i:int = 0; i < chances.length && i < 5; i++)
               {
                  var id:int = int(cfg["effect" + (i+1)]);
                  if(id > 0 && animal.level >= int(cfg["openEffect" + (i+1)]) &&
                     !known(animal,id) && Math.random() < Number(chances[i]))
                     recordLearned(learn(animal,id),learned);
               }
            }
         }
         animal.exp = animal.level >= limit ? 0 : total;
         if(isPet) refreshPet(animal);
         else refreshHorse(animal);
         if(initial != animal.level)
         {
            var message:String = cfg.name + "升至" + animal.level + "级";
            if(learned.length) message += "，领悟了" + learned.join("、");
            CreateComponent.createAutoWarnBar(message);
         }
      }

      private static function recordLearned(skill:Object, names:Array) : void
      {
         if(!skill) return;
         var row:Object = SkillModelManager.getIns().getSkillConfigVOByID(skill.skillId);
         names.push(row ? row.name : String(skill.skillId));
      }

      private static function known(animal:Object, id:int) : Object
      {
         if(animal && animal.fightSkills)
            for each(var skill:Object in animal.fightSkills)
               if(int(skill.skillId) == id) return skill;
         return null;
      }

      private static function learn(animal:Object, id:int, passive:Boolean = false) : Object
      {
         if(id <= 0 || known(animal,id)) return null;
         var skill:Object = {skillId:id,level:1,type:passive ? "passive" : "atk"};
         if(!animal.fightSkills) animal.fightSkills = [];
         animal.fightSkills.push(skill);
         return skill;
      }

      private static function stock(id:int, amount:int = 1) : Boolean
      {
         if(id <= 0 || amount <= 0) return false;
         var item:Object = LocalServerPlayerHandler.getObjFromArrayById("id",String(id),LocalServerMethod.curSave.itemsBag.items,false);
         return item && int(item.count) >= amount;
      }

      private static function talent(pet:Object) : int
      {
         return pet.fosters ? int(pet.fosters[0])+int(pet.fosters[1])+int(pet.fosters[2]) : 0;
      }

      public static function refreshHorse(horseSelect:Object = null) : *
      {
         LocalHold.show("刷新坐骑数据");
         var horse:* = horseSelect != null ? horseSelect : getNowHorse();
         if(horse != null)
         {
            LocalHold.show("根据资质获取 生命 攻击 防御");
            var configVo:Object = ManModelManager.getIns().getManById(horse.id,ManType.HORSE).clone().cloneToObject();
            var num1:int = 0;
            num1 = Math.round(configVo["hpMax"] + horse["hpQualification"] * 0.525 * (Number(horse.level) - 1));
            horse["hpMax"] = num1;
            num1 = Math.round(configVo["atk"] + horse["atkQualification"] * 0.0175 * (Number(horse.level) - 1));
            horse["atk"] = num1;
            num1 = Math.round(configVo["phyDef"] + horse["defQualification"] * 0.0035 * (Number(horse.level) - 1));
            horse["phyDef"] = num1;
            LocalHold.show("更新兽魂加成");
            horse["lucky"] = 0;
            horse["critical"] = 0;
            horse["hit"] = 0;
            if(horse.hasOwnProperty("horseSoul"))
            {
               var soulItem:Object = null;
               for(var i in horse.horseSoul)
               {
                  soulItem = horse.horseSoul[i];
                  for(var j in soulItem)
                  {
                     if(j != "exp" && j != "level")
                     {
                        horse[j] += Number(soulItem[j]);
                     }
                  }
               }
            }
         }
      }
      
      public static function getNowHorse() : *
      {
         LocalHold.show("获取当前出战的坐骑");
         var curSave:Object = LocalServerMethod.curSave;
         if(!curSave.horseList || !curSave.horseList.horses)
         {
            curSave.horseList = {"horses":[]};
            return null;
         }
         var i:int = 0;
         while(i < curSave.horseList.horses.length)
         {
            var horse:* = curSave.horseList.horses[i];
            if(horse.status == 1)
            {
               return horse;
            }
            i++;
         }
         return null;
      }
      
      public static function catchHorse(param:Object) : *
      {
         var ret:Object = new Object();
         ret.code = 200;
         ret.cType = param.cType;
         LocalHold.show("根据关卡查询是什么坐骑");
         var LevelConfig:* = LevelModelManager.getIns().getLevelByID(param.copyId);
         if(LevelConfig.horseId)
         {
            ret.horse = addHorse(LevelConfig.horseId);
         }
         LocalHold.showMsg("更新存档数据完成,开始返回数据");
         return ret;
      }
      
      public static function statusHorse(param:Object, status:int, playerNum:int = 1) : *
      {
         LocalHold.show("设置是否出战 - 玩家" + playerNum);
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         ret.status = status == 1 ? playerNum : 0;
         if(!curSave.horseList)
         {
            curSave.horseList = {"horses":[]};
         }
         if(!curSave.horseList.horses)
         {
            curSave.horseList.horses = [];
         }
         if(!LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.horseList.horses,false))
            return {code:500,error:"未找到出战目标"};
         var i:int = 0;
         while(i < curSave.horseList.horses.length)
         {
            var horse:* = curSave.horseList.horses[i];
            if(horse.entityId == param.entityId)
            {
               horse.status = status == 1 ? playerNum : 0;
            }
            else if(status == 1 && horse.status == playerNum)
            {
               horse.status = 0;
            }
            i++;
         }
         return ret;
      }
      
      public static function addMonster(id:int) : *
      {
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         var _loc3_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(_loc2_.entitieId) as PlayerEntity;
         if(!_loc3_)
         {
            return;
         }
         var _loc11_:Vector2D = new Vector2D(_loc3_.position.x + 400,_loc3_.position.y - 40);
         var _loc10_:MonsterConfigVO = ManModelManager.getIns().getManById(id,"monster") as MonsterConfigVO;
         var _loc7_:UserVO = null;
         _loc10_.clone();
         _loc7_ = UserVO.buildFrom(_loc10_);
         _loc7_.type = _loc10_.getType();
         _loc7_.charID = _loc10_.id;
         _loc7_.configVo = _loc10_;
         _loc7_.enabled = true;
         Facade.getInstance().sendNotification("addMonster",{
            "userVo":_loc7_,
            "pos":_loc11_,
            "birthId":-1,
            "scaleX":_loc3_.direction
         });
      }
      
      public static function addHorse(id:int, register:Boolean = true) : *
      {
         var curSave:Object = LocalServerMethod.curSave;
         LocalHold.showMsg("添加坐骑");
         var horse:Object = ManModelManager.getIns().getManById(id,ManType.HORSE).clone().cloneToObject();
         horse.level = 1;
         horse.entityId = "horse-" + new Date().getTime();
         LocalHold.show("修改资质");
         var qualificationArr:Array = ["hpQualification","atkQualification","defQualification"];
         var splitArr:Array = [];
         var i:int = 0;
         var isMax:Boolean = Math.random() > 0.5 ? true : false;
         while(i < qualificationArr.length)
         {
            splitArr = horse[qualificationArr[i]].split(";");
            horse[qualificationArr[i]] = LocalServerEquipHandler.randMain(Number(splitArr[0]),Number(splitArr[1]),0);
            if(isMax)
            {
               horse[qualificationArr[i]] = Number(splitArr[1]);
            }
            i++;
         }
         horse = LocalServerEquipHandler.cloneObject(horse);
         if(register) curSave.horseList.horses.push(horse);
         return horse;
      }
      
      public static function swapHorseSoul(param:Object) : *
      {
         LocalHold.showMsg("转移兽魂");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var horse1:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId1,curSave.horseList.horses,false);
         var horse2:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId2,curSave.horseList.horses,false);
         horse2.horseSoul = horse1.horseSoul;
         horse1.horseSoul = {};
         refreshHorse(horse1);
         refreshHorse(horse2);
         ret.horse1 = horse1;
         ret.horse2 = horse2;
         LocalHold.showMsg("扣除1000点券");
         LocalHold.saveInfo[9].gem -= 1000;
         ret.gem = LocalHold.saveInfo[9].gem;
         return ret;
      }
      
      public static function consecrate(param:Object) : *
      {
         LocalHold.showMsg("兽魂");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var horse:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.horseList.horses,false);
         if(!horse.hasOwnProperty("horseSoul"))
         {
            horse.horseSoul = {};
         }
         if(!horse.horseSoul.hasOwnProperty("" + param.id))
         {
            horse.horseSoul["" + param.id] = {
               "exp":0,
               "level":0
            };
         }
         LocalHold.showMsg("判断是否有材料");
         var vos:Array = Unify.vos("HorseSoul.xml");
         var i:int = 0;
         var config:Object = new Object();
         while(i < vos.length)
         {
            config = vos[i];
            if(config.id == param.id)
            {
               break;
            }
            i++;
         }
         if(!LocalServerEquipHandler.checkItem(config.propId,1))
         {
            ret.code = 500;
            ret.error = "材料不足!";
            return ret;
         }
         LocalHold.showMsg("处理升级");
         var soulConfig:Object = horse.horseSoul["" + param.id];
         soulConfig.exp += 800;
         var needExp:int = int(config.expT.split(";")[soulConfig.level]);
         if(needExp == 0)
         {
            ret.code = 500;
            ret.error = "已满级!";
            return ret;
         }
         if(soulConfig.exp >= needExp)
         {
            soulConfig.exp -= needExp;
            var _loc12_:Object = soulConfig;
            var _loc13_:Number = Number(_loc12_.level) + 1;
            _loc12_.level = _loc13_;
            var attributeTArray:Array = config.attributeT.split(";");
            var attributVArray:Array = config.attributV.split(";");
            i = 0;
            while(i < attributeTArray.length)
            {
               soulConfig[attributeTArray[i]] = Number(attributVArray[i].split(",")[soulConfig.level]);
               i++;
            }
            refreshHorse(horse);
         }
         ret.removeItems = [];
         ret.removeItems.push(LocalServerEquipHandler.addItem(config.propId,-1));
         ret.itemId = config.propId;
         ret.horse = horse;
         ret.isAddExp = 800;
         ret.addExp = 800;
         return ret;
      }
      
      // Build a detached replacement. Do not remove the old instance or spend
      // materials until the target and its skills are ready.
      private static function inheritAnimal(old:Object, next:Object, before:String, after:String, fields:Array) : void
      {
         for each(var field:String in fields.concat(["entityId","level","exp","status","equipments","lock","newName"]))
            if(old.hasOwnProperty(field)) next[field] = old[field];
         var ids:Array = before.split(/[,;]/);
         var mapped:Array = after.split(/[,;]/);
         next.fightSkills = [];
         for each(var skill:Object in old.fightSkills)
         {
            var copy:Object = LocalServerPlayerHandler.cloneObject(skill);
            var index:int = ids.indexOf(String(skill.skillId));
            if(index >= 0 && int(mapped[index]) > 0) copy.skillId = int(mapped[index]);
            next.fightSkills.push(copy);
         }
      }

      public static function horseSpecialEvolution(param:Object) : *
      {
         var horses:Array = LocalServerMethod.curSave.horseList.horses;
         var old:Object = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,horses,false);
         if(!old) return {code:500,error:"找不到坐骑"};
         var cfg:Object = ManModelManager.getIns().getManById(old.id,ManType.HORSE);
         if(cfg.devHorseId <= 0 || old.level < cfg.evolveLevel)
            return {code:500,error:"未满足坐骑进阶条件"};
         var target:Object = ManModelManager.getIns().getManById(cfg.devHorseId,ManType.HORSE);
         var price:int = int(param.ticket) == 1 ? int(cfg.evoTicket) : 0;
         if(!target || !stock(cfg.evoItemId,cfg.evoItemNum) || (price > 0 && !(LocalHold.saveInfo[9].gem >= price)))
            return {code:500,error:"进阶材料或点券不足"};
         var next:Object = addHorse(cfg.devHorseId,false);
         inheritAnimal(old,next,String(cfg.skillId),String(cfg.devSkillId),["horseSoul","fatigue"]);
         for each(var key:String in ["hpQualification","atkQualification","defQualification"])
         {
            var range:Array = String(cfg[key+"Add"]).split(";");
            var delta:int = price ? int(target[key+"Max"])-int(cfg[key+"Max"]) :
               int(range[0])+int(Math.random()*(int(range[1])-int(range[0])+1));
            next[key] = Math.min(int(target[key+"Max"]),int(old[key])+delta);
         }
         refreshHorse(next);
         var ret:Object = {code:200,entityId:old.entityId,horse:next,
            removeItems:[{id:cfg.evoItemId,num:cfg.evoItemNum}]};
         ret.item = LocalServerEquipHandler.addItem(cfg.evoItemId,-cfg.evoItemNum);
         if(price)
         {
            LocalHold.saveInfo[9].gem -= price;
            ret.gem = LocalHold.saveInfo[9].gem;
         }
         horses[horses.indexOf(old)] = next;
         return ret;
      }

      public static function learnHorseSpecialSkill(param:Object) : *
      {
         return unlockHorse(param,true);
      }

      public static function learnHorseSkill(param:Object) : *
      {
         return unlockHorse(param,false);
      }

      private static function unlockHorse(param:Object, special:Boolean) : Object
      {
         var horse:Object = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,LocalServerMethod.curSave.horseList.horses,false);
         var slot:int = int(param.num);
         if(!horse || (!special && (slot < 1 || slot > 5))) return {code:500,error:"坐骑技能栏无效"};
         var cfg:Object = ManModelManager.getIns().getManById(horse.id,ManType.HORSE);
         var id:int = special ? cfg.aoyiSkill : cfg["effect"+slot];
         var item:int = special ? cfg.aoyiItemId : String(cfg.openEffect).split(";")[slot-1];
         var count:int = special ? cfg.aoyiItemNum : String(cfg.propNum).split(";")[slot-1];
         if(id <= 0 || known(horse,id) || (!special && horse.level < cfg["openEffect"+slot]))
            return {code:500,error:"该技能已学习或未开放"};
         if(!stock(item,count)) return {code:500,error:"解锁材料不足"};
         param.skill = learn(horse,id);
         param.itemId = item;
         param.item = LocalServerEquipHandler.addItem(item,-count);
         param.code = 200;
         return param;
      }

      public static function useHorseProp(param:Object) : *
      {
         LocalHold.showMsg("使用坐骑道具");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = new Object();
         ret.itemId = param.itemId;
         ret.entityId = param.entityId;
         ret.code = 200;
         var itemConfig:* = ItemVoManager.getIns().getPropVoById(param.itemId);
         var horse:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.horseList.horses,false);
         if(itemConfig == null || horse == null)
         {
            ret.code = 500;
            ret.error = "未查询到相关坐骑!";
            return ret;
         }
         if(!stock(param.itemId) || ((itemConfig.propType == 35 || itemConfig.propType == 350) && horse.level >= curSave.p1.level))
            return {code:500,error:"道具不足或坐骑等级已达上限"};
         ret.horse = horse;
         LocalHold.showMsg("使用物品类别: " + itemConfig.propType);
         switch(itemConfig.propType)
         {
            case 35:
               LocalHold.show("使用宠物经验青团");
               var addExp:* = Number(itemConfig.attributV1);
               updateHorseLevel(addExp,horse);
               break;
            case 350:
               LocalHold.show("使用宠物经验米糍");
               addExp = itemConfig.attributV4.split(";")[curSave.p1.level - 1];
               updateHorseLevel(addExp,horse);
         }
         ret.item = LocalServerEquipHandler.addItem(param.itemId,-1);
         return ret;
      }
      
      public static function unEquipHorse(param:Object) : *
      {
         LocalHold.showMsg("移除坐骑装备");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var horse:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.hEntityId,curSave.horseList.horses,false);
         if(horse == null)
         {
            ret.code = 500;
            ret.error = "数据出错!";
            return ret;
         }
         if(!horse.equipments || !horse.equipments[param.part] || !horse.equipments[param.part].entityId)
            return {code:500,error:"该部位没有装备"};
         var item:Object = LocalServerPlayerHandler.cloneObject(horse.equipments[param.part]);
         horse.equipments[param.part] = null;
         LocalHold.showMsg("移除装备类型: " + ItemPart.getPartName(item.part));
         var items:* = LocalServerMethod.getEquipBag(item.part);
         items.push(item);
         ret.eEntityId = item.entityId;
         return ret;
      }
      
      public static function equipHorse(param:Object) : *
      {
         LocalHold.showMsg("装备坐骑");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var horse:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.hEntityId,curSave.horseList.horses,false);
         var item:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.eEntityId,curSave.equipsBag.items,false);
         if(horse == null || item == null || "gear necklace saddle shoe".split(" ").indexOf(item.part) < 0)
         {
            ret.code = 500;
            ret.error = "数据出错!";
            return ret;
         }
         LocalServerPlayerHandler.getObjFromArrayById("entityId",param.eEntityId,curSave.equipsBag.items);
         if(!horse.equipments)
         {
            horse.equipments = new Object();
         }
         var items:* = LocalServerMethod.getEquipBag(item.part);
         LocalHold.showMsg("装备装备类型: " + item.part);
         if(horse.equipments[item.part] && horse.equipments[item.part] != null && horse.equipments[item.part] != -1)
         {
            items.push(LocalServerPlayerHandler.cloneObject(horse.equipments[item.part]));
         }
         horse.equipments[item.part] = item;
         ret.horse = horse;
         return ret;
      }
      
      public static function updatePetLevel(pickExp:int, petSelect:Object = null) : *
      {
         gainExperience(petSelect || getNowPet(),pickExp,true);
      }

      public static function refreshPet(petSelect:Object = null) : *
      {
         LocalHold.show("刷新宠物数据");
         var pet:* = petSelect != null ? petSelect : getNowPet();
         if(pet != null)
         {
            LocalHold.show("根据资质获取 生命 攻击 防御");
            var configVo:Object = ManModelManager.getIns().getManById(pet.id,"").clone().cloneToObject();
            var num1:int = 0;
            num1 = Math.round(configVo["hpMax"] + pet["hpQualification"] * 0.445 * (Number(pet.level) - 1));
            pet["hpMax"] = num1;
            num1 = Math.round(configVo["atk"] + pet["atkQualification"] * 0.015 * (Number(pet.level) - 1));
            pet["atk"] = num1;
            num1 = Math.round(configVo["phyDef"] + pet["defQualification"] * 0.003 * (Number(pet.level) - 1));
            pet["phyDef"] = num1;
         }
      }
      
      public static function getNowPet() : *
      {
         LocalHold.show("获取当前出战的宠物");
         var curSave:Object = LocalServerMethod.curSave;
         if(!curSave.petList || !curSave.petList.pets)
         {
            curSave.petList = {"pets":[]};
            return null;
         }
         var i:int = 0;
         while(i < curSave.petList.pets.length)
         {
            var pet:* = curSave.petList.pets[i];
            if(pet.status == 1)
            {
               return pet;
            }
            i++;
         }
         return null;
      }
      
      public static function catchPet(param:Object) : *
      {
         var ret:Object = new Object();
         ret.code = 200;
         ret.pet = addPet(param.pId);
         LocalHold.showMsg("更新存档数据完成,开始返回数据");
         return ret;
      }
      
      public static function statusPet(param:Object, status:int, playerNum:int = 1) : *
      {
         LocalHold.show("设置是否出战 - 玩家" + playerNum);
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         ret.status = status == 1 ? playerNum : 0;
         if(!curSave.petList)
         {
            curSave.petList = {"pets":[]};
         }
         if(!curSave.petList.pets)
         {
            curSave.petList.pets = [];
         }
         if(!LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.petList.pets,false))
            return {code:500,error:"未找到出战目标"};
         var i:int = 0;
         while(i < curSave.petList.pets.length)
         {
            var pet:* = curSave.petList.pets[i];
            if(pet.entityId == param.entityId)
            {
               pet.status = status == 1 ? playerNum : 0;
            }
            else if(status == 1 && pet.status == playerNum)
            {
               pet.status = 0;
            }
            i++;
         }
         return ret;
      }
      
      // Reward ids in 196400062 resolve to these eight guaranteed max-talent eggs.
      public static function hatchRewardEgg(request:Object) : Object
      {
         var id:int;
         switch(int(request.itemId))
         {
            case 162300021: id = 2002041; break;
            case 162300020: id = 2002011; break;
            case 162300017: id = 2012111; break;
            case 162300009: id = 2001101; break;
            case 162300011: id = 2001201; break;
            case 162300014: id = 2011911; break;
            case 162300012: id = 2011311; break;
            case 162300015: id = 2012011; break;
            default: return null;
         }
         var save:Object = LocalServerMethod.curSave;
         var list:Object = save.petList;
         if(!list || !list.pets || list.pets.length >= int(list.itemCount))
            return {code:500,error:"宠物栏已满，请先腾出位置"};
         var egg:Object = LocalServerPlayerHandler.getObjFromArrayById("id",request.itemId,save.itemsBag.items,false);
         if(!egg || int(egg.count) < 1 || !ManModelManager.getIns().getManById(id,""))
            return {code:500,error:"未找到对应的宠物蛋或宠物配置"};
         var pet:Object = addPet(id,true);
         LocalServerEquipHandler.addItem(request.itemId,-1);
         return {code:200,pNum:request.pNum == 2 ? 2 : 1,itemId:request.itemId,name:"",items:[],pet:pet};
      }

      public static function addPet(id:int, maxTalent:Boolean = false, register:Boolean = true) : *
      {
         var curSave:Object = LocalServerMethod.curSave;
         LocalHold.showMsg("添加宠物");
         var pet:Object = ManModelManager.getIns().getManById(id,"").clone().cloneToObject();
         pet.level = 1;
         pet.entityId = "pet-" + new Date().getTime();
         LocalHold.show("修改资质");
         var qualificationArr:Array = ["hpQualification","atkQualification","defQualification"];
         var splitArr:Array = [];
         var i:int = 0;
         while(i < qualificationArr.length)
         {
            splitArr = pet[qualificationArr[i]].split(";");
            pet[qualificationArr[i]] = LocalServerEquipHandler.randMain(Number(splitArr[0]),Number(splitArr[1]),0);
            i++;
         }
         LocalHold.show("修改 潜力 根骨 灵力");
         var petZZArr:Array = ["capacity","bone","wakan"];
         var isMax:Boolean = maxTalent || Math.random() > 0.5;
         i = 0;
         while(i < petZZArr.length)
         {
            splitArr = pet[petZZArr[i]].split(";");
            pet[petZZArr[i]] = LocalServerEquipHandler.randMain(Number(splitArr[0]),Number(splitArr[1]),0);
            if(isMax)
            {
               pet[petZZArr[i]] = Number(splitArr[1]);
            }
            i++;
         }
         pet.fosters = [0,0,0];
         pet.fosterList = [0,0,0];
         pet = LocalServerEquipHandler.cloneObject(pet);
         if(register) curSave.petList.pets.push(pet);
         return pet;
      }
      
      public static function checkFosterList(pet:Object) : *
      {
         var petTrainArr:* = [50,100,150,230,350];
         var petFieldArr:* = ["capacity","bone","wakan"];
         var i:int = 0;
         var num:int = 0;
         var level:int = 0;
         while(i < 3)
         {
            num = int(pet.fosterList[i]);
            level = int(pet.fosters[i]);
            if(num >= petTrainArr[level])
            {
               pet.fosterList[i] -= petTrainArr[level];
               var field:String = String(petFieldArr[i]);
               if(pet[field] < pet[field + "Max"])
               {
                  pet[field]++;
               }
               else
               {
                  pet.fosters[i]++;
                  if(pet.fosters[i] >= 5)
                  {
                     pet.fosters[i] = 5;
                  }
               }
            }
            i++;
         }
      }
      
      public static function petEquipmentEvolve(param:Object) : *
      {
         LocalHold.showMsg("宠物装备进阶");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var item:* = new Object();
         var horsePart:Array = ["gear","necklace","saddle","shoe"];
         if(horsePart.indexOf(param.part) != -1)
         {
            item = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.hEntityId,curSave.horseList.horses,false);
            ret.horse = item;
         }
         else
         {
            item = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.hEntityId,curSave.petList.pets,false);
            ret.pet = item;
         }
         var equip:* = item.equipments[param.part];
         var newEquip:* = LocalServerEquipHandler.addEquip(param.newEquipmentId);
         LocalServerPlayerHandler.getObjFromArrayById("entityId",newEquip.entityId,curSave.equipsBag.items);
         newEquip.entityId = equip.entityId;
         item.equipments[param.part] = newEquip;
         ret.addItems = [];
         ret.addItems.push({"item":newEquip});
         ret.removeItems = [];
         return ret;
      }
      
      public static function intensifyHorseEquip(param:Object) : *
      {
         LocalHold.showMsg("宠物装备强化");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var item:* = new Object();
         var horsePart:Array = ["gear","necklace","saddle","shoe"];
         if(horsePart.indexOf(param.part) != -1)
         {
            item = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.hEntityId,curSave.horseList.horses,false);
            ret.horse = item;
         }
         else
         {
            item = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.hEntityId,curSave.petList.pets,false);
            ret.pet = item;
         }
         var equip:* = item.equipments[param.part];
         var level:int = int(equip.hasOwnProperty("level") ? equip.level : 0);
         var config:* = ItemVoManager.getIns().getHorseEquRefineVoById(equip.id);
         LocalHold.showMsg("判断宠物材料是否足够");
         var itemId:int = int(config.itemId.split(";")[level]);
         var num:int = int(config.num.split(";")[level]);
         if(!LocalServerEquipHandler.checkItem(Number(itemId),Number(num)))
         {
            ret.code = 500;
            ret.error = "材料不足!";
            return ret;
         }
         ret.items = LocalServerEquipHandler.addItem(itemId,num * -1);
         for(var i in equip)
         {
            LocalHold.show("有Add的才进行处理: ");
            if(equip[i + "Add"])
            {
               equip[i] = Number(equip[i]) + Number(equip[i + "Add"]);
            }
         }
         equip.level = level + 1;
         ret.equip = equip;
         return ret;
      }
      
      public static function unEquipPet(param:Object) : *
      {
         LocalHold.showMsg("移除宠物装备");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var pet:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.pEntityId,curSave.petList.pets,false);
         if(pet == null)
         {
            ret.code = 500;
            ret.error = "数据出错!";
            return ret;
         }
         if(!pet.equipments || !pet.equipments[param.part] || !pet.equipments[param.part].entityId)
            return {code:500,error:"该部位没有装备"};
         var item:Object = LocalServerPlayerHandler.cloneObject(pet.equipments[param.part]);
         pet.equipments[param.part] = -1;
         LocalHold.showMsg("移除装备类型: " + ItemPart.getPartName(item.part));
         var items:* = LocalServerMethod.getEquipBag(item.part);
         items.push(item);
         ret.eEntityId = item.entityId;
         return ret;
      }
      
      public static function equipPet(param:Object) : *
      {
         LocalHold.showMsg("装备宠物");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var pet:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.pEntityId,curSave.petList.pets,false);
         var item:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.eEntityId,curSave.equipsBag.items,false);
         if(pet == null || item == null || "armet armour glove caliga".split(" ").indexOf(item.part) < 0)
         {
            ret.code = 500;
            ret.error = "数据出错!";
            return ret;
         }
         LocalServerPlayerHandler.getObjFromArrayById("entityId",param.eEntityId,curSave.equipsBag.items);
         if(!pet.equipments)
         {
            pet.equipments = new Object();
         }
         var items:* = LocalServerMethod.getEquipBag(item.part);
         LocalHold.showMsg("装备装备类型: " + item.part);
         if(pet.equipments[item.part] && pet.equipments[item.part] != null && pet.equipments[item.part] != -1)
         {
            items.push(LocalServerPlayerHandler.cloneObject(pet.equipments[item.part]));
         }
         pet.equipments[item.part] = item;
         ret.pet = pet;
         return ret;
      }
      
      public static function learnPetSpecialSkill(param:Object) : *
      {
         var pet:Object = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,LocalServerMethod.curSave.petList.pets,false);
         if(!pet) return {code:500,error:"找不到宠物"};
         var cfg:Object = ManModelManager.getIns().getPetConfigById(pet.id);
         if(cfg.aoyiSkill <= 0 || talent(pet) < cfg.aoyiTrainMax || !stock(cfg.aoyiItemId))
            return {code:500,error:"未满足奥义培养或道具条件"};
         var skill:Object = addPetSkill(pet,2);
         if(!skill) return {code:500,error:"已经领悟或技能栏不足"};
         return {code:200,pet:pet,entityId:pet.entityId,skill:skill,itemId:cfg.aoyiItemId,
                 item:LocalServerEquipHandler.addItem(cfg.aoyiItemId,-1)};
      }

      public static function upgradeHorseSkill(param:Object) : *
      {
         var save:Object = LocalServerMethod.curSave;
         var animal:Object = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,save.petList.pets,false);
         if(animal) param.pet = animal;
         else animal = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,save.horseList.horses,false);
         var skill:Object = known(animal,int(param.skillId));
         if(!skill) return {code:500,error:"请先领悟该技能"};
         var key:String = skill.skillId + "_" + (int(skill.level)+1);
         if(!ItemVoManager.getIns().hasConfigVoById(key,"HorseSkillLev.xml"))
            return {code:500,error:"技能已满级"};
         var row:Object = Unify.vo(key,"HorseSkillLev.xml");
         if(animal.level < row.horseLev || !stock(row.itemId,row.num)) return {code:500,error:"等级或升级材料不足"};
         param.itemId = row.itemId;
         param.num = row.num;
         LocalServerEquipHandler.addItem(row.itemId,-row.num);
         skill.level++;
         param.code = 200;
         return param;
      }

      public static function addPetSkill(pet:Object, type:int = 0) : Object
      {
         // PetSkill.xml defines the learned-skill capacity. Potential remains
         // a pet attribute, but no longer caps the number of stored skills.
         var slots:int = PetModelManager.getIns().petSkillConfigVos.length;
         if(slots <= 0 || (pet.fightSkills && pet.fightSkills.length >= slots)) return null;
         var cfg:Object = ManModelManager.getIns().getPetConfigById(pet.id);
         if(type == 2) return learn(pet,cfg.aoyiSkill);
         // Keep the existing rule: level-ups learn configured native skills,
         // while enlightenment items may also draw from shared passive skills.
         var nativeIds:Array = String(cfg.skillId).split(",");
         var choices:Array = [];
         var total:int = 0;
         for each(var row:Object in PetModelManager.getIns().petSkillConfigVos)
         {
            if(row.type == 1 ? type != 0 : nativeIds.indexOf(String(row.id)) < 0) continue;
            if(row.id <= 0 || row.startLevel > pet.level || row.weight <= 0 || known(pet,row.id)) continue;
            choices.push(row);
            total += row.weight;
         }
         var roll:Number = Math.random()*total;
         for each(row in choices)
         {
            roll -= row.weight;
            if(roll < 0) return learn(pet,row.id,row.type == 1);
         }
         return null;
      }

      public static function petEvolution(param:Object, type:int = 0) : *
      {
         var pets:Array = LocalServerMethod.curSave.petList.pets;
         var old:Object = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,pets,false);
         if(!old) return {code:500,error:"找不到宠物"};
         var cfg:Object = ManModelManager.getIns().getPetConfigById(old.id);
         var branch:int = 0;
         var stone:int = int(param.itemId);
         if(cfg.evolveLevel <= 0 || old.level < cfg.evolveLevel) return {code:500,error:"未达到进化等级"};
         if(cfg.grow == 1)
         {
            branch = String(cfg.evolveProp).split(";").indexOf(String(stone));
            if(branch < 0 || !stock(stone)) return {code:500,error:"请使用对应的进化石"};
         }
         else if(stone || (cfg.grow == 2 && (type != 1 || talent(old) < cfg.evolveTrainMax)))
            return {code:500,error:"未满足进化条件"};
         var id:int = int(String(cfg.devPetId).split(";")[branch]);
         if(id <= 0 || !ManModelManager.getIns().getPetConfigById(id)) return {code:500,error:"没有此进化形态"};
         var next:Object = addPet(id,false,false);
         var fields:Array = ["capacity","bone","wakan","fosters","fosterList"];
         if(cfg.grow != 2) fields.push("hpQualification","atkQualification","defQualification");
         inheritAnimal(old,next,String(cfg.skillId),String(cfg.devSkillId).split(";")[branch],fields);
         refreshPet(next);
         var ret:Object = {code:200,type:1,entityId:old.entityId,pet:next};
         if(stone)
         {
            ret.itemId = stone;
            ret.item = LocalServerEquipHandler.addItem(stone,-1);
         }
         pets[pets.indexOf(old)] = next;
         return ret;
      }

      public static function changeAnimalName(param:Object) : *
      {
         LocalHold.showMsg("宠物改名");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         if(param.type == 0)
         {
            ret.itemId = 105300017;
            ret.needNum = 1;
            if(!LocalServerEquipHandler.checkItem(ret.itemId,ret.needNum))
            {
               ret.code = 500;
               ret.error = "材料不足!";
               return ret;
            }
            var pet:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.petList.pets,false);
            pet.name = param.name;
            ret.pet = pet;
            ret.item = LocalServerEquipHandler.addItem(ret.itemId,-1);
         }
         else
         {
            ret.itemId = 105300018;
            ret.needNum = 1;
            if(!LocalServerEquipHandler.checkItem(ret.itemId,ret.needNum))
            {
               ret.code = 500;
               ret.error = "材料不足!";
               return ret;
            }
            var horse:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.horseList.horses,false);
            horse.newName = param.name;
            ret.item = LocalServerEquipHandler.addItem(ret.itemId,-1);
         }
         return ret;
      }
      
      public static function usePetProp(param:Object) : *
      {
         LocalHold.showMsg("使用宠物道具");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = new Object();
         ret.itemId = param.itemId;
         ret.entityId = param.entityId;
         ret.code = 200;
         var itemConfig:* = ItemVoManager.getIns().getPropVoById(param.itemId);
         var pet:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.petList.pets,false);
         if(itemConfig == null || pet == null)
         {
            ret.code = 500;
            ret.error = "未查询到相关宠物!";
            return ret;
         }
         if(!stock(param.itemId)) return {code:500,error:"道具不足"};
         if(itemConfig.propType == 63) return petEvolution(param);
         if((itemConfig.propType == 59 || itemConfig.propType == 590) && pet.level >= curSave.p1.level)
            return {code:500,error:"宠物等级已达上限"};
         var channel:int = [166200001,167300001,167300002,167300003].indexOf(int(param.itemId));
         if(channel >= 0)
         {
            if(!pet.fosters) pet.fosters = [0,0,0];
            var available:Array = [];
            for each(var axis:int in [0,1,1,2])
            {
               if((channel == 0 || channel == axis + 1) && int(pet.fosters[axis]) < 5) available.push(axis);
            }
            if(!available.length) return {code:500,error:"培养进度已满"};
         }
         ret.pet = pet;
         LocalHold.show("添加培养进度");
         if(!pet.fosterList)
         {
            pet.fosterList = [0,0,0];
         }
         switch(param.itemId)
         {
            case 166200001:
               LocalHold.show("使用三仙果,随机加10培养进度");
               var round:int = available[int(Math.random() * available.length)];
               pet.fosterList[round] += 10;
               checkFosterList(pet);
               break;
            case 167300001:
               LocalHold.show("使用升潜果");
               pet.fosterList[0] += 10;
               checkFosterList(pet);
               break;
            case 167300002:
               LocalHold.show("使用延根果");
               pet.fosterList[1] += 10;
               checkFosterList(pet);
               break;
            case 167300003:
               LocalHold.show("使用溢灵果");
               pet.fosterList[2] += 10;
               checkFosterList(pet);
               break;
            case 158100001:
               if(!addPetSkill(pet)) return {code:500,error:"技能栏已满或没有可领悟的技能"};
               break;
            case 157100001:
               var forgotten:Object = known(pet,int(param.skillId));
               if(!forgotten || forgotten.type != "passive") return {code:500,error:"只能遗忘已学的被动技能"};
               LocalServerPlayerHandler.getObjFromArrayById("skillId",param.skillId,pet.fightSkills);
         }
         LocalHold.showMsg("使用物品类别: " + itemConfig.propType);
         switch(itemConfig.propType)
         {
            case 59:
               LocalHold.show("使用宠物经验瑶草");
               var addExp:* = Number(itemConfig.attributV1);
               updatePetLevel(addExp,pet);
               break;
            case 590:
               LocalHold.show("使用宠物经验琦草");
               addExp = itemConfig.attributV4.split(";")[curSave.p1.level - 1];
               updatePetLevel(addExp,pet);
         }
         if(itemConfig.propType == 61)
         {
            var cfg:Object = ManModelManager.getIns().getPetConfigById(pet.id);
            var keys:Array = ["capacity","bone","wakan"];
            var changed:Boolean = false;
            for(var k:int = 0; k < 3; k++)
            {
               if(param.itemId != 161100001 && param.itemId != 161200001+k) continue;
               var key:String = keys[k];
               var limits:Array = String(cfg[key]).split(";");
               var low:int = int(limits[0]);
               var high:int = int(limits[1]);
               if(int(pet[key]) >= high) continue;
               if(!k && pet.fightSkills)
                  low = Math.max(low,pet.fightSkills.length - (pet.fosters ? int(pet.fosters[0]) : 0));
               if(low > high) continue;
               pet[key] = low + int(Math.random()*(high-low+1));
               changed = true;
            }
            if(!changed) return {code:500,error:"当前天赋已满"};
         }
         ret.item = LocalServerEquipHandler.addItem(param.itemId,-1);
         return ret;
      }
      
      public static function getHorseFightById(entityId:String) : *
      {
         var horses:Vector.<HorseInfoVo> = HorseModelManager.getIns().getHorseInfoVos();
         var i:int = 0;
         while(i < horses.length)
         {
            if(horses[i].horseItemVo.entityId == entityId)
            {
               LocalHold.showMsg("" + entityId);
               return int(HorseModelManager.getIns().getTotalFight(horses[i]));
            }
            i++;
         }
         return 0;
      }
      
      public static function getPetFightById(entityId:String) : *
      {
         var data:Object = PetPkModelManager.getIns().getPetDataByEid(entityId);
         LocalHold.showJson("当前宠物",data);
         return data.fight;
      }
      
      public static function getAtkPointById(param:Object) : *
      {
         var prefix:String = String(param.entityId.substring(0,3));
         if(prefix == "pet")
         {
            return getPetFightById(param.entityId);
         }
         return getHorseFightById(param.entityId);
      }
      
      public static function lockAnimal(requestvo:Object) : *
      {
         LocalHold.showMsg("锁定宠物/坐骑");
         var ret:* = new Object();
         ret.code = 500;
         ret.error = "锁定功能暂未支持";
         return ret;
      }
   }
}

