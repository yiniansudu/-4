package modules.refine.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.backPack.model.BackpackModelManager;
   import modules.basic.BasicView;
   import modules.refine.model.RefineTypeManager;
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
      
      private var bodyYiPan:BodyYiPan;
      
      private var posData:Object = {};
      
      private var txtTip:TextField;
      
      public function BagView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc1_:MovieClip = null;
         playVo = UserModelManager.getIns().getCurretPlayerInfo();
         this.moduleName = "refine";
         mainPanel = getMovieClip("bag_panel");
         this.addChild(mainPanel);
         txtTip = this.createTextField(563,527,325,25,"center",16);
         txtTip.text = Unify.tip(419);
         createBodyPropMessage();
         createPropMessage();
         updateSpirit();
         createNumPageBar();
         var _loc4_:Array = new Array("btn_zb","btn_dj","btn_sz","btn_dqzb","bag_yipan","body_yipan");
         tabMcBarProp = getMcTabBar(_loc4_,mainPanel);
         tabMcBarProp.tabbarIndex = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            _loc1_ = mainPanel[_loc2_];
            posData[_loc2_] = {
               "x":_loc1_.x,
               "y":_loc1_.y
            };
            _loc3_++;
         }
      }
      
      private function createNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc1_:int = Math.ceil(playVo.itemsBag.itemCount / onePageNum);
         if(_loc1_ >= 2)
         {
            numPagebar = getNumMcTabBar(740,445,_loc1_);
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
         bodyYiPan = new BodyYiPan();
         bodyYiPan.visible = false;
         this.addChild(bodyYiPan);
         bodyYiPan.newAddEventListener("CLICK_BODY_PROPBODY",onBodyPropbody);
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
         itemVos = playVo.equipsBag.itemVos.concat();
         changeProp();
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
         if(recordPage == 1)
         {
            numPagebar.tabbarIndex = 0;
            numPagebar.tabbarIndex = 1;
         }
         else if(recordPage == 2)
         {
            numPagebar.tabbarIndex = 0;
            numPagebar.tabbarIndex = 2;
         }
         else if(recordPage == 3)
         {
            numPagebar.tabbarIndex = 0;
            numPagebar.tabbarIndex = 3;
         }
         else if(recordPage == 4)
         {
            numPagebar.tabbarIndex = 0;
            numPagebar.tabbarIndex = 4;
         }
         else if(recordPage == 5)
         {
            numPagebar.tabbarIndex = 0;
            numPagebar.tabbarIndex = 5;
         }
         else if(recordPage == 6)
         {
            numPagebar.tabbarIndex = 0;
            numPagebar.tabbarIndex = 6;
         }
         else if(recordPage == 7)
         {
            numPagebar.tabbarIndex = 0;
            numPagebar.tabbarIndex = 7;
         }
         else if(recordPage == 8)
         {
            numPagebar.tabbarIndex = 0;
            numPagebar.tabbarIndex = 8;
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
            clickPropBody = param1.currentTarget as PropBody;
            this.newDispatchEvent("CLICK_BAG_PROPBODY",clickPropBody.prop.itemVo.clone);
         }
         else if(param1.type == "mouseOver")
         {
            _loc2_ = param1.currentTarget as PropBody;
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      protected function get isQH() : Boolean
      {
         return this.type == 1 || this.type == 5;
      }
      
      protected function get isZl() : Boolean
      {
         return this.type == 9;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabMcBarProp.tabbarIndex;
         if(bodyEquipment)
         {
            bodyEquipment.visible = false;
         }
         if(bodyYiPan)
         {
            bodyYiPan.visible = false;
         }
         if(_loc2_ == 3 || _loc2_ == 5)
         {
            if(numPagebar)
            {
               numPagebar.visible = false;
            }
            if(propMessage)
            {
               propMessage.visible = false;
            }
            if(_loc2_ == 3)
            {
               if(bodyEquipment)
               {
                  bodyEquipment.visible = true;
                  bodyEquipment.update();
               }
            }
            else if(bodyYiPan)
            {
               bodyYiPan.visible = true;
               bodyYiPan.update();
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
         }
         var _loc3_:TabBar = param1.currentTarget as TabBar;
         if(_loc3_ == tabMcBarProp)
         {
            if(numPagebar)
            {
               harvestItemVos();
               numPagebar.tabbarIndex = 0;
            }
            else
            {
               changeProp();
            }
         }
         txtTip.visible = _loc2_ == 2;
      }
      
      private function harvestItemVos() : void
      {
         var _loc1_:Vector.<ItemVo> = undefined;
         if(tabMcBarProp.tabbarIndex == 0)
         {
            _loc1_ = RefineTypeManager.getIns().getItemVoEquips();
            itemVos = _loc1_.concat();
            filtrateEquipt();
         }
         else if(tabMcBarProp.tabbarIndex == 1)
         {
            itemVos = RefineTypeManager.getIns().getItemVoProps();
            filtrateProp();
         }
         else if(tabMcBarProp.tabbarIndex == 2)
         {
            itemVos = playVo.fashionsBag.itemVos.concat();
         }
         else if(tabMcBarProp.tabbarIndex == 4)
         {
            itemVos = playVo.yiPanBag.itemVos.concat();
         }
      }
      
      private function filtrateProp() : void
      {
         var _loc1_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:int = 0;
         if(type == 1)
         {
            _loc2_ = 0;
            while(_loc2_ < itemVos.length)
            {
               _loc3_ = itemVos[_loc2_];
               _loc1_ = ItemVoManager.getIns().getPropPropType(_loc3_.id);
               if(_loc1_ != 6 && _loc1_ != 7)
               {
                  itemVos.splice(_loc2_,1);
                  _loc2_--;
               }
               _loc2_++;
            }
         }
         else if(type == 4)
         {
            _loc2_ = 0;
            while(_loc2_ < itemVos.length)
            {
               _loc3_ = itemVos[_loc2_];
               _loc1_ = ItemVoManager.getIns().getPropPropType(_loc3_.id);
               if(_loc1_ != 6 && _loc1_ != 73)
               {
                  itemVos.splice(_loc2_,1);
                  _loc2_--;
               }
               _loc2_++;
            }
         }
         else if(type == 5 || type == 9)
         {
            _loc2_ = 0;
            while(_loc2_ < itemVos.length)
            {
               _loc3_ = itemVos[_loc2_];
               _loc1_ = ItemVoManager.getIns().getPropPropType(_loc3_.id);
               if(_loc1_ < 200 || _loc1_ > 299)
               {
                  itemVos.splice(_loc2_,1);
                  _loc2_--;
               }
               _loc2_++;
            }
         }
      }
      
      private function filtrateEquipt() : void
      {
         var _loc3_:int = 0;
         var _loc7_:ItemVo = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc1_:Boolean = false;
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         if(type == 7 || type == 8)
         {
            _loc4_ = Unify.vos("EquipmentPromoteType.xml");
            _loc6_ = 0;
            while(_loc6_ < itemVos.length)
            {
               _loc7_ = itemVos[_loc6_];
               _loc1_ = true;
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc2_ = _loc4_[_loc5_];
                  if(_loc7_.id == _loc2_.originalEqu || _loc7_.id == _loc2_.oldEqu)
                  {
                     _loc1_ = false;
                     break;
                  }
                  _loc5_++;
               }
               if(_loc1_)
               {
                  itemVos.splice(_loc6_,1);
                  _loc6_--;
               }
               _loc6_++;
            }
         }
      }
      
      public function update(param1:int = 1) : void
      {
         var _loc2_:MovieClip = null;
         var _loc4_:Object = null;
         this.type = param1;
         mainPanel["btn_dqzb"].visible = false;
         mainPanel["btn_handbook"].visible = false;
         mainPanel["bag_yipan"].visible = false;
         mainPanel["body_yipan"].visible = false;
         mainPanel["btn_dj"].visible = true;
         mainPanel["btn_zb"].visible = true;
         for(var _loc3_:String in posData)
         {
            _loc2_ = mainPanel[_loc3_];
            _loc4_ = posData[_loc3_];
            _loc2_.x = _loc4_.x;
            _loc2_.y = _loc4_.y;
         }
         if(param1 == 1)
         {
            tabMcBarProp.tabbarIndex = 3;
            mainPanel["btn_sz"].visible = false;
            mainPanel["btn_dqzb"].visible = true;
            mainPanel["btn_dqzb"].x = mainPanel["btn_sz"].x;
         }
         else if(param1 == 2)
         {
            tabMcBarProp.tabbarIndex = 0;
            mainPanel["btn_sz"].visible = true;
            mainPanel["btn_handbook"].visible = true;
         }
         else if(param1 == 3)
         {
            tabMcBarProp.tabbarIndex = 1;
            mainPanel["btn_sz"].visible = false;
         }
         else if(param1 == 4)
         {
            tabMcBarProp.tabbarIndex = 0;
            mainPanel["btn_sz"].visible = false;
         }
         else if(param1 == 5)
         {
            tabMcBarProp.tabbarIndex = 3;
            mainPanel["btn_sz"].visible = false;
            mainPanel["btn_dqzb"].visible = true;
            mainPanel["btn_dqzb"].x = mainPanel["btn_sz"].x;
            if(RecordNewManager.getIns().openYiPan)
            {
               mainPanel["bag_yipan"].visible = true;
               mainPanel["bag_yipan"].x = mainPanel["btn_dqzb"].x + 98;
            }
         }
         else if(param1 == 6)
         {
            tabMcBarProp.tabbarIndex = 0;
            mainPanel["btn_sz"].visible = false;
         }
         else if(param1 == 7 || param1 == 8)
         {
            tabMcBarProp.tabbarIndex = 0;
            mainPanel["btn_sz"].visible = false;
            mainPanel["btn_dqzb"].visible = false;
         }
         else if(param1 == 9)
         {
            tabMcBarProp.tabbarIndex = 5;
            mainPanel["btn_sz"].visible = false;
            mainPanel["btn_zb"].visible = false;
            mainPanel["btn_dqzb"].visible = false;
            mainPanel["bag_yipan"].visible = true;
            mainPanel["body_yipan"].visible = true;
            mainPanel["bag_yipan"].x = mainPanel["btn_zb"].x;
            mainPanel["body_yipan"].x = mainPanel["btn_sz"].x;
         }
         else if(param1 == 10)
         {
            tabMcBarProp.tabbarIndex = 4;
            this.hides(["btn_dj","btn_zb"]);
            this.show("bag_yipan");
            mainPanel["bag_yipan"].x = mainPanel["btn_zb"].x;
         }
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
            if(bodyEquipment && isQH)
            {
               bodyEquipment.addBagItemByVo(param1);
            }
            if(bodyYiPan && isZl)
            {
               bodyYiPan.addBagItemByVo(param1);
            }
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
            if(bodyEquipment && isQH)
            {
               bodyEquipment.removePropByEntityId(param1);
            }
            if(bodyYiPan && isZl)
            {
               bodyYiPan.removePropByEntityId(param1);
            }
         }
      }
      
      public function updateSpirit() : void
      {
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
         }
         mainPanel = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import models.vo.module.ItemVoManager;
import models.vo.players.Equipment;
import models.vo.players.ItemVo;
import modules.refine.view.TwoProfession;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class BodyEquipment extends TwoProfession
{
   
   public var pm1:PropMessage;
   
   public var pm2:PropMessage;
   
   protected var bg1:MovieClip;
   
   protected var bg2:MovieClip;
   
   public function BodyEquipment()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "refine";
      createPropMessage();
      update();
      createTwoweapons(bg1,bg2);
   }
   
   protected function createPropMessage() : void
   {
      var _loc1_:int = int(propBodyNum);
      bg1 = getMovieClip("p1Bg");
      bg2 = getMovieClip("p2Bg");
      bg1.x = 568;
      bg1.y = 142;
      this.addChild(bg1);
      pm1 = createPropBodyMessage(60,55,_loc1_,_loc1_,20,0);
      addPropBodyEvent(pm1);
      bg1.addChild(pm1);
      this.setFrame(bg1,bg2);
      if(playerInfo.p2)
      {
         bg2.x = 568;
         bg2.y = 290;
         this.addChild(bg2);
         pm2 = createPropBodyMessage(60,55,_loc1_,_loc1_,20,0);
         addPropBodyEvent(pm2);
         bg2.addChild(pm2);
      }
   }
   
   protected function get propBodyNum() : int
   {
      return 3;
   }
   
   protected function setFrame(param1:MovieClip, param2:MovieClip) : void
   {
      param1.pNumIcon.gotoAndStop(1);
      param2.pNumIcon.gotoAndStop(1);
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      super.onTabbarChange(param1);
      var _loc2_:McTabBar = param1.currentTarget as McTabBar;
      updateTwoweapons(_loc2_);
   }
   
   protected function updateTwoweapons(param1:McTabBar) : void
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
            if(_loc2_.prop.visible)
            {
               TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
            }
         }
         else
         {
            this.newDispatchEvent("CLICK_BODY_PROPBODY",_loc2_.prop.itemVo.clone);
            TipsManager.getIns().removeTips();
         }
      }
   }
   
   protected function addProp(param1:PropMessage, param2:Equipment, param3:int = 1) : void
   {
      if(param2.weapon)
      {
         param2.weapon.data = {
            "pNum":param3,
            "part":"weapon"
         };
         param1.propBodys[0].addPropByItemVo(param2.weapon);
      }
      if(param2.armor)
      {
         param2.armor.data = {
            "pNum":param3,
            "part":"armor"
         };
         param1.propBodys[1].addPropByItemVo(param2.armor);
      }
      if(param2.ornament)
      {
         param2.ornament.data = {
            "pNum":param3,
            "part":"ornament"
         };
         param1.propBodys[2].addPropByItemVo(param2.ornament);
      }
      if(param2.weaponTwo)
      {
         param2.weaponTwo.data = {
            "pNum":param3,
            "part":"weaponTwo"
         };
         param1.propBodys[0].addPropByItemVo(param2.weaponTwo);
      }
   }
   
   protected function removePropAll() : void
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
      if(_loc2_ == null)
      {
         _loc2_ = playerInfo.p1.children.equipments.getItemByEntityId(param1);
      }
      if(_loc2_)
      {
         if(ItemVoManager.getIns().getPropPart(_loc2_.id) == "weapon")
         {
            playerInfo.p1.equipments.removeItem(_loc2_);
         }
         else if(ItemVoManager.getIns().getPropPart(_loc2_.id) == "weaponTwo")
         {
            playerInfo.p1.children.equipments.removeItem(_loc2_);
         }
         else
         {
            playerInfo.p1.equipments.removeItem(_loc2_);
            playerInfo.p1.children.equipments.removeItem(_loc2_);
         }
      }
      if(playerInfo.p2)
      {
         _loc2_ = playerInfo.p2.equipments.getItemByEntityId(param1);
         if(_loc2_ == null)
         {
            _loc2_ = playerInfo.p2.children.equipments.getItemByEntityId(param1);
         }
         if(_loc2_)
         {
            if(ItemVoManager.getIns().getPropPart(_loc2_.id) == "weapon")
            {
               playerInfo.p2.equipments.removeItem(_loc2_);
            }
            else if(ItemVoManager.getIns().getPropPart(_loc2_.id) == "weaponTwo")
            {
               playerInfo.p2.children.equipments.removeItem(_loc2_);
            }
            else
            {
               playerInfo.p2.equipments.removeItem(_loc2_);
               playerInfo.p2.children.equipments.removeItem(_loc2_);
            }
         }
      }
      update();
   }
   
   public function addBagItemByVo(param1:ItemVo) : void
   {
      if(param1.data is String)
      {
         return;
      }
      if(param1.data.pNum == 1)
      {
         if(ItemVoManager.getIns().getPropPart(param1.id) == "weapon")
         {
            playerInfo.p1.equipments.addItem(param1);
         }
         else if(ItemVoManager.getIns().getPropPart(param1.id) == "weaponTwo")
         {
            playerInfo.p1.children.equipments.addItem(param1);
         }
         else
         {
            playerInfo.p1.equipments.addItem(param1);
            playerInfo.p1.children.equipments.addItem(param1);
         }
      }
      else if(param1.data.pNum == 2)
      {
         if(ItemVoManager.getIns().getPropPart(param1.id) == "weapon")
         {
            playerInfo.p2.equipments.addItem(param1);
         }
         else if(ItemVoManager.getIns().getPropPart(param1.id) == "weaponTwo")
         {
            playerInfo.p2.children.equipments.addItem(param1);
         }
         else
         {
            playerInfo.p2.equipments.addItem(param1);
            playerInfo.p2.children.equipments.addItem(param1);
         }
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

class BodyYiPan extends BodyEquipment
{
   
   protected var currPropBody:PropBody;
   
   protected var equip:ItemVo;
   
   protected var pm10:PropBody;
   
   protected var pm13:PropBody;
   
   protected var pm20:PropBody;
   
   protected var pm23:PropBody;
   
   public function BodyYiPan()
   {
      super();
   }
   
   override protected function setFrame(param1:MovieClip, param2:MovieClip) : void
   {
      param1.pNumIcon.gotoAndStop(2);
      param2.pNumIcon.gotoAndStop(2);
   }
   
   override protected function createPropMessage() : void
   {
      super.createPropMessage();
      pm10 = pm1.propBodys[0];
      pm13 = pm1.propBodys[3];
      pm13.x = pm10.x;
      pm13.y = pm10.y;
      if(pm2)
      {
         pm20 = pm2.propBodys[0];
         pm23 = pm2.propBodys[3];
         pm23.x = pm20.x;
         pm23.y = pm20.y;
      }
   }
   
   override protected function get propBodyNum() : int
   {
      return 4;
   }
   
   override public function addBagItemByVo(param1:ItemVo) : void
   {
      if(equip)
      {
         equip.yiPanInfo[0] = param1.orgData;
         super.addBagItemByVo(equip);
      }
   }
   
   override public function removePropByEntityId(param1:String) : void
   {
      if(currPropBody)
      {
         super.removePropByEntityId(currPropBody.data.entityId);
         currPropBody.removeProp();
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop)
      {
         if(param1.type == "mouseOver")
         {
            if(_loc2_.prop.visible)
            {
               TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
            }
         }
         else
         {
            currPropBody = _loc2_;
            this.newDispatchEvent("CLICK_BODY_PROPBODY",_loc2_.prop.itemVo);
            TipsManager.getIns().removeTips();
            equip = _loc2_.data as ItemVo;
         }
      }
   }
   
   override protected function addProp(param1:PropMessage, param2:Equipment, param3:int = 1) : void
   {
      var _loc5_:Object = null;
      var _loc4_:ItemVo = null;
      if(param2.weapon)
      {
         _loc5_ = {
            "pNum":param3,
            "part":"weapon"
         };
         if(param2.weapon.yiPanInfo.length > 0)
         {
            _loc4_ = param2.weapon;
            addPropByObject(param1.propBodys[0],_loc5_,param2.weapon.yiPanInfo[0],_loc4_);
         }
      }
      if(param2.armor)
      {
         _loc5_ = {
            "pNum":param3,
            "part":"armor"
         };
         if(param2.armor.yiPanInfo.length > 0)
         {
            _loc4_ = param2.armor;
            addPropByObject(param1.propBodys[1],_loc5_,param2.armor.yiPanInfo[0],_loc4_);
         }
      }
      if(param2.ornament)
      {
         _loc5_ = {
            "pNum":param3,
            "part":"ornament"
         };
         if(param2.ornament.yiPanInfo.length > 0)
         {
            _loc4_ = param2.ornament;
            addPropByObject(param1.propBodys[2],_loc5_,param2.ornament.yiPanInfo[0],_loc4_);
         }
      }
      if(param2.weaponTwo)
      {
         _loc5_ = {
            "pNum":param3,
            "part":"weaponTwo"
         };
         if(param2.weaponTwo.yiPanInfo.length > 0)
         {
            _loc4_ = param2.weaponTwo;
            addPropByObject(param1.propBodys[3],_loc5_,param2.weaponTwo.yiPanInfo[0],_loc4_);
         }
      }
   }
   
   override protected function updateTwoweapons(param1:McTabBar) : void
   {
      super.updateTwoweapons(param1);
      if(param1 == weaponsTabBar)
      {
         pm10.visible = pm13.visible = false;
         param1.tabbarIndex == 0 ? (pm10.visible = true) : (pm13.visible = true);
      }
      if(param1 == weaponsTabBarP2)
      {
         pm20.visible = pm23.visible = false;
         param1.tabbarIndex == 0 ? (pm20.visible = true) : (pm23.visible = true);
      }
   }
   
   protected function addPropByObject(param1:PropBody, param2:Object, param3:Object, param4:ItemVo) : void
   {
      var _loc5_:ItemVo = new ItemVo();
      _loc5_.buildFromObject(param3);
      _loc5_.data = {
         "body":true,
         "pNum":param2.pNum,
         "part":param2.part
      };
      param1.addPropByItemVo(_loc5_);
      param1.data = param4;
      param4.data = {
         "pNum":param2.pNum,
         "part":param2.part
      };
   }
}
