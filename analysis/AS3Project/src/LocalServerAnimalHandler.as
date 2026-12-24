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
         LocalHold.show("坐骑升级");
         var horse:* = horseSelect != null ? horseSelect : getNowHorse();
         if(horse != null)
         {
            if(!horse.exp)
            {
               horse.exp = 0;
            }
            var upgradeEXP:int = int(ItemVoManager.getIns().getHorseExpVoByLevel(horse.level).upgradeEXP);
            var allexperience:* = horse.exp + pickExp;
            while(allexperience > upgradeEXP)
            {
               horse.level += 1;
               allexperience -= upgradeEXP;
               upgradeEXP = int(ItemVoManager.getIns().getHorseExpVoByLevel(horse.level).upgradeEXP);
            }
            horse.exp = allexperience;
            if(int(horse.level) > int(LocalServerMethod.curSave.p1.level))
            {
               horse.level = LocalServerMethod.curSave.p1.level;
            }
            LocalHold.showMsg("刷新坐骑数据: " + horse.level);
            refreshHorse(horse);
         }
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
         var i:int = 0;
         while(i < curSave.horseList.horses.length)
         {
            var horse:* = curSave.horseList.horses[i];
            if(horse.entityId == param.entityId)
            {
               horse.status = status == 1 ? playerNum : 0;
            }
            else if(horse.status == playerNum)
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
      
      public static function addHorse(id:int) : *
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
         curSave.horseList.horses.push(horse);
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
      
      public static function horseSpecialEvolution(param:Object) : *
      {
         LocalHold.showMsg("坐骑进化");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var horse:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.horseList.horses,false);
         LocalHold.showMsg("判断是否有足够进化道具");
         if(!LocalServerEquipHandler.checkItem(horse.evoItemId,horse.evoItemNum))
         {
            ret.code = 500;
            ret.error = "材料不足!";
            return ret;
         }
         LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.horseList.horses);
         ret.item = LocalServerEquipHandler.addItem(horse.evoItemId,horse.evoItemNum * -1);
         if(horse.devHorseId != -1)
         {
            var newHorse:Object = addHorse(horse.devHorseId);
            var copyArr:Array = ["status","equipments","fightSkills","entityId","level","exp"];
            var i:int = 0;
            while(i < copyArr.length)
            {
               newHorse[copyArr[i]] = horse[copyArr[i]];
               i++;
            }
            LocalHold.showMsg("进化后更新宠物属性 ");
            refreshHorse(newHorse);
            ret.horse = newHorse;
         }
         return ret;
      }
      
      public static function learnHorseSpecialSkill(param:Object) : *
      {
         LocalHold.showMsg("学习特殊宠物技能");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var horse:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.horseList.horses,false);
         if(!LocalServerEquipHandler.checkItem(horse.aoyiItemId,horse.aoyiItemNum))
         {
            ret.code = 500;
            ret.error = "材料不足!";
            return ret;
         }
         ret.itemId = horse.aoyiItemId;
         ret.item = LocalServerEquipHandler.addItem(horse.aoyiItemId,horse.aoyiItemNum * -1);
         var skillObj:Object = {
            "skillId":horse.aoyiSkill,
            "level":1,
            "type":"atk"
         };
         horse.fightSkills.push(skillObj);
         ret.skill = skillObj;
         return ret;
      }
      
      public static function learnHorseSkill(param:Object) : *
      {
         LocalHold.showMsg("学习坐骑技能");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var horse:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.horseList.horses,false);
         if(!horse.fightSkills)
         {
            horse.fightSkills = [];
         }
         var skillObj:Object = {
            "skillId":horse["effect" + param.num],
            "level":1,
            "type":"atk"
         };
         horse.fightSkills.push(skillObj);
         ret.skill = skillObj;
         return ret;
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
         ret.horse = horse;
         switch(param.itemId)
         {
            case 166200001:
         }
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
         LocalHold.show("不管成不成功,直接消耗道具");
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
         var item:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.eEntityId,curSave.equipsBag.items);
         if(horse == null || item == null)
         {
            ret.code = 500;
            ret.error = "数据出错!";
            return ret;
         }
         if(!horse.hasOwnProperty("equipments"))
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
         LocalHold.showMsg("宠物获取经验");
         var pet:* = petSelect != null ? petSelect : getNowPet();
         if(pet != null)
         {
            if(!pet.exp)
            {
               pet.exp = 0;
            }
            var upgradeEXP:int = int(PetModelManager.getIns().getPetExpById(pet.level).upgradeEXP);
            var allexperience:* = pet.exp + pickExp;
            while(allexperience > upgradeEXP)
            {
               pet.level += 1;
               allexperience -= upgradeEXP;
               upgradeEXP = int(PetModelManager.getIns().getPetExpById(pet.level).upgradeEXP);
            }
            pet.exp = allexperience;
            if(pet.level > LocalServerMethod.curSave.p1.level)
            {
               pet.level = LocalServerMethod.curSave.p1.level;
            }
         }
         LocalHold.show("刷新坐骑数据");
         refreshPet(pet);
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
         var i:int = 0;
         while(i < curSave.petList.pets.length)
         {
            var pet:* = curSave.petList.pets[i];
            if(pet.entityId == param.entityId)
            {
               pet.status = status == 1 ? playerNum : 0;
            }
            else if(pet.status == playerNum)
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

      public static function addPet(id:int, maxTalent:Boolean = false) : *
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
         curSave.petList.pets.push(pet);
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
         var item:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.eEntityId,curSave.equipsBag.items);
         var data:Object = PetPkModelManager.getIns().getPetDataByEid(param.pEntityId);
         LocalHold.showJson("当前宠物: ",data);
         if(pet == null || item == null)
         {
            ret.code = 500;
            ret.error = "数据出错!";
            return ret;
         }
         if(!pet.hasOwnProperty("equipments"))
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
         LocalHold.showMsg("学习宠物奥义");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var pet:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.petList.pets,false);
         addPetSkill(pet,2);
         ret.pet = pet;
         ret.skill = LocalServerPlayerHandler.getObjFromArrayById("skillId",pet.aoyiSkill,pet.fightSkills,false);
         ret.item = LocalServerEquipHandler.addItem(pet.aoyiItemId,-1);
         ret.itemId = pet.aoyiItemId;
         return ret;
      }
      
      public static function upgradeHorseSkill(param:Object) : *
      {
         LocalHold.showMsg("升级宠物技能");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         var pet:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.petList.pets,false);
         if(pet != null)
         {
            var petSkill:Object = LocalServerPlayerHandler.getObjFromArrayById("skillId",param.skillId,pet.fightSkills,false);
            var _loc7_:Object = petSkill;
            var _loc8_:Number = Number(_loc7_.level) + 1;
            _loc7_.level = _loc8_;
            ret.pet = pet;
         }
         else
         {
            var horse:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.horseList.horses,false);
            petSkill = LocalServerPlayerHandler.getObjFromArrayById("skillId",param.skillId,horse.fightSkills,false);
            _loc7_ = petSkill;
            _loc8_ = Number(_loc7_.level) + 1;
            _loc7_.level = _loc8_;
         }
         return ret;
      }
      
      public static function addPetSkill(pet:Object, type:int = 0) : *
      {
         LocalHold.showMsg("获取宠物技能类型: " + type);
         if(!pet.fightSkills)
         {
            pet.fightSkills = [];
         }
         var skillArray:Array = [];
         var petSkillArray:Array = [];
         var passiveSkillArr:Array = [];
         var i:int = 0;
         switch(type)
         {
            case 0:
               LocalHold.show("通用学习,学习普通技能和可以学的专属技能");
               while(i < PetModelManager.getIns().petSkillConfigVos.length)
               {
                  var config:Object = PetModelManager.getIns().petSkillConfigVos[i];
                  if(config.type == 1)
                  {
                     skillArray.push(config.id);
                     passiveSkillArr.push(config.id);
                  }
                  i++;
               }
               i = 0;
               petSkillArray = pet.skillId.split(",");
               while(i < petSkillArray.length)
               {
                  skillArray.push(petSkillArray[i]);
                  i++;
               }
               break;
            case 1:
               LocalHold.show("学习专属技能");
               petSkillArray = pet.skillId.split(",");
               while(i < petSkillArray.length)
               {
                  skillArray.push(petSkillArray[i]);
                  i++;
               }
               break;
            case 2:
               LocalHold.show("学习奥义");
               skillArray.push(pet.aoyiSkill);
         }
         LocalHold.showMsg("当前可以学习的技能: " + skillArray.join(","));
         i = 0;
         var num:int = 0;
         var j:int = 0;
         var skillId:int = 0;
         var skillAdd:Boolean = true;
         while(i < 1)
         {
            num = Math.round(Math.random() * (skillArray.length - 1));
            skillId = int(skillArray[num]);
            j = 0;
            skillAdd = true;
            while(j < pet.fightSkills.length)
            {
               if(pet.fightSkills[j].skillId == skillId)
               {
                  skillAdd = false;
               }
               j++;
            }
            if(skillAdd)
            {
               LocalHold.showMsg("当前学习的技能: " + skillId + " 序号; " + num);
               i++;
            }
         }
         var skillObj:Object = {
            "skillId":skillId,
            "level":1,
            "type":"atk"
         };
         if(passiveSkillArr.indexOf(skillId) > -1)
         {
            skillObj.type = "passive";
         }
         pet.fightSkills.push(skillObj);
      }
      
      public static function petEvolution(param:Object, type:int = 0) : *
      {
         LocalHold.showMsg("宠物进化");
         var curSave:Object = LocalServerMethod.curSave;
         var ret:Object = param;
         ret.code = 200;
         if(param.itemId)
         {
            LocalHold.showMsg("判断是否有足够进化道具");
            if(!LocalServerEquipHandler.checkItem(param.itemId,1))
            {
               ret.code = 500;
               ret.error = "材料不足!";
               return ret;
            }
            ret.item = LocalServerEquipHandler.addItem(param.itemId,-1);
         }
         var pet_old:* = LocalServerPlayerHandler.getObjFromArrayById("entityId",param.entityId,curSave.petList.pets);
         LocalHold.showMsg("宠物进化后id: " + pet_old.devPetId);
         if(pet_old.devPetId != -1)
         {
            var pet:Object = addPet(pet_old.devPetId);
            var copyArr:Array = ["capacity","bone","wakan","fosters","fosterList","fightSkills","entityId","level","exp"];
            if(type != 1)
            {
               copyArr.push("hpMax","atk","phyDef","hpQualification","atkQualification","defQualification");
            }
            var i:int = 0;
            while(i < copyArr.length)
            {
               pet[copyArr[i]] = pet_old[copyArr[i]];
               i++;
            }
            LocalHold.showMsg("进化后更新宠物属性 ");
            refreshPet(pet);
            LocalHold.showMsg("进化后更新宠物专属技能 ");
            if(pet.hasOwnProperty("fightSkills") && pet.fightSkills != null)
            {
               i = 0;
               var j:int = 0;
               var oldSkillArray:* = pet_old.skillId.split(",");
               var newSkillArray:* = pet_old.devSkillId.split(",");
               while(i < pet.fightSkills.length)
               {
                  j = 0;
                  while(j < oldSkillArray.length)
                  {
                     if(int(pet.fightSkills[i].skillId) == int(oldSkillArray[j]))
                     {
                        pet.fightSkills[i].skillId = newSkillArray[j];
                     }
                     j++;
                  }
                  i++;
               }
            }
            ret.pet = pet;
            ret.type = 1;
         }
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
         var channel:int = [166200001,167300001,167300002,167300003].indexOf(int(param.itemId));
         if(channel >= 0)
         {
            var stock:Object = LocalServerPlayerHandler.getObjFromArrayById("id",param.itemId,curSave.itemsBag.items,false);
            if(!stock || int(stock.count) < 1) return {code:500,error:"培养道具不足"};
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
               LocalHold.show("使用起灵果领悟技能");
               addPetSkill(pet);
               break;
            case 157100001:
               LocalHold.show("遗忘指定技能");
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
         LocalHold.show("使用宠物进化道具");
         if(itemConfig.propType == 63)
         {
            if(pet.evolveProp == param.itemId)
            {
               return petEvolution(param);
            }
            ret.code = 500;
            ret.error = "当前宠物不一致!";
         }
         LocalHold.show("不管成不成功,直接消耗道具");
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

