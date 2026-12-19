package modules.sword.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SwordLevVo;
   import models.vo.module.SwordTrainVo;
   import models.vo.module.SwordVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.sword.model.SwordModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.propskill.PropBodySkill;
   import modules.utils.propskill.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   
   public class SwordItem extends BasicView
   {
      
      private var sword:MovieClip;
      
      private var activteProp:MovieClip;
      
      private var upgradeProp:MovieClip;
      
      private var fightIcon:MovieClip;
      
      private var progress:McProgressBar;
      
      private var mcBtn:McMoreButton;
      
      private var btnActivate:SimpleButton;
      
      private var btnUpgrade:SimpleButton;
      
      private var propMessage:PropMessage;
      
      private var propBody:PropBodySkill;
      
      private var swordLevVo:SwordLevVo;
      
      private var swordTrainVo:SwordTrainVo;
      
      private var swordVo:SwordVo;
      
      private var txtLev:TextField;
      
      private var txtAttr:TextField;
      
      private var txtExp:TextField;
      
      private var txtProp:TextField;
      
      private var txtProp2:TextField;
      
      private var txtTip:TextField;
      
      private var tipEvent:TipEvent;
      
      public function SwordItem(param1:MovieClip, param2:SwordLevVo)
      {
         this.mainPanel = param1;
         this.swordLevVo = param2;
         this.swordVo = ItemVoManager.getIns().getSwordVoById(this.swordLevVo.id);
         super();
      }
      
      override protected function initialization() : void
      {
         sword = mainPanel["sword"];
         sword.gotoAndStop("s_" + swordLevVo.id);
         mainPanel["title"].gotoAndStop(sword.currentFrame);
         activteProp = mainPanel["activteProp"];
         activteProp.gotoAndStop(sword.currentFrame);
         upgradeProp = mainPanel["upgradeProp"];
         fightIcon = mainPanel["fightIcon"];
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("activteProp",swordLevVo.activtePropTipId);
         tipEvent.addDisplayEvent("upgradeProp",163);
         tipEvent.addDisplayEvent("btn_sj",164);
         progress = this.getMcProgress(mainPanel["progress"]);
         progress.value = 0;
         mcBtn = this.createMcMoreButton("btn_cd");
         btnActivate = this.getBtn("btn_jh");
         btnUpgrade = this.getBtn("btn_sj");
         btnActivate.addEventListener("click",onClick);
         btnUpgrade.addEventListener("click",onClick);
         var _loc1_:int = swordLevVo.activateId == -1 ? 90 : 20;
         txtLev = this.createTextField(97,17,45,25,"left",18,16776960);
         txtExp = this.createTextField(64,294,35,20,"center",14,16777215);
         txtProp = this.createTextField(60,317,63,22,"center",16,0);
         txtProp2 = this.createTextField(60,342,63,22,"center",16,0);
         txtAttr = CreateComponent.createTextMultiline(12,264,135,_loc1_,"none",16,0,false);
         txtTip = CreateComponent.createTextMultiline(18,365,130,45,"none",16,16724736,false);
         mainPanel.addChild(txtLev);
         mainPanel.addChild(txtExp);
         mainPanel.addChild(txtProp);
         mainPanel.addChild(txtProp2);
         mainPanel.addChild(txtAttr);
         mainPanel.addChild(txtTip);
         txtAttr.name = "txtAttr";
         tipEvent.addDisplayEvent(txtAttr.name,0,"Lv1:");
         this.propMessage = this.createPropMessage(50,204,1);
         mainPanel.addChild(this.propMessage);
         propBody = propMessage.propBodys[0];
         this.addProp();
         this.update();
      }
      
      private function createPropMessage(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0) : PropMessage
      {
         var _loc7_:PropMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),param3,param4,param5,param6);
         this.addChild(_loc7_);
         _loc7_.x = param1;
         _loc7_.y = param2;
         return _loc7_;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(mcBtn.currentPage == 0)
         {
            this.newDispatchEvent("event-click",this.getParam("scene.swordHandler.select"));
         }
         else
         {
            this.newDispatchEvent("event-click",{
               "swordId":0,
               "type":"scene.swordHandler.select"
            });
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnActivate)
         {
            this.newDispatchEvent("event-click",this.getParam("scene.swordHandler.activate"));
         }
         else
         {
            this.newDispatchEvent("event-click",this.getParam("scene.swordHandler.upgrade"));
         }
      }
      
      private function getParam(param1:String) : Object
      {
         return {
            "swordId":swordLevVo.id,
            "type":param1
         };
      }
      
      public function update() : void
      {
         var _loc11_:int = 0;
         var _loc13_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:Array = null;
         var _loc4_:Array = null;
         var _loc6_:Boolean = false;
         var _loc16_:String = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:Object = SwordModelManager.getIns().curr;
         var _loc9_:Object = _loc8_[swordLevVo.id];
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         Unify.hide(btnActivate,mcBtn.buttonmc,btnUpgrade,fightIcon);
         txtProp2.visible = upgradeProp.visible = _loc9_ != null;
         if(_loc9_)
         {
            this.imageIsGray(sword,false);
            Unify.show(btnUpgrade,mcBtn.buttonmc);
            _loc5_ = swordLevVo.promoteId.split(";");
            _loc4_ = swordLevVo.promoteNum.split(";");
            _loc11_ = int(_loc5_[0]);
            _loc13_ = int(_loc4_[0]);
            if(_loc5_.length == 2)
            {
               _loc3_ = int(_loc5_[1]);
               _loc10_ = int(_loc4_[1]);
            }
            _loc14_ = int(_loc9_.level);
            _loc12_ = int(_loc9_.val);
            txtTip.text = "";
            propBody.removeLock();
            _loc6_ = Boolean(_loc9_["use"]);
            mcBtn.currentPage = _loc6_ ? 1 : 0;
            fightIcon.visible = _loc6_;
         }
         else
         {
            this.imageIsGray(sword,true);
            Unify.show(btnActivate);
            _loc11_ = swordLevVo.activateId;
            _loc13_ = swordLevVo.activateNum;
            if(_loc11_ == -1)
            {
               txtTip.text = "四把剑都激活后可开启四剑归一";
            }
         }
         if(_loc11_ == -1)
         {
            Unify.hide(btnActivate,btnUpgrade,progress.progressmc,txtExp,txtProp,upgradeProp);
            mcBtn.buttonmc.x = 45;
         }
         else
         {
            _loc1_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(_loc11_);
            if(_loc13_ > _loc1_)
            {
               _loc16_ = "#FF0000";
            }
            else
            {
               _loc16_ = "#FFFFFF";
            }
            txtProp.htmlText = TipsManager.setColor(_loc1_ + "/" + _loc13_,_loc16_);
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(_loc3_);
            if(_loc10_ > _loc2_)
            {
               _loc16_ = "#FF0000";
            }
            else
            {
               _loc16_ = "#FFFFFF";
            }
            txtProp2.htmlText = TipsManager.setColor(_loc2_ + "/" + _loc10_,_loc16_);
         }
         var _loc15_:String = this.getAttrByLev(_loc14_);
         txtAttr.htmlText = TipsManager.align(_loc15_);
         txtLev.text = "Lv." + _loc14_;
         var _loc7_:int = _loc14_ < swordLevVo.levelMax ? _loc14_ + 1 : _loc14_;
         tipEvent.updateTip(txtAttr.name,"Lv." + _loc7_ + "\n" + this.getAttrByLev(_loc7_));
         if(_loc11_ != -1)
         {
            if(_loc14_ == 0)
            {
               Unify.hide(txtExp,progress.progressmc);
            }
            else
            {
               Unify.show(txtExp,progress.progressmc);
               swordTrainVo = ItemVoManager.getIns().getSwordTrainVoById(_loc14_);
               if(_loc14_ < swordLevVo.levelMax)
               {
                  txtExp.text = _loc12_ + "/" + swordTrainVo.trainValue;
                  progress.value = _loc12_ / swordTrainVo.trainValue;
               }
               else
               {
                  txtExp.text = "已经满级";
                  progress.value = 1;
               }
            }
         }
         if(swordLevVo.isOpen == 0)
         {
            mcBtn.buttonIsEnabled(false);
         }
      }
      
      private function getAttrByLev(param1:int) : String
      {
         var _loc10_:int = 0;
         var _loc7_:String = null;
         var _loc6_:String = null;
         var _loc8_:Array = null;
         var _loc5_:Array = Unify.getItemIdByString(swordLevVo.attributeT);
         var _loc3_:Array = Unify.getItemIdByString(swordLevVo.attributV);
         var _loc4_:String = "";
         var _loc2_:String = "";
         var _loc9_:int = int(_loc5_.length);
         _loc10_ = 0;
         while(_loc10_ < _loc9_)
         {
            _loc7_ = _loc5_[_loc10_];
            _loc6_ = AttributeValue.attributeToName(_loc7_);
            if(_loc5_.length > 1)
            {
               _loc8_ = swordLevVo.attributV.split(";");
               _loc8_ = String(_loc8_[_loc10_]).split(",");
               _loc2_ = "" + Unify.getArrayValueByCount(_loc8_,param1);
            }
            else
            {
               _loc2_ = "" + Unify.getArrayValueByCount(_loc3_,param1);
            }
            _loc2_ = AttributeValue.attributeToPercent(_loc7_,Number(_loc2_));
            _loc4_ += _loc6_ + ":" + _loc2_ + "<br>";
            _loc10_++;
         }
         return _loc4_;
      }
      
      private function devLocal_addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1.propBodys.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1.propBodys[_loc3_].prop)
            {
               param1.propBodys[_loc3_].addEvent();
               param1.propBodys[_loc3_].newAddEventListener("click",onMousePropHandler);
               param1.propBodys[_loc3_].newAddEventListener("mouseOver",onMousePropHandler);
            }
            _loc3_++;
         }
      }
      
      private function devLocal_removePropBodyAll(param1:PropMessage) : void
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
         param1.removePropAll();
      }
      
      private function addProp() : void
      {
         var _loc1_:int = swordVo.effect1;
         devLocal_removePropBodyAll(propMessage);
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.id = _loc1_;
         _loc2_.count = 0;
         propBody.addPropByItemVo(_loc2_);
         propBody.addLock(MaterialManager.getIns().getBitmap("min_lock"));
         devLocal_addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PropBodySkill = param1.currentTarget as PropBodySkill;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            _loc3_ = TipsManager.setColor(swordVo.describe,"#FFFFFF");
            TipsManager.getIns().showSimple(_loc3_,_loc2_);
         }
      }
      
      public function get isActivite() : Boolean
      {
         return btnUpgrade.visible;
      }
      
      override public function dispose() : void
      {
         if(tipEvent)
         {
            tipEvent.dispose();
            tipEvent = null;
            devLocal_removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
         }
         super.dispose();
      }
   }
}

