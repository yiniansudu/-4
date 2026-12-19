package modules.achieve.model
{
   import com.game.utils.Singleton;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.module.AchievementRewardVo;
   import models.vo.module.AchievementVo;
   import models.vo.module.FashionSuitVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SoulBeadVo;
   import models.vo.players.Equipment;
   import models.vo.players.FightSkillVo;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingItemVo;
   import modules.achieve.view.AchieveContentView;
   import modules.backPack.model.BackpackModelManager;
   import modules.utils.Unify;
   
   public class AchieveComManager extends Singleton
   {
      
      private var fIdList:Array;
      
      private var _param:Object;
      
      public var checkObj:Object;
      
      public var rewardObj:Object;
      
      public function AchieveComManager()
      {
         super();
      }
      
      public static function getIns() : AchieveComManager
      {
         return Singleton.getIns(AchieveComManager);
      }
      
      public function checkIsComplete(param1:String) : void
      {
         var name:String;
         var tempVos:Vector.<AchievementVo>;
         var playerInfo:PlayerInfoVO;
         var itemVos:Vector.<ItemVo>;
         var itemVo:ItemVo;
         var obj:Object;
         var n:int;
         var vo:AchievementVo;
         var num:String;
         var id:int;
         var value:int;
         var fightSkillVos:Vector.<FightSkillVo>;
         var skillVo:FightSkillVo;
         var copyVo:LevelConfigVO;
         var petIds:Array;
         var petId:Number;
         var titleIds:Array;
         var j:int;
         var findVos:Vector.<ItemVo>;
         var isFind:Boolean;
         var findItemVo:*;
         var index:int;
         var attrTs:Array;
         var attrVs:Array;
         var ids:Array;
         var fashionSuitVo:FashionSuitVo;
         var suitIds:Array;
         var count:int;
         var rId:int;
         var k:int;
         var wingItemVos:Vector.<WingItemVo>;
         var wingIds:Array;
         var wItemVo:WingItemVo;
         var attId:Number;
         var key:String;
         var itemId:Number;
         var findItemVo2:*;
         var checkOriginalSoulBeadId:*;
         var arenaRank:int;
         var label:String = param1;
         checkObj = {};
         rewardObj = {};
         var vos:Vector.<AchievementVo> = new Vector.<AchievementVo>();
         var i:int = 1;
         while(i < 20)
         {
            name = label + i;
            checkObj[name] = {"isHas":false};
            rewardObj[name] = {"isHas":false};
            tempVos = AchieveModelManager.getIns().getContentDataByLabelType(name);
            if(tempVos.length > 0)
            {
               vos = vos.concat(tempVos);
            }
            i = i + 1;
         }
         this.checkIsReward();
         playerInfo = UserModelManager.getIns().getCurretPlayerInfo();
         _param = {};
         for(name in checkObj)
         {
            obj = checkObj[name];
            n = 0;
            loop2:
            while(n < vos.length)
            {
               vo = vos[n];
               num = vo.label + "" + vo.type;
               id = int(vo.attributeT1);
               value = int(vo.attributeV1);
               if(name == num && vo.isComplete == 0)
               {
                  if(AchieveModelManager.getIns().hasAchievement(vo.id))
                  {
                     obj.isHas = true;
                     break;
                  }
                  if(num == "11")
                  {
                     if(vo.attributeT1 == "1")
                     {
                        if(playerInfo.p1.level >= value)
                        {
                           obj.isHas = true;
                           break;
                        }
                     }
                     else if(vo.attributeT1 == "2")
                     {
                        if(BackpackModelManager.getIns().totalFight >= value)
                        {
                           obj.isHas = true;
                           break;
                        }
                     }
                  }
                  else if(num == "12")
                  {
                     fightSkillVos = playerInfo.p1.fightSkills;
                     i = 0;
                     while(i < fightSkillVos.length)
                     {
                        skillVo = fightSkillVos[i];
                        if(skillVo.skillId == id)
                        {
                           if(skillVo.level >= value)
                           {
                              obj.isHas = true;
                              break loop2;
                           }
                        }
                        i = i + 1;
                     }
                  }
                  else if(num == "13")
                  {
                     itemVos = playerInfo.p1.equipments.realEquip;
                     i = 0;
                     while(i < itemVos.length)
                     {
                        itemVo = itemVos[i];
                        if(itemVo)
                        {
                           _param.part = ItemVoManager.getIns().getPropPart(itemVo.id);
                           if(_param.part == vo.attributeT1 && itemVo.level >= value)
                           {
                              obj.isHas = true;
                              break loop2;
                           }
                           if(_param.part == vo.attributeT2 && itemVo.level >= value)
                           {
                              obj.isHas = true;
                              break loop2;
                           }
                        }
                        i = i + 1;
                     }
                     if(playerInfo.p1.children)
                     {
                        itemVos = playerInfo.p1.children.equipments.realEquip;
                        i = 0;
                        while(i < itemVos.length)
                        {
                           itemVo = itemVos[i];
                           if(itemVo)
                           {
                              _param.part = ItemVoManager.getIns().getPropPart(itemVo.id);
                              if(_param.part == vo.attributeT1 && itemVo.level >= value)
                              {
                                 obj.isHas = true;
                                 break loop2;
                              }
                              if(_param.part == vo.attributeT2 && itemVo.level >= value)
                              {
                                 obj.isHas = true;
                                 break loop2;
                              }
                           }
                           i = i + 1;
                        }
                     }
                  }
                  else if(num == "21")
                  {
                     copyVo = LevelModelManager.getIns().getLevelByID(id);
                     if(copyVo.passNum >= value)
                     {
                        obj.isHas = true;
                        break;
                     }
                  }
                  else if(num == "22")
                  {
                     if(BattleModelManager.getIns().hitComboMax >= value)
                     {
                        obj.isHas = true;
                        break;
                     }
                  }
                  else if(num == "31")
                  {
                     itemVo = playerInfo.p1.equipments.amulet;
                     if(itemVo && itemVo.id == id)
                     {
                        if(itemVo.level >= value)
                        {
                           obj.isHas = true;
                           break;
                        }
                     }
                     if(playerInfo.p2)
                     {
                        itemVo = playerInfo.p2.equipments.amulet;
                        if(itemVo && itemVo.id == id)
                        {
                           if(itemVo.level >= value)
                           {
                              obj.isHas = true;
                              break;
                           }
                        }
                     }
                     itemVos = playerInfo.equipsBag.itemVos;
                     i = 0;
                     while(i < itemVos.length)
                     {
                        itemVo = itemVos[i];
                        if(itemVo.id == id && itemVo.level >= value)
                        {
                           obj.isHas = true;
                           break loop2;
                        }
                        i = i + 1;
                     }
                     if(checkAchievementId(vo))
                     {
                        obj.isHas = true;
                        break;
                     }
                  }
                  else if(num == "32")
                  {
                     i = 0;
                     while(i < playerInfo.horseListVo.horseInfoVos.length)
                     {
                        itemVo = playerInfo.horseListVo.horseInfoVos[i].horseItemVo;
                        if(itemVo.id == id && itemVo.level >= value)
                        {
                           obj.isHas = true;
                           break loop2;
                        }
                        i = i + 1;
                     }
                     if(checkAchievementId(vo,num))
                     {
                        obj.isHas = true;
                        break;
                     }
                  }
                  else if(num == "33")
                  {
                     petIds = vo.attributeT1.split(";");
                     i = 0;
                     while(i < petIds.length)
                     {
                        petId = Number(petIds[i]);
                        j = 0;
                        while(j < playerInfo.petListVo.petInfoVos.length)
                        {
                           itemVo = playerInfo.petListVo.petInfoVos[j].petItemVo;
                           if(itemVo.id == petId && itemVo.level >= value)
                           {
                              obj.isHas = true;
                              break loop2;
                           }
                           j = j + 1;
                        }
                        i = i + 1;
                     }
                  }
                  else if(num == "34")
                  {
                     if(playerInfo.titleBag != null)
                     {
                        itemVos = playerInfo.titleBag.itemVos;
                        titleIds = vo.attributeT1.split(";");
                        i = 0;
                        while(i < itemVos.length)
                        {
                           itemVo = itemVos[i];
                           j = 0;
                           while(j < titleIds.length)
                           {
                              if(itemVo.id == int(titleIds[j]))
                              {
                                 obj.isHas = true;
                                 break loop2;
                              }
                              j = j + 1;
                           }
                           i = i + 1;
                        }
                     }
                  }
                  else if(num == "35")
                  {
                     findItemVo = function(param1:Vector.<ItemVo>):Boolean
                     {
                        var _loc2_:ItemVo = null;
                        i = 0;
                        while(i < param1.length)
                        {
                           _loc2_ = param1[i];
                           if(_loc2_ && _loc2_.inlayInfo)
                           {
                              j = 0;
                              while(j < _loc2_.inlayInfo.length)
                              {
                                 if(_loc2_.inlayInfo[j].itemId == id)
                                 {
                                    obj.isHas = true;
                                    return true;
                                 }
                                 j = j + 1;
                              }
                           }
                           i = i + 1;
                        }
                        return false;
                     };
                     itemVos = playerInfo.itemsBag.itemVos;
                     i = 0;
                     while(i < itemVos.length)
                     {
                        itemVo = itemVos[i];
                        if(itemVo.id == id)
                        {
                           obj.isHas = true;
                           break loop2;
                        }
                        i = i + 1;
                     }
                     findVos = playerInfo.equipsBag.itemVos;
                     i = 0;
                     while(i < findVos.length)
                     {
                        itemVo = findVos[i];
                        if(itemVo.inlayInfo)
                        {
                           j = 0;
                           while(j < itemVo.inlayInfo.length)
                           {
                              if(itemVo.inlayInfo[j].itemId == id)
                              {
                                 obj.isHas = true;
                                 break loop2;
                              }
                              j = j + 1;
                           }
                        }
                        i = i + 1;
                     }
                     isFind = findItemVo(playerInfo.p1.equipments.realEquip);
                     if(playerInfo.p2)
                     {
                        isFind = findItemVo(playerInfo.p2.equipments.realEquip);
                     }
                     if(isFind)
                     {
                        break;
                     }
                  }
                  else if(num == "36")
                  {
                     index = Unify.getRoleIndex(playerInfo.p1.charID);
                     attrTs = vo.attributeT1.split(";");
                     attrVs = vo.attributeV1.split(";");
                     if(index >= attrTs.length)
                     {
                        return;
                     }
                     fIdList = [];
                     id = int(attrTs[index]);
                     ids = [];
                     if(vo.attributeV1 != "-1")
                     {
                        ids = String(attrVs[index]).split(",");
                     }
                     ids.push(id);
                     if(seekBodyFashion(playerInfo.p1.equipments,ids))
                     {
                        obj.isHas = true;
                        break;
                     }
                     if(playerInfo.p2)
                     {
                        index = Unify.getRoleIndex(playerInfo.p2.charID);
                        if(index >= attrTs.length)
                        {
                           return;
                        }
                        id = int(attrTs[index]);
                        if(vo.attributeV1 != "-1")
                        {
                           ids = ids.concat(String(attrVs[index]).split(","));
                        }
                        ids.push(id);
                        if(seekBodyFashion(playerInfo.p2.equipments,ids))
                        {
                           obj.isHas = true;
                           break;
                        }
                     }
                     itemVos = playerInfo.fashionsBag.itemVos;
                     i = 0;
                     while(i < ids.length)
                     {
                        fashionSuitVo = ItemVoManager.getIns().getFashionSuitVoById(ids[i]);
                        suitIds = fashionSuitVo.relateFashionID.split(";");
                        count = 0;
                        rId = -1;
                        j = 0;
                        while(j < itemVos.length)
                        {
                           itemVo = itemVos[j];
                           k = 0;
                           while(k < suitIds.length)
                           {
                              if(itemVo.id == suitIds[k])
                              {
                                 if(rId != itemVo.id)
                                 {
                                    fIdList.push(itemVo.entityId);
                                    count = count + 1;
                                    rId = itemVo.id;
                                 }
                              }
                              k = k + 1;
                           }
                           j = j + 1;
                        }
                        if(count == 2)
                        {
                           obj.isHas = true;
                           break loop2;
                        }
                        i = i + 1;
                     }
                     if(checkAchievementId(vo))
                     {
                        obj.isHas = true;
                        break;
                     }
                  }
                  else if(num == "37")
                  {
                     wingItemVos = playerInfo.wingListVo.p1;
                     wingIds = vo.attributeT1.split(";");
                     i = 0;
                     while(i < wingItemVos.length)
                     {
                        wItemVo = wingItemVos[i];
                        j = 0;
                        while(j < wItemVo.faceList.length)
                        {
                           k = 0;
                           while(k < wingIds.length)
                           {
                              id = int(wingIds[k]);
                              if(id == wItemVo.faceList[j])
                              {
                                 obj.isHas = true;
                                 break loop2;
                              }
                              k = k + 1;
                           }
                           j = j + 1;
                        }
                        i = i + 1;
                     }
                  }
                  else if(num == "38")
                  {
                     findItemVo2 = function(param1:Array):Boolean
                     {
                        var _loc2_:ItemVo = null;
                        var _loc3_:Number = NaN;
                        i = 0;
                        while(i < param1.length)
                        {
                           _loc2_ = param1[i];
                           if(_loc2_ && _loc2_.soulBeads)
                           {
                              for(var _loc4_:String in _loc2_.soulBeads)
                              {
                                 _loc3_ = Number(_loc2_.soulBeads[_loc4_]);
                                 if(checkOriginalSoulBeadId(_loc3_,attId))
                                 {
                                    obj.isHas = true;
                                    return true;
                                 }
                              }
                           }
                           i = i + 1;
                        }
                        return false;
                     };
                     checkOriginalSoulBeadId = function(param1:Number, param2:Number):Boolean
                     {
                        var _loc3_:SoulBeadVo = Unify.vo(param1,"SoulBead.xml");
                        return _loc3_.originalSoulBeadId == param2;
                     };
                     attId = Number(vo.attributeT1);
                     itemVos = playerInfo.soulBeadBag.itemVos;
                     i = 0;
                     while(i < itemVos.length)
                     {
                        itemVo = itemVos[i];
                        if(checkOriginalSoulBeadId(itemVo.id,attId))
                        {
                           obj.isHas = true;
                           break loop2;
                        }
                        i = i + 1;
                     }
                     findVos = playerInfo.soulBag.itemVos;
                     i = 0;
                     while(i < findVos.length)
                     {
                        itemVo = findVos[i];
                        if(itemVo.inlayInfo)
                        {
                           for(key in itemVo.soulBeads)
                           {
                              itemId = Number(itemVo.soulBeads[key]);
                              if(checkOriginalSoulBeadId(itemId,attId))
                              {
                                 obj.isHas = true;
                                 break loop2;
                              }
                           }
                        }
                        i = i + 1;
                     }
                     isFind = findItemVo2(playerInfo.p1.equipments.souls);
                     if(playerInfo.p2)
                     {
                        isFind = findItemVo2(playerInfo.p2.equipments.souls);
                     }
                     if(isFind)
                     {
                        break;
                     }
                  }
                  else if(num == "41")
                  {
                     arenaRank = AchieveModelManager.getIns().arenaRank;
                     if(arenaRank != 0 && arenaRank <= value)
                     {
                        obj.isHas = true;
                        break;
                     }
                  }
               }
               n = n + 1;
            }
         }
      }
      
      private function checkAchievementId(param1:AchievementVo, param2:String = "") : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:AchievementVo = null;
         var _loc4_:Vector.<AchievementVo> = AchieveContentView.vos;
         if(param2 != "")
         {
            _loc4_ = AchieveModelManager.getIns().getContentDataByLabelType(param2);
         }
         if(_loc4_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc5_];
               if(_loc3_.isComplete === 2 && _loc3_.id === param1.achievementId)
               {
                  return true;
               }
               _loc5_++;
            }
         }
         return false;
      }
      
      private function seekBodyFashion(param1:Equipment, param2:Array) : Boolean
      {
         var _loc4_:FashionSuitVo = null;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param1.fashions.length == 2)
         {
            _loc8_ = 0;
            while(_loc8_ < param2.length)
            {
               _loc4_ = ItemVoManager.getIns().getFashionSuitVoById(param2[_loc8_]);
               _loc5_ = _loc4_.relateFashionID.split(";");
               _loc3_ = 0;
               _loc6_ = 0;
               while(_loc6_ < _loc5_.length)
               {
                  _loc7_ = 0;
                  while(_loc7_ < param1.fashions.length)
                  {
                     if(_loc5_[_loc6_] == param1.fashions[_loc7_].id)
                     {
                        fIdList.push(param1.fashions[_loc7_].entityId);
                        _param.part = ItemVoManager.getIns().getPropPart(param1.fashions[_loc7_].id);
                        _loc3_++;
                     }
                     _loc7_++;
                  }
                  _loc6_++;
               }
               if(_loc3_ == 2)
               {
                  return true;
               }
               _loc8_++;
            }
         }
         return false;
      }
      
      public function checkIsReward() : void
      {
         var _loc3_:Object = null;
         var _loc5_:Vector.<AchievementRewardVo> = undefined;
         var _loc1_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:AchievementRewardVo = null;
         var _loc4_:Boolean = false;
         for(var _loc2_:String in rewardObj)
         {
            _loc3_ = rewardObj[_loc2_];
            _loc5_ = AchieveModelManager.getIns().getRewardByLabelType(_loc2_);
            _loc1_ = AchieveModelManager.getIns().checkRewardPoint(_loc2_);
            if(_loc5_.length > 0)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc5_.length)
               {
                  _loc6_ = _loc5_[_loc7_];
                  if(_loc1_ >= _loc6_.achievementPoints)
                  {
                     _loc4_ = AchieveModelManager.getIns().hasAchievementReward(_loc6_.id);
                     if(_loc4_ == false)
                     {
                        _loc3_.isHas = true;
                     }
                  }
                  _loc7_++;
               }
            }
         }
      }
      
      public function get hasRed() : Boolean
      {
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            if(getHasRed(1))
            {
               return true;
            }
            if(getHasRed(2))
            {
               return true;
            }
         }
         return false;
      }
      
      public function getHasRed(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            _loc4_ = 1;
            while(_loc4_ <= 4)
            {
               checkIsComplete(String(_loc4_));
               if(param1 == 1)
               {
                  for(var _loc3_:String in checkObj)
                  {
                     _loc2_ = checkObj[_loc3_];
                     if(_loc2_ && _loc2_.isHas)
                     {
                        return true;
                     }
                  }
               }
               else if(param1 == 2)
               {
                  for(_loc3_ in rewardObj)
                  {
                     _loc2_ = rewardObj[_loc3_];
                     if(_loc2_ && _loc2_.isHas)
                     {
                        return true;
                     }
                  }
               }
               _loc4_++;
            }
         }
         return false;
      }
      
      public function getChildHasRed(param1:int) : Object
      {
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Object = {};
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            _loc5_ = 1;
            while(_loc5_ <= 4)
            {
               checkIsComplete(String(_loc5_));
               if(param1 == 1)
               {
                  for(var _loc4_:String in checkObj)
                  {
                     _loc2_ = checkObj[_loc4_];
                     if(_loc2_ && _loc2_.isHas)
                     {
                        _loc3_[_loc4_.substr(0,1)] = true;
                     }
                  }
               }
               else if(param1 == 2)
               {
                  for(_loc4_ in rewardObj)
                  {
                     _loc2_ = rewardObj[_loc4_];
                     if(_loc2_ && _loc2_.isHas)
                     {
                        _loc3_[_loc4_.substr(0,1)] = true;
                     }
                  }
               }
               _loc5_++;
            }
         }
         return _loc3_;
      }
      
      public function clear() : void
      {
         checkObj = {};
         rewardObj = {};
      }
   }
}

