package modules.achieve.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.module.AchievementVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.ScrollBar;
   
   public class AchieveContentView extends BasicView
   {
      
      public static var vos:Vector.<AchievementVo>;
      
      private var scrollBar:ScrollBar;
      
      private var container:Sprite;
      
      private var items:Vector.<Item>;
      
      public function AchieveContentView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "achieve";
         items = new Vector.<Item>();
         container = new Sprite();
         container.graphics.drawRect(0,0,443,300);
         container.graphics.beginFill(0,0);
         this.addChild(container);
      }
      
      override protected function render() : void
      {
         scrollBar = CreateComponent.createScroll(container,760,119,450,370);
         this.addChild(scrollBar);
      }
      
      private function removeItems() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].removeFromParent(true);
            items[_loc1_] = null;
            _loc1_++;
         }
         items.length = 0;
      }
      
      public function setData(param1:Vector.<AchievementVo>) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Item = null;
         removeItems();
         AchieveContentView.vos = param1;
         var _loc3_:int = int(param1.length);
         var _loc4_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = new Item();
            _loc2_.setData(param1[_loc5_]);
            _loc2_.y = _loc5_ * _loc2_.height;
            _loc2_.btn.addEventListener("click",onClick);
            items.push(_loc2_);
            _loc4_.push(_loc2_);
            _loc5_++;
         }
         Unify.arraySortByParam(_loc4_,"btnOrder");
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = _loc4_[_loc5_];
            _loc2_.y = _loc5_ * _loc2_.height;
            container.addChild(_loc2_);
            _loc5_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Item = param1.currentTarget.parent.parent as Item;
         this.newDispatchEvent("CLICK_GET_REWARD",_loc2_.param);
      }
      
      public function setComplete(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            if(items[_loc2_].getData().id == param1)
            {
               items[_loc2_].setComplete();
            }
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         AchieveContentView.vos = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.text.TextField;
import models.configs.LevelConfigVO;
import models.managers.BattleModelManager;
import models.managers.LevelModelManager;
import models.managers.UserModelManager;
import models.vo.PlayerInfoVO;
import models.vo.module.AchievementVo;
import models.vo.module.FashionSuitVo;
import models.vo.module.ItemVoManager;
import models.vo.module.SoulBeadVo;
import models.vo.players.Equipment;
import models.vo.players.FightSkillVo;
import models.vo.players.ItemVo;
import models.vo.wing.WingItemVo;
import modules.achieve.model.AchieveModelManager;
import modules.achieve.view.AchieveContentView;
import modules.backPack.model.BackpackModelManager;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.Unify;

class Item extends BasicView
{
   
   public var btn:SimpleButton;
   
   private var icon:MovieClip;
   
   private var txtTitle:TextField;
   
   private var txtContent:TextField;
   
   private var txtNum:TextField;
   
   private var vo:AchievementVo;
   
   private var _param:Object;
   
   private var fIdList:Array;
   
   public function Item()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "achieve";
      mainPanel = getMovieClip("item");
      txtTitle = CreateComponent.createTextField(13,10,290,25,"left",18,16777062);
      txtContent = CreateComponent.createTextField(13,40,290,25,"left",18);
      txtNum = CreateComponent.createTextField(318,26,23,23,"center",16);
      btn = mainPanel["btn"];
      icon = mainPanel["ywcIcon"];
      icon.x = btn.x;
      this.addChild(mainPanel);
      this.addChild(txtTitle);
      this.addChild(txtContent);
      this.addChild(txtNum);
   }
   
   public function setData(param1:AchievementVo) : void
   {
      this.vo = param1;
      _param = {};
      _param.achievementId = param1.id;
      txtTitle.text = param1.headline;
      txtContent.text = param1.describe;
      txtNum.text = param1.achievementPoints + "";
      setComplete();
      checkIsComplete();
   }
   
   public function setComplete() : void
   {
      if(vo.isComplete == 2)
      {
         icon.visible = true;
      }
      else
      {
         icon.visible = false;
      }
      btn.visible = !icon.visible;
   }
   
   public function getData() : AchievementVo
   {
      return vo;
   }
   
   public function get param() : Object
   {
      if(fIdList)
      {
         _param.fIdList = fIdList;
      }
      return _param;
   }
   
   private function checkIsComplete() : void
   {
      var num:String;
      var i:int;
      var j:int;
      var id:int;
      var value:int;
      var playerInfo:PlayerInfoVO;
      var itemVos:Vector.<ItemVo>;
      var itemVo:ItemVo;
      var isFind:Boolean;
      var fightSkillVos:Vector.<FightSkillVo>;
      var checkSkill:*;
      var checkItem:*;
      var copyVo:LevelConfigVO;
      var allItemVos:Array;
      var petIds:Array;
      var petId:Number;
      var titleIds:Array;
      var findVos:Vector.<ItemVo>;
      var tVo:ItemVo;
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
      var wingIds:Array;
      var checkWing:*;
      var wingItemVos:Vector.<WingItemVo>;
      var key:String;
      var itemId:Number;
      var findItemVo2:*;
      var attId:Number;
      var checkOriginalSoulBeadId:*;
      var arenaRank:int;
      btnIsMouseEnabled(btn,false);
      num = vo.label + "" + vo.type;
      if(vo.isComplete == 2)
      {
         return;
      }
      j = 0;
      i = 0;
      id = int(vo.attributeT1);
      value = int(vo.attributeV1);
      playerInfo = UserModelManager.getIns().getCurretPlayerInfo();
      if(AchieveModelManager.getIns().hasAchievement(vo.id))
      {
         btnIsMouseEnabled(btn,true);
         return;
      }
      if(num == "11")
      {
         if(vo.attributeT1 == "1")
         {
            if(Unify.checkRoleLevel(value))
            {
               btnIsMouseEnabled(btn,true);
               return;
            }
         }
         else if(vo.attributeT1 == "2")
         {
            if(BackpackModelManager.getIns().totalFight >= value)
            {
               btnIsMouseEnabled(btn,true);
               return;
            }
         }
      }
      else if(num == "12")
      {
         checkSkill = function(param1:*):void
         {
            var _loc3_:int = 0;
            var _loc2_:FightSkillVo = null;
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               _loc2_ = param1[_loc3_];
               if(_loc2_.skillId == id)
               {
                  if(_loc2_.level >= value)
                  {
                     btnIsMouseEnabled(btn,true);
                     isFind = true;
                     return;
                  }
               }
               _loc3_++;
            }
         };
         fightSkillVos = playerInfo.p1.fightSkills;
         checkSkill(fightSkillVos);
         if(isFind)
         {
            return;
         }
         if(playerInfo.p2)
         {
            fightSkillVos = playerInfo.p2.fightSkills;
            checkSkill(fightSkillVos);
            if(isFind)
            {
               return;
            }
         }
      }
      else if(num == "13")
      {
         checkItem = function():void
         {
            i = 0;
            while(i < itemVos.length)
            {
               itemVo = itemVos[i];
               if(itemVo)
               {
                  _param.part = ItemVoManager.getIns().getPropPart(itemVo.id);
                  if(_param.part == vo.attributeT1 && itemVo.level >= value)
                  {
                     btnIsMouseEnabled(btn,true);
                     isFind = true;
                     return;
                  }
                  if(_param.part == vo.attributeT2 && itemVo.level >= value)
                  {
                     btnIsMouseEnabled(btn,true);
                     isFind = true;
                     return;
                  }
               }
               i = i + 1;
            }
         };
         itemVos = playerInfo.p1.equipments.realEquip;
         checkItem();
         if(isFind)
         {
            return;
         }
         if(playerInfo.p1.children)
         {
            itemVos = playerInfo.p1.children.equipments.realEquip;
            checkItem();
         }
         if(playerInfo.p2)
         {
            itemVos = playerInfo.p2.equipments.realEquip;
            checkItem();
            if(isFind)
            {
               return;
            }
            if(playerInfo.p2.children)
            {
               itemVos = playerInfo.p2.children.equipments.realEquip;
               checkItem();
            }
         }
      }
      else if(num == "21")
      {
         copyVo = LevelModelManager.getIns().getLevelByID(id);
         if(copyVo.passNum >= value)
         {
            btnIsMouseEnabled(btn,true);
            return;
         }
      }
      else if(num == "22")
      {
         if(BattleModelManager.getIns().hitComboMax >= value)
         {
            btnIsMouseEnabled(btn,true);
            return;
         }
      }
      else if(num == "31")
      {
         itemVo = playerInfo.p1.equipments.amulet;
         if(itemVo && itemVo.id == id)
         {
            if(itemVo.level >= value)
            {
               _param.part = ItemVoManager.getIns().getPropPart(itemVo.id);
               _param.pNum = 1;
               _param.aId = itemVo.entityId;
               btnIsMouseEnabled(btn,true);
               return;
            }
         }
         if(playerInfo.p2)
         {
            itemVo = playerInfo.p2.equipments.amulet;
            if(itemVo && itemVo.id == id)
            {
               if(itemVo.level >= value)
               {
                  _param.part = ItemVoManager.getIns().getPropPart(itemVo.id);
                  _param.pNum = 2;
                  _param.aId = itemVo.entityId;
                  btnIsMouseEnabled(btn,true);
                  return;
               }
            }
         }
         itemVos = playerInfo.equipsBag.itemVos;
         allItemVos = [];
         allItemVos.push(playerInfo.p1.equipments.amulet);
         playerInfo.p2 && allItemVos.push(playerInfo.p2.equipments.amulet);
         i = 0;
         while(i < itemVos.length)
         {
            itemVo = itemVos[i];
            allItemVos.push(itemVo);
            if(itemVo.id == id && itemVo.level >= value)
            {
               _param.aId = itemVo.entityId;
               btnIsMouseEnabled(btn,true);
            }
            i = i + 1;
         }
         checkAchievementId(vo,btn);
      }
      else if(num == "32")
      {
         i = 0;
         while(i < playerInfo.horseListVo.horseInfoVos.length)
         {
            itemVo = playerInfo.horseListVo.horseInfoVos[i].horseItemVo;
            if(itemVo.id == id && itemVo.level >= value)
            {
               btnIsMouseEnabled(btn,true);
               _param.hId = itemVo.entityId;
               return;
            }
            i = i + 1;
         }
         checkAchievementId(vo,btn);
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
                  btnIsMouseEnabled(btn,true);
                  _param.pId = itemVo.entityId;
                  return;
               }
               j = j + 1;
            }
            i = i + 1;
         }
      }
      else if(num == "34")
      {
         if(playerInfo.titleBag == null)
         {
            return;
         }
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
                  btnIsMouseEnabled(btn,true);
                  _param.tId = itemVo.id;
                  return;
               }
               j = j + 1;
            }
            i = i + 1;
         }
      }
      else if(num == "35")
      {
         findItemVo = function(param1:Vector.<ItemVo>):void
         {
            var _loc2_:ItemVo = null;
            var _loc3_:ItemVo = null;
            i = 0;
            while(i < param1.length)
            {
               _loc2_ = param1[i];
               if(_loc2_ && _loc2_.inlayInfo)
               {
                  j = 0;
                  while(j < _loc2_.inlayInfo.length)
                  {
                     _loc3_ = new ItemVo(_loc2_.inlayInfo[j].itemId);
                     itemVos.push(_loc3_);
                     j = j + 1;
                  }
               }
               i = i + 1;
            }
         };
         findVos = playerInfo.itemsBag.itemVos;
         itemVos = new Vector.<ItemVo>();
         i = 0;
         while(i < findVos.length)
         {
            itemVos.push(findVos[i]);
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
                  tVo = new ItemVo(itemVo.inlayInfo[j].itemId);
                  itemVos.push(tVo);
                  j = j + 1;
               }
            }
            i = i + 1;
         }
         findItemVo(playerInfo.p1.equipments.realEquip);
         if(playerInfo.p2)
         {
            findItemVo(playerInfo.p2.equipments.realEquip);
         }
         i = 0;
         while(i < itemVos.length)
         {
            itemVo = itemVos[i];
            if(itemVo && itemVo.id == id)
            {
               btnIsMouseEnabled(btn,true);
               return;
            }
            i = i + 1;
         }
         checkAchievementId(vo,btn);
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
         id = int(attrTs[index]);
         fIdList = [];
         ids = [];
         if(vo.attributeV1 != "-1")
         {
            ids = String(attrVs[index]).split(",");
         }
         ids.push(id);
         if(seekBodyFashion(playerInfo.p1.equipments,ids))
         {
            _param.pNum = 1;
            btnIsMouseEnabled(btn,true);
            return;
         }
         if(playerInfo.p2)
         {
            index = Unify.getRoleIndex(playerInfo.p2.charID);
            id = int(attrTs[index]);
            if(vo.attributeV1 != "-1")
            {
               ids = ids.concat(String(attrVs[index]).split(","));
            }
            ids.push(id);
            if(seekBodyFashion(playerInfo.p2.equipments,ids))
            {
               _param.pNum = 2;
               btnIsMouseEnabled(btn,true);
               return;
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
               btnIsMouseEnabled(btn,true);
               return;
            }
            i = i + 1;
         }
         checkAchievementId(vo,btn);
      }
      else if(num == "37")
      {
         checkWing = function(param1:Vector.<WingItemVo>):void
         {
            var _loc2_:WingItemVo = null;
            i = 0;
            while(i < param1.length)
            {
               _loc2_ = param1[i];
               j = 0;
               while(j < _loc2_.faceList.length)
               {
                  k = 0;
                  while(k < wingIds.length)
                  {
                     id = wingIds[k];
                     if(id == _loc2_.faceList[j])
                     {
                        btnIsMouseEnabled(btn,true);
                        _param.wingId = _loc2_.id;
                        isFind = true;
                        return;
                     }
                     k = k + 1;
                  }
                  j = j + 1;
               }
               i = i + 1;
            }
         };
         wingIds = vo.attributeT1.split(";");
         wingItemVos = playerInfo.wingListVo.p1;
         checkWing(wingItemVos);
         if(!isFind)
         {
            if(playerInfo.p2)
            {
               checkWing(playerInfo.wingListVo.p2);
            }
         }
         if(isFind)
         {
            return;
         }
      }
      else if(num == "38")
      {
         findItemVo2 = function(param1:Array):void
         {
            var _loc2_:ItemVo = null;
            var _loc4_:ItemVo = null;
            i = 0;
            while(i < param1.length)
            {
               _loc2_ = param1[i];
               if(_loc2_ && _loc2_.soulBeads)
               {
                  for(var _loc3_:String in _loc2_.soulBeads)
                  {
                     itemId = _loc2_.soulBeads[_loc3_];
                     _loc4_ = new ItemVo(itemId);
                     itemVos.push(_loc4_);
                  }
               }
               i = i + 1;
            }
         };
         checkOriginalSoulBeadId = function(param1:Number, param2:Number):Boolean
         {
            var _loc3_:SoulBeadVo = Unify.vo(param1,"SoulBead.xml");
            return _loc3_.originalSoulBeadId == param2;
         };
         findVos = playerInfo.soulBeadBag.itemVos;
         itemVos = new Vector.<ItemVo>();
         i = 0;
         while(i < findVos.length)
         {
            itemVos.push(findVos[i]);
            i = i + 1;
         }
         findVos = playerInfo.soulBag.itemVos;
         i = 0;
         while(i < findVos.length)
         {
            itemVo = findVos[i];
            if(itemVo.soulBeads)
            {
               for(key in itemVo.soulBeads)
               {
                  itemId = Number(itemVo.soulBeads[key]);
                  tVo = new ItemVo(itemId);
                  itemVos.push(tVo);
               }
            }
            i = i + 1;
         }
         findItemVo2(playerInfo.p1.equipments.souls);
         if(playerInfo.p2)
         {
            findItemVo2(playerInfo.p2.equipments.souls);
         }
         attId = Number(vo.attributeT1);
         i = 0;
         while(i < itemVos.length)
         {
            itemVo = itemVos[i];
            if(itemVo && checkOriginalSoulBeadId(itemVo.id,attId))
            {
               btnIsMouseEnabled(btn,true);
               return;
            }
            i = i + 1;
         }
         checkAchievementId(vo,btn);
      }
      else if(num == "41")
      {
         arenaRank = AchieveModelManager.getIns().arenaRank;
         if(arenaRank != 0 && arenaRank <= value)
         {
            btnIsMouseEnabled(btn,true);
            return;
         }
      }
   }
   
   private function checkAchievementId(param1:*, param2:*) : void
   {
      var _loc5_:int = 0;
      var _loc3_:AchievementVo = null;
      var _loc4_:Vector.<AchievementVo> = AchieveContentView.vos;
      _loc5_ = 0;
      while(_loc5_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc5_];
         if(_loc3_.isComplete === 2 && _loc3_.id === param1.achievementId)
         {
            btnIsMouseEnabled(param2,true);
            break;
         }
         _loc5_++;
      }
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
   
   public function get btnOrder() : int
   {
      if(btn.visible)
      {
         if(btn.filters == null || btn.filters.length == 0)
         {
            return 0;
         }
         return 1;
      }
      return 100;
   }
}
