package modules.wing
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingItemVo;
   import models.vo.wing.WingVo;
   import modules.ModuleBasic;
   import modules.basic.BasicHelp;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropColor;
   import modules.utils.prop.PropMessage;
   import modules.wing.model.WingModelManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McCheckBox;
   import org.moon.sun.McMoreButton;
   import viewers.entitys.man.RoleDisplay;
   
   public class WingModule extends ModuleBasic
   {
      
      public var mcMoreBtn:McMoreButton;
      
      private var roleDisplay:RoleDisplay;
      
      private var playVo:PlayerInfoVO;
      
      private var userVo:UserVO;
      
      private var nameTxt:TextField;
      
      private var describeTxt:TextField;
      
      private var values:Vector.<TextField> = new Vector.<TextField>();
      
      private var _wingVo:WingVo;
      
      private var _wingItemVo:WingItemVo;
      
      private var isActivate:Boolean;
      
      private var propMessage:PropMessage;
      
      private var washItemNumTxt:TextField;
      
      private var propBody:PropBody;
      
      protected var checkboxSz:McCheckBox;
      
      protected var arrows:Array = [];
      
      public function WingModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "wing";
         mainContent = getMovieClip("main_panel");
         mainContent["btn_yjcj"].y += 13;
         this.addChild(mainContent);
         nameTxt = CreateComponent.createTextField(253,298,315,28,"center",20,16763904);
         mainContent.addChild(nameTxt);
         nameTxt.text = "羽毛名称";
         describeTxt = CreateComponent.createTextField(253,328,315,25,"center",16,16737792,false);
         mainContent.addChild(describeTxt);
         describeTxt.text = "隐藏属性";
         initPlayerHead(false,new Point(13,162),new Point(13,291));
         mcMoreBtn = new McMoreButton();
         mcMoreBtn.buttonmc = mainContent["btn_more"];
         mcMoreBtn.addEvent();
         mcMoreBtn.isButtonModel = true;
         playVo = UserModelManager.getIns().getCurretPlayerInfo();
         createPropMessage();
         washItemNumTxt = CreateComponent.createTextField(692,110,50,22,"left",16);
         mainContent.addChild(washItemNumTxt);
         updateWashItemNum();
         checkboxSz = new McCheckBox();
         checkboxSz.buttonmc = mainContent["checkbox_wing"];
         checkboxSz.isButtonModel = true;
         checkboxSz.addEvent();
         checkboxSz.newAddEventListener("event-up",onShowWing);
         checkboxSz.index = RecordNewManager.getIns().showWing - 1;
         help = new BasicHelp(mainContent);
         help.setHelpTipId(395);
      }
      
      protected function onShowWing(param1:MoonEvent) : void
      {
         var _loc3_:int = checkboxSz.index + 1;
         RecordNewManager.getIns().showWing = _loc3_;
         roleDisplay.reWing();
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.sendMessage("scene.playerHandler.setShowWing",null,{"show":_loc3_});
         Unify.sendNotification("nfPlayerChangeFashion",1);
         if(UserModelManager.getIns().playerUserVo2)
         {
            Unify.sendNotification("nfPlayerChangeFashion",2);
         }
      }
      
      public function setData(param1:WingVo) : void
      {
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:String = null;
         var _loc2_:Number = NaN;
         var _loc5_:Object = null;
         removePropBody();
         updateRoleDisplay();
         _wingVo = param1;
         _wingItemVo = UserModelManager.getIns().getCurretPlayerInfo().wingListVo.getWingItemVoById(param1.id);
         if(_wingItemVo)
         {
            nameTxt.text = ItemVoManager.getIns().getWingFacadeVoById(_wingItemVo.face).name;
            nameTxt.textColor = PropColor.getColorType(param1.quality).color;
         }
         else
         {
            nameTxt.text = _wingVo.name;
         }
         mainContent.btn_ghwg.visible = true;
         mainContent.btn_xl.visible = true;
         mainContent.btn_more.x = 264;
         removeValues();
         _loc6_ = 0;
         while(_loc6_ < 6)
         {
            _loc3_ = mainContent["icon" + (int(_loc6_ + 1))];
            if(_loc6_ < _wingVo.featherNum)
            {
               _loc3_.gotoAndStop(1);
            }
            else
            {
               _loc3_.gotoAndStop(2);
            }
            _loc6_++;
         }
         if(_wingItemVo)
         {
            describeTxt.text = "隐藏属性";
            if(_wingItemVo.status > 0)
            {
               isUpWing = true;
            }
            else
            {
               isUpWing = false;
            }
            updateValues();
            updateFeather();
         }
         else
         {
            _loc4_ = ItemVoManager.getIns().getPropName(_wingVo.consumeItemId);
            describeTxt.text = "消耗道具" + _loc4_ + "x" + _wingVo.num + "可激活";
            mcMoreBtn.currentPage = 0;
            mainContent.btn_ghwg.visible = false;
            mainContent.btn_xl.visible = false;
            mainContent.btn_more.x = 367;
            mainContent.zdcImage.visible = false;
            _loc2_ = _wingVo.consumeItemId;
            this.addChild(propBody);
            propBody.x = 380;
            propBody.y = 400;
            propBody.addProp(new Prop(_loc2_));
            _loc5_ = Unify.getShowFmFz(_loc2_,_wingVo.num);
            propBody.addFenShu(_loc5_.numFormat,_loc5_.color);
            nameTxt.textColor = PropColor.getColorType(propBody.prop.propVo.quality).color;
         }
         getBtn("btn_jh").visible = false;
         if(param1.taskId != -1 && _wingItemVo)
         {
            getBtn("btn_jh").visible = true;
         }
         updateWing();
      }
      
      private function removeValues() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TextField = null;
         _loc2_ = 0;
         while(_loc2_ < values.length)
         {
            _loc1_ = values[_loc2_];
            mainContent.removeChild(_loc1_);
            _loc2_++;
         }
         values.length = 0;
      }
      
      private function updateValues() : void
      {
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc1_:String = null;
         var _loc4_:String = null;
         var _loc2_:String = null;
         var _loc3_:uint = 0;
         var _loc6_:TextField = null;
         removeValues();
         _loc7_ = 0;
         while(_loc7_ < _wingVo.openTs.length)
         {
            _loc5_ = AttributeValue.attributeToName(_wingVo.openTs[_loc7_]);
            _loc1_ = AttributeValue.attributeToPercent(_wingVo.openTs[_loc7_],_wingVo.attributVs[_loc7_]);
            _loc4_ = AttributeValue.attributeToPercent(_wingVo.openTs[_loc7_],_wingVo.openVs[_loc7_]);
            if(_loc5_ != "")
            {
               describeTxt.text = "隐藏属性";
               _loc2_ = _loc5_ + "+" + _loc1_ + "(羽毛总" + _loc5_ + "达到" + _loc4_ + ")";
               trace(_loc5_,_wingVo.openTs[_loc7_],wingItemVo[_wingVo.openTs[_loc7_]]);
               _loc3_ = uint(Number(wingItemVo[_wingVo.openTs[_loc7_]]) > 0 ? 16776960 : 10066329);
               _loc6_ = CreateComponent.createTextField(253,350 + _loc7_ * 20,315,25,"center",16,_loc3_);
               _loc6_.text = _loc2_;
               mainContent.addChild(_loc6_);
               values.push(_loc6_);
            }
            else
            {
               describeTxt.text = "";
            }
            _loc7_++;
         }
      }
      
      private function updateWing() : void
      {
         var _loc1_:ItemVo = new ItemVo();
         if(_wingItemVo)
         {
            _loc1_.id = _wingItemVo.id;
            _loc1_.face = _wingItemVo.face;
         }
         else
         {
            _loc1_.id = _wingVo.id;
            _loc1_.face = _wingVo.wingFacade;
         }
         userVo.equipments.addItem(_loc1_);
         roleDisplay.reWing();
      }
      
      override protected function updateData() : void
      {
         super.updateData();
         setData(_wingVo);
      }
      
      public function updateRoleDisplay() : void
      {
         if(roleDisplay)
         {
            mainContent.removeChild(roleDisplay.display);
            roleDisplay.destory();
            roleDisplay = null;
         }
         userVo = new UserVO();
         userVo.buildFromObject(playVo.currentUserVo.currentUserVo.cloneToObject());
         userVo.showFashion = playVo.currentUserVo.currentUserVo.showFashion;
         createRoleDisplay(userVo,404,280);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function set isUpWing(param1:Boolean) : void
      {
         var boo:Boolean = param1;
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               if(boo)
               {
                  mcMoreBtn.currentPage = 2;
                  mainContent.zdcImage.visible = true;
               }
               else
               {
                  mcMoreBtn.currentPage = 1;
                  mainContent.zdcImage.visible = false;
               }
            };
         })(),60);
      }
      
      private function createRoleDisplay(param1:UserVO, param2:int, param3:int) : void
      {
         roleDisplay = new RoleDisplay();
         roleDisplay.showRoleId(param1.charID,param1);
         roleDisplay.display.x = param2;
         roleDisplay.display.y = param3;
         mainContent.addChildAt(roleDisplay.display,1);
      }
      
      private function createPropMessage() : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc4_:SimpleButton = null;
         propBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
         propBody.addEvent();
         propBody.newAddEventListener("mouseOver",onMouseHandler);
         var _loc2_:int = 6;
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),_loc2_,2,10,10);
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc3_ = _loc5_ + 1;
            mainContent["icon" + _loc3_].gotoAndStop(1);
            _loc1_ = propMessage.propBodys[_loc5_];
            _loc1_.x = mainContent["propBg" + _loc3_].x;
            _loc1_.y = mainContent["propBg" + _loc3_].y;
            _loc1_.name = "" + _loc3_;
            _loc1_.visible = false;
            _loc1_.addEvent();
            _loc1_.newAddEventListener("click",onMouseHandler);
            _loc1_.newAddEventListener("mouseOver",onMouseHandler);
            _loc4_ = this.getBtn("btnArrow" + _loc3_);
            if(_loc4_)
            {
               propMessage.addChild(_loc4_);
               _loc4_.x = _loc1_.x + 38;
               _loc4_.y = _loc1_.y + 34;
               _loc4_.addEventListener("click",onClick);
               _loc4_.addEventListener("mouseOver",onClick);
               arrows.push(_loc4_);
            }
            _loc5_++;
         }
         mainContent.addChild(propMessage);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
         TipsManager.getIns().removeTips();
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().showSimple(TipsManager.white("点击可进阶羽毛"),_loc3_);
            return;
         }
         var _loc4_:int = Number(_loc3_.name.split("Arrow")[1]) - 1;
         var _loc2_:PropBody = propMessage.propBodys[_loc4_];
         if(_loc2_.prop)
         {
            Unify.sendNotification("OPEN_FEATHER_QUALITY",{
               "itemVo":_loc2_.prop.itemVo,
               "wingItemVo":wingItemVo
            });
         }
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            this.backFunction({
               "type":"UNINLAY_FEATHER",
               "pos":int(_loc2_.name)
            });
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      private function removePropBody() : void
      {
         var _loc2_:int = 0;
         propBody.removeFromParent();
         var _loc1_:int = 6;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            propMessage.propBodys[_loc2_].visible = false;
            propMessage.propBodys[_loc2_].removeProp();
            if(_loc2_ < arrows.length)
            {
               arrows[_loc2_].visible = false;
            }
            _loc2_++;
         }
      }
      
      public function updateFeather() : void
      {
         var _loc4_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         removePropBody();
         _loc4_ = 0;
         while(_loc4_ < _wingItemVo.featherInfo.length)
         {
            _loc2_ = new ItemVo();
            _loc2_.buildFromObject(_wingItemVo.featherInfo[_loc4_]);
            _loc3_ = _loc2_.pos - 1;
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.visible = true;
            _loc1_.addPropByItemVo(_loc2_);
            if(_loc3_ < arrows.length)
            {
               if(_loc1_.prop.featherVo.advanced)
               {
                  arrows[_loc3_].visible = true;
               }
            }
            _loc4_++;
         }
         updateValues();
      }
      
      public function updateWashItemNum() : void
      {
         washItemNumTxt.text = "" + WingModelManager.getIns().washItemNum;
      }
      
      public function get wingVo() : WingVo
      {
         return _wingVo;
      }
      
      public function get wingItemVo() : ItemVo
      {
         return _wingItemVo;
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:SimpleButton = null;
         if(propBody)
         {
            propBody.newRemoveEventListener("mouseOver",onMouseHandler);
            propBody.removeEvent();
            propBody.removeFromParent(true);
            propBody = null;
         }
         if(propMessage)
         {
            _loc1_ = 6;
            _loc3_ = 0;
            while(_loc3_ < _loc1_)
            {
               propMessage.propBodys[_loc3_].removeEvent();
               propMessage.propBodys[_loc3_].newRemoveEventListener("click",onMouseHandler);
               propMessage.propBodys[_loc3_].newRemoveEventListener("mouseOver",onMouseHandler);
               _loc3_++;
            }
            propMessage.dispose();
         }
         if(roleDisplay)
         {
            mainContent.removeChild(roleDisplay.display);
            roleDisplay.destory();
            roleDisplay = null;
         }
         if(arrows)
         {
            _loc3_ = 0;
            while(_loc3_ < arrows.length)
            {
               _loc2_ = arrows[_loc3_];
               _loc2_.removeEventListener("click",onClick);
               _loc2_.removeEventListener("mouseOver",onClick);
               _loc3_++;
            }
            arrows.length = 0;
            arrows = null;
         }
         playVo = null;
         userVo = null;
         nameTxt = null;
         describeTxt = null;
         values = null;
         _wingVo = null;
         _wingItemVo = null;
         super.destroy();
      }
   }
}

