package modules.soul.view
{
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.backPack.model.BackpackModelManager;
   import modules.basic.BasicView;
   import modules.soul.model.SoulModelManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TabBar;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class BagView extends BasicView
   {
      
      private var propMessage:PropMessage;
      
      private var onePageNum:int = 25;
      
      private var playVo:PlayerInfoVO;
      
      private var itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      private var clickPropBody:PropBody;
      
      private var type:int = 1;
      
      private var tabMcBarProp:McTabBar = new McTabBar();
      
      private var numPagebar:McTabBar;
      
      private var recordPage:int = 0;
      
      private var bodyEquipment:BodyEquipment;
      
      private var bodyEquipment2:BodyEquipment2;
      
      private var parentIndex:int;
      
      private var itemCount:int = 0;
      
      public function BagView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         playVo = UserModelManager.getIns().getCurretPlayerInfo();
         this.moduleName = "soul";
         itemCount = playVo.itemsBag.itemCount;
         mainPanel = getMovieClip("bag_panel");
         this.addChild(mainPanel);
         createBodyPropMessage();
         createPropMessage();
         updateSpirit();
         createNumPageBar();
         var _loc1_:Array = new Array("btn_zb","btn_dj","btn_lz","btn_sszb");
         tabMcBarProp = getMcTabBar(_loc1_,mainPanel);
         tabMcBarProp.tabbarIndex = 0;
      }
      
      private function createNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc1_:int = Math.ceil(itemCount / onePageNum);
         if(_loc1_ >= 1)
         {
            numPagebar = getNumMcTabBar(732,445,_loc1_);
            numPagebar.tabbarIndex = 0;
         }
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         recordPage = numPagebar.tabbarIndex;
         var _loc2_:Vector.<ItemVo> = BackpackModelManager.getIns().getCurrentPageVector(itemVos,onePageNum,numPagebar.tabbarIndex);
         removePropAll();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_[_loc3_]);
            propMessage.propBodys[_loc3_].addEvent();
            propMessage.propBodys[_loc3_].newAddEventListener("click",onMouseHandler);
            propMessage.propBodys[_loc3_].newAddEventListener("mouseOver",onMouseHandler);
            _loc3_++;
         }
      }
      
      private function createBodyPropMessage() : void
      {
         bodyEquipment = new BodyEquipment();
         bodyEquipment.visible = false;
         this.addChild(bodyEquipment);
         bodyEquipment.newAddEventListener("CLICK_BODY_PROPBODY",onBodyPropbody);
         bodyEquipment2 = new BodyEquipment2();
         bodyEquipment2.visible = false;
         this.addChild(bodyEquipment2);
         bodyEquipment2.newAddEventListener("CLICK_BODY_PROPBODY",onBodyPropbody);
      }
      
      private function onBodyPropbody(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function createPropMessage() : void
      {
         propMessage = new PropMessage(getClass("propBody"),onePageNum,5,6,7);
         this.addChild(propMessage);
         propMessage.x = 575;
         propMessage.y = 134;
         itemVos = playVo.soulBag.itemVos.concat();
         changeProp();
      }
      
      public function updateTabbar(param1:Object) : void
      {
         parentIndex = Number(param1);
         var _loc2_:Array = [2,3,4,5,6];
         if(_loc2_.indexOf(param1) >= 0)
         {
            this.hide("btn_sszb");
         }
         else
         {
            this.show("btn_sszb");
         }
         _loc2_ = [0,1,2];
         if(_loc2_.indexOf(parentIndex) >= 0)
         {
            this.hide("btn_lz");
            getMc("btn_sszb").x = 708;
         }
         else
         {
            this.show("btn_lz");
            getMc("btn_sszb").x = 773;
         }
         if(parentIndex >= 5)
         {
            this.hide("btn_dj");
            getMc("btn_lz").x = 642;
         }
         else
         {
            this.show("btn_dj");
            getMc("btn_lz").x = 708;
         }
         if(parentIndex <= 1)
         {
            tabMcBarProp.tabbarIndex = 3;
         }
         else if(parentIndex == 6)
         {
            tabMcBarProp.tabbarIndex = 2;
         }
         else
         {
            tabMcBarProp.tabbarIndex = 0;
         }
         bodyEquipment2.visible = parentIndex == 5;
      }
      
      public function changeProp() : void
      {
         var _loc1_:int = 0;
         removePropAll();
         harvestItemVos();
         _loc1_ = 0;
         while(_loc1_ < onePageNum)
         {
            if(_loc1_ < itemVos.length)
            {
               propMessage.propBodys[_loc1_].addPropByItemVo(itemVos[_loc1_]);
               propMessage.propBodys[_loc1_].addEvent();
               propMessage.propBodys[_loc1_].newAddEventListener("click",onMouseHandler);
               propMessage.propBodys[_loc1_].newAddEventListener("mouseOver",onMouseHandler);
            }
            _loc1_++;
         }
         if(recordPage > 0)
         {
            numPagebar.tabbarIndex = 0;
            numPagebar.tabbarIndex = recordPage;
         }
      }
      
      private function removePropAll() : void
      {
         var _loc1_:int = 0;
         if(propMessage)
         {
            _loc1_ = 0;
            while(_loc1_ < onePageNum)
            {
               propMessage.propBodys[_loc1_].removeEvent();
               propMessage.propBodys[_loc1_].newRemoveEventListener("click",onMouseHandler);
               propMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
               _loc1_++;
            }
            propMessage.removePropAll();
         }
      }
      
      public function removeClickPropBody() : void
      {
         clickPropBody = null;
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = null;
         if(param1.type == "click")
         {
            if(param1.currentTarget.prop.soulVo)
            {
               clickPropBody = param1.currentTarget as PropBody;
               this.newDispatchEvent("CLICK_BAG_PROPBODY",clickPropBody.prop.itemVo.clone);
            }
            else if(param1.currentTarget.prop.propVo)
            {
               if(SoulModelManager.getIns().currIndex == 4)
               {
                  this.alert(0,"请从图鉴中导入合成");
               }
            }
            else if(param1.currentTarget.prop.soulBeadVo)
            {
               this.newDispatchEvent("CLICK_BAG_PROPBODY",param1.currentTarget.prop.itemVo.clone);
            }
         }
         else if(param1.type == "mouseOver")
         {
            _loc2_ = param1.currentTarget as PropBody;
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:TabBar = null;
         if(tabMcBarProp.tabbarIndex == 3)
         {
            if(numPagebar)
            {
               numPagebar.visible = false;
            }
            if(propMessage)
            {
               propMessage.visible = false;
            }
            if(bodyEquipment)
            {
               bodyEquipment.visible = true;
            }
         }
         else
         {
            if(numPagebar)
            {
               numPagebar.visible = true;
            }
            if(propMessage)
            {
               propMessage.visible = true;
            }
            if(bodyEquipment)
            {
               bodyEquipment.visible = false;
            }
            _loc2_ = param1.currentTarget as TabBar;
            if(_loc2_ == tabMcBarProp)
            {
               harvestItemVos();
               this.createNumPageBar();
            }
         }
      }
      
      private function harvestItemVos() : void
      {
         var vos:Vector.<ItemVo>;
         var i:int;
         var itemvo:ItemVo;
         var equipvo:EquipmentVo;
         itemCount = playVo.itemsBag.itemCount;
         if(tabMcBarProp.tabbarIndex == 0)
         {
            vos = new Vector.<ItemVo>();
            itemCount = playVo.soulBag.itemCount;
            i = 0;
            while(i < playVo.soulBag.itemVos.length)
            {
               itemvo = playVo.soulBag.itemVos[i];
               equipvo = ItemVoManager.getIns().getEquipmentVoById(itemvo.id);
               if(equipvo)
               {
                  if(equipvo.equType == 0)
                  {
                     vos.push(itemvo);
                  }
               }
               else
               {
                  vos.push(itemvo);
               }
               i = i + 1;
            }
            itemVos = vos.concat();
            filtrateEquipt();
         }
         else if(tabMcBarProp.tabbarIndex == 1)
         {
            itemVos = playVo.itemsBag.itemVos.concat();
            filtrateProp();
         }
         else if(tabMcBarProp.tabbarIndex == 2)
         {
            itemVos = playVo.soulBeadBag.itemVos.concat();
            itemCount = playVo.soulBeadBag.itemCount;
            itemCount = itemCount > 200 ? 200 : itemCount;
            itemVos.sort((function():*
            {
               var onSort:Function;
               return onSort = function(param1:ItemVo, param2:ItemVo):int
               {
                  var _loc3_:int = int(Unify.vo(param1.id,"SoulBead.xml").order);
                  var _loc4_:int = int(Unify.vo(param2.id,"SoulBead.xml").order);
                  if(_loc3_ == _loc4_)
                  {
                     return param1.id - param2.id;
                  }
                  return _loc4_ - _loc3_;
               };
            })());
         }
         else if(tabMcBarProp.tabbarIndex == 3)
         {
            itemVos = playVo.fashionsBag.itemVos.concat();
         }
      }
      
      private function filtrateProp() : void
      {
         var _loc1_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < itemVos.length)
         {
            _loc3_ = itemVos[_loc2_];
            _loc1_ = ItemVoManager.getIns().getPropPropType(_loc3_.id);
            if(_loc1_ != 86)
            {
               itemVos.splice(_loc2_,1);
               _loc2_--;
            }
            _loc2_++;
         }
      }
      
      private function filtrateEquipt() : void
      {
         var _loc1_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:int = 0;
         if(type == 8)
         {
            _loc2_ = 0;
            while(_loc2_ < itemVos.length)
            {
               _loc3_ = itemVos[_loc2_];
               _loc1_ = ItemVoManager.getIns().getPropQuality(_loc3_.id);
               if(_loc1_ < 4)
               {
                  itemVos.splice(_loc2_,1);
                  _loc2_--;
               }
               _loc2_++;
            }
         }
      }
      
      public function update(param1:int = 1) : void
      {
      }
      
      public function updateItem() : void
      {
         updateSpirit();
         if(tabMcBarProp.tabbarIndex == 1)
         {
            changeProp();
         }
      }
      
      public function updateCompose() : void
      {
         updateSpirit();
         changeProp();
      }
      
      public function addPropBody(param1:ItemVo) : void
      {
         if(param1.data == null)
         {
            playVo.addBagItemByVo(param1);
            changeProp();
         }
         else
         {
            bodyEquipment.addBagItemByVo(param1);
            bodyEquipment2.addBagItemByVo(param1);
         }
      }
      
      public function removePropBody() : void
      {
         if(clickPropBody)
         {
            if(clickPropBody.prop.itemVo.entityId)
            {
               playVo.removeBagByEntityId(clickPropBody.prop.itemVo.entityId);
            }
            else
            {
               playVo.removeBagItemById(clickPropBody.prop.ID);
            }
            changeProp();
         }
      }
      
      public function removeBagItemById(param1:int) : void
      {
         playVo.removeBagItemById(param1);
         changeProp();
      }
      
      public function removeBagByEntityId(param1:String) : void
      {
         if(playVo.removeBagByEntityId(param1))
         {
            changeProp();
         }
         else
         {
            bodyEquipment.removePropByEntityId(param1);
            bodyEquipment2.removePropByEntityId(param1);
         }
      }
      
      public function updateSpirit() : void
      {
         mainPanel["txt_lh"].width = 200;
         mainPanel["txt_lh"].text = "" + UserModelManager.getIns().getCurretPlayerInfo().spirit;
      }
      
      override public function dispose() : void
      {
         if(propMessage)
         {
            removePropAll();
            propMessage.dispose();
            propMessage = null;
         }
         if(tabMcBarProp)
         {
            tabMcBarProp.dispose();
            tabMcBarProp = null;
         }
         if(bodyEquipment)
         {
            bodyEquipment.removeFromParent(true);
            bodyEquipment = null;
            bodyEquipment2.removeFromParent(true);
            bodyEquipment2 = null;
         }
         mainPanel = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import models.vo.players.Equipment;
import models.vo.players.ItemVo;
import modules.refine.view.TwoProfession;
import modules.utils.prop.ItemPart;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class BodyEquipment extends TwoProfession
{
   
   public var pm1:PropMessage;
   
   public var pm2:PropMessage;
   
   public function BodyEquipment()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "soul";
      var _loc2_:MovieClip = getMovieClip("p1Bg");
      var _loc1_:MovieClip = getMovieClip("p2Bg");
      _loc2_.x = 568;
      _loc2_.y = 142;
      this.addChild(_loc2_);
      pm1 = createPropBodyMessage(30,55,4,4,10,0);
      this.addText(pm1);
      addPropBodyEvent(pm1);
      _loc2_.addChild(pm1);
      if(playerInfo.p2)
      {
         _loc1_.x = 568;
         _loc1_.y = 290;
         this.addChild(_loc1_);
         pm2 = createPropBodyMessage(30,55,4,4,10,0);
         this.addText(pm2);
         addPropBodyEvent(pm2);
         _loc1_.addChild(pm2);
      }
      update();
   }
   
   protected function addText(param1:PropMessage) : void
   {
      var _loc5_:int = 0;
      var _loc3_:String = null;
      var _loc2_:PropBody = null;
      var _loc4_:Array = ["soulArmour","soulWeapon","soulHelmet","soulOrnamen"];
      _loc5_ = 0;
      while(_loc5_ < _loc4_.length)
      {
         _loc3_ = ItemPart.getPartName(_loc4_[_loc5_]);
         _loc2_ = param1.propBodys[_loc5_];
         _loc2_.addEquipName(_loc3_);
         _loc5_++;
      }
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      super.onTabbarChange(param1);
      var _loc2_:McTabBar = param1.currentTarget as McTabBar;
      updateTwoweapons(_loc2_);
   }
   
   private function updateTwoweapons(param1:McTabBar) : void
   {
      var _loc3_:PropBody = null;
      var _loc4_:Equipment = null;
      var _loc5_:PropMessage = null;
      var _loc2_:int = 1;
      if(param1 == weaponsTabBar)
      {
         _loc3_ = pm1.propBodys[0];
         _loc5_ = pm1;
         if(weaponsTabBar.tabbarIndex == 0)
         {
            _loc4_ = playerInfo.p1.equipments;
         }
         else
         {
            _loc4_ = playerInfo.p1.children.equipments;
         }
      }
      if(param1 == weaponsTabBarP2)
      {
         _loc3_ = pm2.propBodys[0];
         _loc5_ = pm2;
         if(weaponsTabBarP2.tabbarIndex == 0)
         {
            _loc4_ = playerInfo.p2.equipments;
         }
         else
         {
            _loc4_ = playerInfo.p2.children.equipments;
         }
         _loc2_ = 2;
      }
      if(_loc3_)
      {
         _loc3_.removeProp();
         addProp(_loc5_,_loc4_,_loc2_);
      }
   }
   
   override protected function addPropBodyEvent(param1:PropMessage) : void
   {
      var _loc3_:int = 0;
      var _loc2_:int = int(param1.propBodys.length);
      _loc3_ = 0;
      while(_loc3_ < _loc2_)
      {
         param1.propBodys[_loc3_].addEvent();
         param1.propBodys[_loc3_].newAddEventListener("click",onMousePropHandler);
         param1.propBodys[_loc3_].newAddEventListener("mouseOver",onMousePropHandler);
         _loc3_++;
      }
   }
   
   override protected function removePropBodyAll(param1:PropMessage) : void
   {
      var _loc3_:int = 0;
      var _loc2_:int = int(param1.propBodys.length);
      _loc3_ = 0;
      while(_loc3_ < _loc2_)
      {
         param1.propBodys[_loc3_].removeEvent();
         param1.propBodys[_loc3_].newRemoveEventListener("click",onMousePropHandler);
         param1.propBodys[_loc3_].newRemoveEventListener("mouseOver",onMousePropHandler);
         _loc3_++;
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop)
      {
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
         }
         else
         {
            this.newDispatchEvent("CLICK_BODY_PROPBODY",_loc2_.prop.itemVo.clone);
         }
      }
   }
   
   private function addProp(param1:PropMessage, param2:Equipment, param3:int = 1) : void
   {
      var _loc8_:int = 0;
      var _loc6_:ItemVo = null;
      var _loc4_:PropBody = null;
      var _loc5_:Array = param2.souls;
      var _loc7_:Array = ["soulArmour","soulWeapon","soulHelmet","soulOrnamen"];
      _loc8_ = 0;
      while(_loc8_ < _loc5_.length)
      {
         _loc6_ = _loc5_[_loc8_];
         _loc4_ = param1.propBodys[_loc8_];
         _loc4_.icon.visible = true;
         if(_loc6_)
         {
            _loc6_.data = {
               "pNum":param3,
               "part":_loc7_[_loc8_]
            };
            _loc4_.addPropByItemVo(_loc6_);
            _loc4_.icon.visible = false;
         }
         _loc8_++;
      }
   }
   
   private function removePropAll() : void
   {
      pm1.removePropAll();
      if(pm2)
      {
         pm2.removePropAll();
      }
   }
   
   public function update() : void
   {
      removePropAll();
      if(hasOpenProfession(playerInfo.p1.charID) && weaponsTabBar)
      {
         updateTwoweapons(weaponsTabBar);
      }
      else
      {
         addProp(pm1,playerInfo.p1.equipments,1);
      }
      if(playerInfo.p2)
      {
         if(hasOpenProfession(playerInfo.p2.charID) && weaponsTabBarP2)
         {
            updateTwoweapons(weaponsTabBarP2);
         }
         else
         {
            addProp(pm2,playerInfo.p2.equipments,2);
         }
      }
   }
   
   public function removePropByEntityId(param1:String) : void
   {
      var _loc2_:ItemVo = playerInfo.p1.equipments.getItemByEntityId(param1);
      if(_loc2_)
      {
         playerInfo.p1.equipments.removeItem(_loc2_);
         playerInfo.p1.children.equipments.removeItem(_loc2_);
      }
      if(playerInfo.p2)
      {
         _loc2_ = playerInfo.p2.equipments.getItemByEntityId(param1);
         if(_loc2_)
         {
            playerInfo.p2.equipments.removeItem(_loc2_);
            playerInfo.p2.children.equipments.removeItem(_loc2_);
         }
      }
      update();
   }
   
   public function addBagItemByVo(param1:ItemVo) : void
   {
      if(param1.data.pNum == 1)
      {
         playerInfo.p1.equipments.removeItem(param1);
         playerInfo.p1.children.equipments.removeItem(param1);
         playerInfo.p1.equipments.addItem(param1);
         playerInfo.p1.children.equipments.addItem(param1);
      }
      else if(param1.data.pNum == 2)
      {
         playerInfo.p2.equipments.removeItem(param1);
         playerInfo.p2.children.equipments.removeItem(param1);
         playerInfo.p2.equipments.addItem(param1);
         playerInfo.p2.children.equipments.addItem(param1);
      }
      update();
   }
   
   override public function dispose() : void
   {
      if(pm1)
      {
         removePropBodyAll(pm1);
         pm1.removePropAll();
         pm1.removeFromParent(true);
         pm1 = null;
      }
      if(pm2)
      {
         removePropBodyAll(pm2);
         pm2.removePropAll();
         pm2.removeFromParent(true);
         pm2 = null;
      }
      super.dispose();
   }
}

class BodyEquipment2 extends BodyEquipment
{
   
   public function BodyEquipment2()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "soul";
      var _loc2_:MovieClip = getMovieClip("bodyItem");
      var _loc1_:MovieClip = getMovieClip("bodyItem");
      _loc2_.pNumMc.gotoAndStop(1);
      _loc1_.pNumMc.gotoAndStop(2);
      _loc2_.x = 74;
      _loc2_.y = 101;
      this.addChild(_loc2_);
      pm1 = createPropBodyMessage(98,7,4,4,20,0);
      this.addText(pm1);
      addPropBodyEvent(pm1);
      _loc2_.addChild(pm1);
      if(playerInfo.p2)
      {
         _loc1_.x = 74;
         _loc1_.y = 175;
         this.addChild(_loc1_);
         pm2 = createPropBodyMessage(98,7,4,4,20,0);
         this.addText(pm2);
         addPropBodyEvent(pm2);
         _loc1_.addChild(pm2);
      }
      update();
   }
}
