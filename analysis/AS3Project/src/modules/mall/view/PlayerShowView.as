package modules.mall.view
{
   import flash.geom.Point;
   import models.managers.ClickRoleHead;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingFacadeVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.ModuleRole;
   import modules.utils.TwoWeapon;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class PlayerShowView extends BasicView
   {
      
      private var playBtnTab:McTabBar;
      
      private var propMessage:PropMessage;
      
      private var type:int;
      
      private var wingFacadeVos:Vector.<WingFacadeVo>;
      
      private var role:ModuleRole;
      
      private var heart:int = 0;
      
      private var pNum:int = 1;
      
      private var tempEquip:Equipment;
      
      private var oldEquip:Object;
      
      private var twoWeapon:TwoWeapon;
      
      public function PlayerShowView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         mainPanel = getMovieClip("player_panel");
         mainPanel.x = 72;
         mainPanel.y = 105;
         this.addChild(mainPanel);
         mainPanel.btn_1p.visible = false;
         mainPanel.btn_2p.visible = false;
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            mainPanel.btn_1p.visible = true;
            mainPanel.btn_2p.visible = true;
            playBtnTab = getMcTabBar(["btn_1p","btn_2p"],mainPanel);
            playBtnTab.tabbarIndex = 0;
         }
         createPropMessage();
         createTwoWeapon();
      }
      
      private function createPropMessage() : void
      {
         var _loc1_:int = 0;
         propMessage = this.createPropBodyMessage(70,275,2,2,30);
         mainPanel.addChild(propMessage);
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            propMessage.propBodys[_loc1_].addEvent();
            propMessage.propBodys[_loc1_].newAddEventListener("click",onMouseHandler);
            propMessage.propBodys[_loc1_].newAddEventListener("mouseOver",onMouseHandler);
            _loc1_++;
         }
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            removeFashion(propMessage.propBodys.indexOf(_loc2_));
            TipsManager.getIns().removeTips();
         }
         else if(_loc2_.prop)
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"mall");
         }
      }
      
      public function removeFashion(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc2_:PropBody = propMessage.propBodys[param1];
         if(_loc2_.prop)
         {
            _loc2_.icon.visible = true;
            _loc2_.removeProp();
            _loc3_ = _loc2_.data[heart];
            tempEquip[_loc3_] = oldEquip[_loc3_] || -1;
            role.updateTempRole();
         }
      }
      
      public function addFashion(param1:Object) : void
      {
         var _loc2_:PropBody = null;
         var _loc4_:Prop = new Prop(param1.itemId);
         _loc4_.data = param1;
         var _loc3_:int = _loc4_.fashionVo.roleConditions;
         if(_loc3_ == Unify.getRoleFrame(role.userVo.charID))
         {
            if(_loc4_.fashionVo.part == "suit")
            {
               _loc2_ = propMessage.propBodys[1];
            }
            else if(_loc4_.fashionVo.part == "fashionWeapon")
            {
               _loc2_ = propMessage.propBodys[0];
            }
            _loc2_.icon.visible = false;
            _loc2_.addProp(_loc4_);
            tempEquip[_loc2_.data[heart]] = _loc4_.ID;
            role.updateTempRole();
         }
         else
         {
            CreateComponent.createAutoWarnBar("职业不符合");
         }
      }
      
      public function addWing(param1:Object) : void
      {
         var _loc8_:int = 0;
         var _loc7_:WingFacadeVo = null;
         if(!wingFacadeVos)
         {
            wingFacadeVos = ItemVoManager.getIns().wingFacadeVos;
         }
         var _loc3_:Number = 0;
         var _loc6_:int = int(wingFacadeVos.length);
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            _loc7_ = wingFacadeVos[_loc8_];
            if(_loc7_.consumeItemId == param1.itemId)
            {
               _loc3_ = _loc7_.id;
               break;
            }
            _loc8_++;
         }
         trace("wingFacadeId=" + _loc3_);
         var _loc2_:PropBody = propMessage.propBodys[0];
         var _loc4_:Prop = new Prop(param1.itemId);
         _loc4_.data = param1;
         _loc2_.icon.visible = false;
         _loc2_.addProp(_loc4_);
         var _loc5_:ItemVo = new ItemVo();
         _loc5_.id = _loc4_.ID;
         _loc4_.itemVo = _loc5_;
         tempEquip[_loc2_.data[heart]] = _loc3_;
         role.updateTempRole();
      }
      
      public function update() : void
      {
         createRole(0,0);
         if(propMessage)
         {
            propMessage.removePropAll();
         }
      }
      
      public function setType(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc3_:PropBody = null;
         type = param1;
         this.getMc("playBg").gotoAndStop(param1);
         var _loc4_:Array = ["幻兵","时装"];
         var _loc2_:Array = [["wardRobeWeapon","wardRobeWeaponTwo"],["wardRobeArmor","wardRobeArmorTwo"]];
         if(param1 == 1)
         {
            Unify.show(propMessage.array[1]);
            propMessage.x = 70;
         }
         else if(param1 == 2)
         {
            _loc4_ = ["翅膀"];
            _loc2_ = [["wardRobeWing","wardRobeWingTwo"]];
            Unify.hide(propMessage.array[1]);
            propMessage.x = 110;
         }
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            propMessage.propBodys[_loc5_].removeIcon();
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = propMessage.propBodys[_loc5_];
            _loc3_.addEquipName(_loc4_[_loc5_]);
            _loc3_.data[0] = _loc2_[_loc5_][0];
            _loc3_.data[1] = _loc2_[_loc5_][1];
            _loc5_++;
         }
         if(twoWeapon)
         {
            twoWeapon.tabbarIndex = 0;
            twoWeapon.visible = param1 == 2;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         pNum = playBtnTab.tabbarIndex + 1;
         update();
      }
      
      private function createRole(param1:int, param2:int) : void
      {
         if(role)
         {
            role.removeFromParent(true);
            role = null;
         }
         role = new ModuleRole(false);
         this.getMc("container").addChild(role);
         role.x = param1;
         role.y = param2;
         var _loc3_:UserVO = ClickRoleHead.playerInfo.p1;
         if(pNum == 2)
         {
            _loc3_ = ClickRoleHead.playerInfo.p2;
         }
         if(heart == 1)
         {
            _loc3_ = _loc3_.children;
         }
         this.role.updateRole2(_loc3_);
         tempEquip = role.tempEquip;
         oldEquip = tempEquip.cloneToObject();
      }
      
      public function get data() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         var _loc3_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < propMessage.propBodys.length)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            if(_loc1_.prop)
            {
               _loc3_.push({
                  "id":_loc1_.prop.data.mallId,
                  "count":1,
                  "price":_loc1_.prop.data.price,
                  "name":_loc1_.prop.Name
               });
            }
            _loc2_++;
         }
         return _loc3_;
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
         twoWeapon.setPosition(new Point(290,160),new Point(290,220));
      }
      
      private function onTwoWeapon(param1:MoonEvent) : void
      {
         heart = Number(param1.data);
         this.update();
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            propMessage.propBodys[_loc1_].removeEvent();
            propMessage.propBodys[_loc1_].newRemoveEventListener("event-click",onMouseHandler);
            _loc1_++;
         }
         propMessage.removeFromParent(true);
         propMessage = null;
         if(role)
         {
            role.removeFromParent(true);
            role = null;
         }
      }
   }
}

