package modules.wardRobe
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.managers.ClickRoleHead;
   import models.vo.UserVO;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.basic.BasicHelp;
   import modules.utils.CreateComponent;
   import modules.utils.ModuleRole;
   import modules.utils.TwoWeapon;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import modules.wardRobe.model.WardRobeManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class WardRobeModule extends ModuleBasic
   {
      
      private var role:ModuleRole;
      
      private var tabbar:McTabBar;
      
      private var tempEquip:Equipment;
      
      private var mainPanel:MovieClip;
      
      private var propMessage:PropMessage;
      
      private var onePageNum:int;
      
      private var twoWeapon:TwoWeapon;
      
      private var heart:int = 0;
      
      private var roleHead:ClickRoleHead;
      
      private var txtBottom:TextField;
      
      public function WardRobeModule()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "wardRobe";
         mainPanel = getMovieClip("mainPanel");
         this.addChild(mainPanel);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(181);
         help.tip.addDisplayEvent("btnReset",182);
         this.createRoleHead();
         this.createTwoWeapon();
         this.createRole();
         this.createProp();
         this.createText();
         this.createTabbar();
         heart = twoWeapon.tabbarIndex;
         ClickRoleHead.setHeart(heart);
         this.updateUserVo();
         roleHead.tabbarIndex = ClickRoleHead.pNum - 1;
      }
      
      private function createRoleHead() : void
      {
         roleHead = new ClickRoleHead();
         roleHead.addLeftCenter();
         this.addChild(roleHead);
      }
      
      private function createTwoWeapon() : void
      {
         twoWeapon = new TwoWeapon();
         twoWeapon.newAddEventListener("event-click",onTwoWeapon);
         this.addChild(twoWeapon);
         this.updateTwoPos();
      }
      
      private function updateTwoPos() : void
      {
         twoWeapon.setPosition(new Point(310,160),new Point(310,220));
      }
      
      private function onTwoWeapon(param1:MoonEvent) : void
      {
         heart = Number(param1.data);
         ClickRoleHead.setHeart(heart);
         this.updateUserVo();
      }
      
      private function createText() : void
      {
         this.createTitleText(77,358,272,"单击图标可进行装备试穿",179,"center",20,16737792,true,0);
         this.createTitleText(75,498,280,"角色外观有限显示规则：衣柜>时装>装备",180,"center",14);
         txtBottom = this.createTextField(0,552,940,20,"center",16);
      }
      
      private function createTabbar() : void
      {
         var _loc1_:Array = ["btn1","btn2","btn3","btn4","btn5"];
         tabbar = this.getMcTabBar(_loc1_,mainPanel);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar)
         {
            this.newDispatchEvent("change",tabbar.tabbarIndex);
            txtBottom.text = Unify.tip(476 + tabbar.tabbarIndex);
         }
      }
      
      private function createRole() : void
      {
         role = new ModuleRole(true);
         this.addChild(role);
         role.x = 215;
         role.y = 329;
      }
      
      public function updateTowHeart() : void
      {
         if(twoWeapon)
         {
            twoWeapon.createTwoweapons();
            this.updateTwoPos();
         }
      }
      
      public function updateUserVo() : void
      {
         var _loc1_:UserVO = null;
         if(ClickRoleHead.userVo.currentChildern == null)
         {
            if(heart == 0)
            {
               _loc1_ = ClickRoleHead.userVo.currentUserVo;
            }
            else
            {
               _loc1_ = ClickRoleHead.userVo.currentUserVo.children;
            }
         }
         else if(heart == 0)
         {
            _loc1_ = ClickRoleHead.userVo.currentUserVo.parent;
         }
         else
         {
            _loc1_ = ClickRoleHead.userVo.currentUserVo;
         }
         if(_loc1_)
         {
            this.role.updateRole(_loc1_);
            tempEquip = role.tempEquip;
            this.updateProp();
         }
         else
         {
            CreateComponent.createAutoWarnBar("数据初始化中,请再次切换试试");
         }
      }
      
      protected function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         onePageNum = 4;
         this.propMessage = this.createPropBodyMessage(117,390,onePageNum,onePageNum,6);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            switch(_loc2_)
            {
               case 0:
                  _loc1_.data[0] = "wardRobeWeapon";
                  _loc1_.data[1] = "wardRobeWeaponTwo";
                  _loc1_.addEquipName("武器");
                  break;
               case 1:
                  _loc1_.data[0] = "wardRobeArmor";
                  _loc1_.data[1] = "wardRobeArmorTwo";
                  _loc1_.addEquipName("防具");
                  break;
               case 2:
                  _loc1_.data[0] = "wardRobeWing";
                  _loc1_.data[1] = "wardRobeWingTwo";
                  _loc1_.addEquipName("翅膀");
                  break;
               case 3:
                  _loc1_.data[0] = "wardRobeTitle";
                  _loc1_.data[1] = "wardRobeTitleTwo";
                  _loc1_.addEquipName("");
                  _loc1_.getPropBg().visible = false;
                  _loc1_.x = 40;
                  _loc1_.y = -220;
            }
            _loc2_++;
         }
      }
      
      public function updateProp(param1:Object = null) : void
      {
         var _loc6_:Equipment = null;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         if(param1 == null)
         {
            _loc6_ = ClickRoleHead.userVo.equipments;
            _loc4_ = heart == 0 ? _loc6_.wardRobe : _loc6_.wardRobeTwo;
            _loc7_ = 0;
            for(; _loc7_ < onePageNum; _loc7_++)
            {
               _loc3_ = propMessage.propBodys[_loc7_];
               _loc2_ = int(_loc4_[_loc7_]);
               if(_loc3_.prop)
               {
                  if(_loc2_ == _loc3_.prop.ID)
                  {
                     continue;
                  }
               }
               this.removeProp(_loc3_);
               if(_loc2_ > 0)
               {
                  this.addProp(_loc3_,_loc2_);
               }
            }
            role.updateTempRole();
         }
         else
         {
            _loc2_ = int(param1.id);
            _loc5_ = int(param1.type);
            _loc7_ = 0;
            while(_loc7_ < onePageNum)
            {
               _loc3_ = propMessage.propBodys[_loc7_];
               if(_loc3_.data[heart] == param1.part)
               {
                  if(_loc5_ == -1)
                  {
                     this.removeProp(_loc3_);
                  }
                  else
                  {
                     this.addProp(_loc3_,_loc2_);
                  }
               }
               _loc7_++;
            }
         }
      }
      
      private function removeProp(param1:PropBody) : void
      {
         if(param1.prop)
         {
            param1.icon.visible = true;
            param1.removeProp();
            tempEquip[param1.data[heart]] = -1;
            this.updateReset();
         }
      }
      
      private function addProp(param1:PropBody, param2:int) : void
      {
         var _loc3_:MovieClip = null;
         tempEquip[param1.data[heart]] = param2;
         param1.addPropByItemVo(new ItemVo(param2,0));
         param1.icon.visible = false;
         this.removePBEvent(param1);
         this.addPBEvent(param1);
         if(WardRobeManager.getIns().inBodyWardBore(param2) == false)
         {
            _loc3_ = this.getMovieClip("equip");
            _loc3_.x = _loc3_.y = -5;
            _loc3_.gotoAndStop(2);
            param1.prop.addChild(_loc3_);
            if(param1.getPropBg().visible == false)
            {
               _loc3_.x = -20;
            }
         }
         this.updateReset();
      }
      
      public function updateTryOn(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:PropBody = null;
         var _loc4_:String = null;
         var _loc2_:int = int(param1.id);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = propMessage.propBodys[_loc5_];
            _loc4_ = WardRobeManager.getIns().getPartByHeart(param1.part);
            if(!WardRobeManager.getIns().checkPartAndHeart(_loc4_))
            {
               return;
            }
            if(_loc3_.data[heart] == _loc4_)
            {
               this.addProp(_loc3_,_loc2_);
            }
            _loc5_++;
         }
         role.updateTempRole();
      }
      
      private function updateReset() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            if(_loc1_.prop)
            {
               if(WardRobeManager.getIns().inBodyWardBore(_loc1_.prop.ID) == false)
               {
                  _loc2_++;
               }
            }
            _loc3_++;
         }
         if(_loc2_ > 0)
         {
            show("btnReset");
         }
         else
         {
            hide("btnReset");
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc7_:String = null;
         var _loc5_:Object = null;
         var _loc3_:Boolean = false;
         var _loc8_:String = null;
         var _loc6_:String = null;
         var _loc4_:PropBody = param1.currentTarget as PropBody;
         if(_loc4_.prop)
         {
            _loc2_ = _loc4_.prop.ID;
            if(param1.type == "click")
            {
               _loc7_ = String(_loc4_.data[heart]);
               if(ClickRoleHead.userVo.equipments[_loc7_] == _loc2_)
               {
                  _loc5_ = {
                     "pNum":ClickRoleHead.pNum,
                     "type":"wardrobe",
                     "part":_loc7_,
                     "id":_loc2_
                  };
                  this.newDispatchEvent("event-click",_loc5_);
               }
               this.removeProp(_loc4_);
               role.updateTempRole();
               _loc3_ = WardRobeManager.getIns().inBodyWardBore(_loc2_);
               if(_loc3_ == false)
               {
                  _loc2_ = WardRobeManager.getIns().inBodyWardBoreByPart(_loc7_);
                  if(_loc2_ > 0)
                  {
                     this.addProp(_loc4_,_loc2_);
                  }
               }
            }
            else
            {
               _loc8_ = Unify.vo(_loc2_,"WardRobe.xml").name;
               _loc6_ = "名称：" + _loc8_;
               _loc6_ = TipsManager.white(_loc6_ + "\n单击可卸下");
               TipsManager.getIns().showSimple(_loc6_,_loc4_);
            }
         }
      }
      
      protected function addPBEvent(param1:PropBody) : void
      {
         if(param1.prop)
         {
            param1.addEvent();
            param1.newAddEventListener("click",onMousePropHandler);
            param1.newAddEventListener("mouseOver",onMousePropHandler);
         }
      }
      
      protected function removePBEvent(param1:PropBody) : void
      {
         if(param1)
         {
            param1.removeEvent();
            param1.newRemoveEventListener("click",onMousePropHandler);
            param1.newRemoveEventListener("mouseOver",onMousePropHandler);
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainPanel[param1];
      }
      
      public function hide(param1:String) : void
      {
         mainPanel[param1] ? (mainPanel[param1].visible = false) : null;
      }
      
      public function show(param1:String) : void
      {
         mainPanel[param1] ? (mainPanel[param1].visible = true) : null;
      }
      
      override public function destroy() : void
      {
         ClickRoleHead.initData();
         if(role)
         {
            role.removeFromParent(true);
            role = null;
         }
         super.destroy();
      }
   }
}

