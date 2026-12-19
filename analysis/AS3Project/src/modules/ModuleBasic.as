package modules
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.managers.ClickRoleHead;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicHelp;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.NumPageBar;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.basic.BasicButton;
   import org.moon.basic.BasicContent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   import viewers.component.ViewerBasic;
   
   public class ModuleBasic extends ViewerBasic
   {
      
      public var backFunction:Function;
      
      public var backRoleChangeFun:Function;
      
      protected var moduleName:String;
      
      protected var _p1mc:McButton;
      
      protected var _p2mc:McButton;
      
      protected var mainContent:MovieClip;
      
      protected var background:Sprite;
      
      protected var cover:Sprite;
      
      protected var removeCoverTime:int;
      
      private var _pNum:int = 1;
      
      private var basicEvent:BasicContent;
      
      protected var help:BasicHelp;
      
      public function ModuleBasic(param1:Boolean = true)
      {
         if(param1)
         {
            background = new Sprite();
            background.graphics.beginFill(0,0.3);
            background.graphics.drawRect(0,0,940,590);
            this.addChild(background);
            trace("这里有加一个黑色背景块");
         }
         basicEvent = new BasicContent();
         super();
      }
      
      public function initPlayerHead(param1:Boolean = false, param2:Point = null, param3:Point = null) : void
      {
         _p1mc = new McButton();
         _p1mc.buttonmc = MaterialManager.getIns().getMovieClip("role_head_panel");
         _p1mc.buttonmc.txt_dj.text = UserModelManager.getIns().playerUserVo1.level + "";
         _p1mc.buttonmc.pMc.stop();
         addHead(_p1mc.buttonmc.roleMc,UserModelManager.getIns().playerUserVo1.charID);
         _p1mc.buttonmc.x = param2.x;
         _p1mc.buttonmc.y = param2.y;
         this.addChild(_p1mc.buttonmc);
         if(UserModelManager.getIns().playerUserVo2)
         {
            _p1mc.isButtonModel = true;
            _p1mc.addEvent();
            _p1mc.newAddEventListener("event-up",onRoleClick);
            _p2mc = new McButton();
            _p2mc.buttonmc = MaterialManager.getIns().getMovieClip("role_head_panel");
            _p2mc.addEvent();
            _p2mc.isButtonModel = true;
            _p2mc.buttonmc.txt_dj.text = UserModelManager.getIns().playerUserVo2.level + "";
            _p2mc.buttonmc.pMc.gotoAndStop(2);
            addHead(_p2mc.buttonmc.roleMc,UserModelManager.getIns().playerUserVo2.charID);
            _p2mc.newAddEventListener("event-up",onRoleClick);
            _p2mc.buttonmc.x = param3.x;
            _p2mc.buttonmc.y = param3.y;
            this.addChild(_p2mc.buttonmc);
            _p1mc.buttonmc.visible = true;
            _p2mc.buttonmc.visible = true;
            updateRoleTabbar();
         }
         else
         {
            _p1mc.buttonmc.visible = false;
            if(_p2mc)
            {
               _p2mc.buttonmc.visible = false;
            }
         }
         if(param1)
         {
            _p1mc.buttonmc.visible = true;
         }
      }
      
      private function addHead(param1:MovieClip, param2:int) : void
      {
         var _loc3_:MovieClip = MaterialManager.getIns().getMovieClip("role_circle_head");
         _loc3_.gotoAndStop(Unify.getRoleType(param2));
         param1.addChild(_loc3_);
      }
      
      public function updateHead() : void
      {
         _p1mc.buttonmc.txt_dj.text = UserModelManager.getIns().playerUserVo1.level + "";
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            _p2mc.buttonmc.txt_dj.text = UserModelManager.getIns().playerUserVo2.level + "";
         }
      }
      
      private function updateRoleTabbar() : void
      {
         _p1mc.removeEvent();
         _p1mc.currentStatc = "button-up";
         _p1mc.isButtonModel = false;
         _p2mc.removeEvent();
         _p2mc.currentStatc = "button-up";
         _p2mc.isButtonModel = false;
         if(UserModelManager.getIns().getCurretPlayerInfo().pNum == 1)
         {
            _p1mc.currentStatc = "button-down";
            _p2mc.addEvent();
            _p2mc.currentStatc = "button-up";
            _p2mc.isButtonModel = true;
         }
         else
         {
            _p2mc.currentStatc = "button-down";
            _p1mc.addEvent();
            _p1mc.currentStatc = "button-up";
            _p1mc.isButtonModel = true;
         }
      }
      
      private function onRoleClick(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(_loc2_ == _p1mc)
         {
            UserModelManager.getIns().getCurretPlayerInfo().pNum = 1;
         }
         else
         {
            UserModelManager.getIns().getCurretPlayerInfo().pNum = 2;
         }
         _pNum = UserModelManager.getIns().getCurretPlayerInfo().pNum;
         var _loc3_:UserVO = pNum == 1 ? UserModelManager.getIns().getCurretPlayerInfo().p1 : UserModelManager.getIns().getCurretPlayerInfo().p2;
         ClickRoleHead.setUserVo(_loc3_);
         updateRoleTabbar();
         updateData();
      }
      
      protected function updateData() : void
      {
         if(backRoleChangeFun != null)
         {
            backRoleChangeFun(UserModelManager.getIns().getCurretPlayerInfo().pNum);
         }
      }
      
      protected function removeRoleHead() : void
      {
         if(_p1mc)
         {
            _p1mc.removeEvent();
            _p1mc.newRemoveEventListener("event-up",onRoleClick);
            _p1mc.dispose();
         }
         if(_p2mc)
         {
            _p2mc.removeEvent();
            _p2mc.newRemoveEventListener("event-up",onRoleClick);
            _p1mc.dispose();
         }
      }
      
      public function getClass(param1:String) : Class
      {
         return _ass.getClass(moduleName,param1);
      }
      
      public function getObject(param1:String) : Object
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function getMovieClip(param1:String) : MovieClip
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function getBitmap(param1:String) : Bitmap
      {
         var _loc3_:Class = getClass(param1);
         var _loc2_:BitmapData = new _loc3_();
         return new Bitmap(_loc2_);
      }
      
      public function getMcTabBar(param1:Array, param2:MovieClip, param3:Boolean = true) : McTabBar
      {
         var _loc7_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc4_:McButton = null;
         var _loc6_:McTabBar = new McTabBar();
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc5_ = param2[param1[_loc7_]];
            if(_loc5_)
            {
               _loc4_ = new McButton();
               _loc4_.buttonmc = _loc5_;
               _loc6_.addMcItem(_loc4_);
            }
            else
            {
               trace("getMcTabBar方法中找不" + param1[_loc7_] + "mc");
            }
            _loc7_++;
         }
         _loc6_.newAddEventListener("change",onTabbarChange);
         if(param3)
         {
            _loc6_.tabbarIndex = 0;
         }
         return _loc6_;
      }
      
      protected function onTabbarChange(param1:MoonEvent) : void
      {
      }
      
      public function getNumMcTabBar(param1:int, param2:int, param3:int = 1) : McTabBar
      {
         var _loc4_:McTabBar = new McTabBar();
         _loc4_.addClassItem(MaterialManager.getIns().getClass("button_num_bg"),MaterialManager.getIns().getClass("button_num_icon"),param3);
         this.addChild(_loc4_);
         _loc4_.setCenterMove(param1,param2);
         _loc4_.newAddEventListener("change",onNumTabBarHandler);
         return _loc4_;
      }
      
      protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
      }
      
      public function getMcProgress(param1:MovieClip) : McProgressBar
      {
         var _loc2_:McProgressBar = new McProgressBar();
         _loc2_.progressmc = param1;
         _loc2_.value = 0.5;
         return _loc2_;
      }
      
      public function getNumPageBar(param1:int, param2:int) : NumPageBar
      {
         var _loc3_:Class = null;
         var _loc4_:MovieClip = null;
         var _loc5_:BasicButton = null;
         var _loc8_:int = 0;
         var _loc7_:NumPageBar = new NumPageBar();
         var _loc6_:Array = new Array("page_button_up","page_button_down");
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc3_ = _ass.getClass("material",_loc6_[_loc8_]);
            _loc4_ = new _loc3_();
            _loc5_ = new BasicButton();
            _loc5_.setSkin("button-movieclip",_loc4_);
            _loc7_.addItem(_loc5_,_loc8_ + 1);
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < param1)
         {
            _loc3_ = _ass.getClass("material","page_button_num");
            _loc4_ = new _loc3_();
            _loc5_ = new BasicButton();
            _loc5_.setSkin("button-movieclip",_loc4_);
            _loc7_.addItem(_loc5_,3);
            _loc8_++;
         }
         this.addChild(_loc5_);
         _loc7_.addToContainer(param1,param2);
         return _loc7_;
      }
      
      protected function createMcButton(param1:String, param2:MovieClip = null, param3:String = null) : McButton
      {
         var _loc5_:MovieClip = null;
         if(param1 != null)
         {
            if(param2)
            {
               _loc5_ = param2[param1];
            }
         }
         else
         {
            _loc5_ = getMovieClip(param3);
         }
         var _loc4_:McButton = new McButton();
         _loc4_.buttonmc = _loc5_;
         _loc4_.addEvent();
         _loc4_.isButtonModel = true;
         _loc4_.newAddEventListener("event-down",onMoonHandler);
         return _loc4_;
      }
      
      protected function createTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "center", param6:int = 14, param7:uint = 16777215, param8:Boolean = true, param9:uint = 0, param10:String = "") : TextField
      {
         var _loc11_:TextField = CreateComponent.createTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         _loc11_.text = param10;
         this.addChild(_loc11_);
         return _loc11_;
      }
      
      protected function createMcMoreButton(param1:String, param2:MovieClip = null, param3:String = null) : McMoreButton
      {
         var _loc5_:MovieClip = null;
         if(param1 != null)
         {
            if(param2)
            {
               _loc5_ = param2[param1];
            }
         }
         else
         {
            _loc5_ = getMovieClip(param3);
         }
         var _loc4_:McMoreButton = new McMoreButton();
         _loc4_.buttonmc = _loc5_;
         _loc4_.addEvent();
         _loc4_.isButtonModel = true;
         _loc4_.newAddEventListener("event-down",onMoonHandler);
         return _loc4_;
      }
      
      protected function createPropBodyMessage(param1:int, param2:int, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0) : PropMessage
      {
         var _loc7_:PropMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),param3,param4,param5,param6);
         this.addChild(_loc7_);
         _loc7_.x = param1;
         _loc7_.y = param2;
         return _loc7_;
      }
      
      protected function addPropBodyEvent(param1:PropMessage) : void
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
      
      protected function removePropBodyAll(param1:PropMessage) : void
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
      
      protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
         }
      }
      
      protected function onMoonHandler(param1:MoonEvent) : void
      {
      }
      
      public function imageIsGray(param1:DisplayObject, param2:Boolean) : void
      {
         var _loc3_:Array = null;
         var _loc4_:ColorMatrixFilter = null;
         if(param2 == false)
         {
            param1.filters.length = 0;
            param1.filters = null;
         }
         else
         {
            _loc3_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
            _loc4_ = new ColorMatrixFilter(_loc3_);
            param1.filters = [_loc4_];
         }
      }
      
      public function addCover(param1:Number = -1) : void
      {
         removeCover();
         if(this.parent)
         {
            cover = new Sprite();
            cover.graphics.beginFill(0,0);
            cover.graphics.drawRect(0,0,this.stage.stageWidth,this.stage.stageHeight);
            this.addChild(cover);
            if(param1 > 0)
            {
               removeCoverTime = setTimeout(removeCover,param1 * 1000);
            }
         }
      }
      
      public function removeCover() : void
      {
         if(cover && cover.parent)
         {
            cover.parent.removeChild(cover);
            clearTimeout(removeCoverTime);
            cover = null;
         }
      }
      
      public function get simpleteButtons() : Vector.<SimpleButton>
      {
         var _loc3_:int = 0;
         var _loc2_:DisplayObject = null;
         var _loc1_:Vector.<SimpleButton> = new Vector.<SimpleButton>();
         if(mainContent)
         {
            _loc3_ = 0;
            while(_loc3_ < mainContent.numChildren)
            {
               _loc2_ = mainContent.getChildAt(_loc3_);
               if(_loc2_ is SimpleButton)
               {
                  _loc1_.push(_loc2_);
               }
               _loc3_++;
            }
         }
         return _loc1_;
      }
      
      public function getMc(param1:String) : MovieClip
      {
         var _loc2_:MovieClip = this.mainContent[param1];
         if(_loc2_)
         {
            _loc2_.gotoAndStop(1);
         }
         return _loc2_;
      }
      
      public function getDisplay(param1:String) : DisplayObject
      {
         return this.mainContent[param1];
      }
      
      public function newDispatchEvent(param1:String, param2:Object = null, param3:Object = null) : void
      {
         basicEvent.newDispatchEvent(param1,param2,param3);
      }
      
      public function newAddEventListener(param1:String, param2:Function) : void
      {
         basicEvent.newAddEventListener(param1,param2);
      }
      
      public function newRemoveEventListener(param1:String, param2:Function) : void
      {
         basicEvent.newRemoveEventListener(param1,param2);
      }
      
      protected function createTitleText(param1:Number, param2:Number, param3:int, param4:String, param5:int = 0, param6:String = "center", param7:int = 18, param8:uint = 6233605, param9:Boolean = false, param10:uint = 0) : TextField
      {
         if(param5 > 0)
         {
            param4 = ItemVoManager.getIns().getTipsContentById(param5);
         }
         var _loc11_:TextField = this.createTextField(param1,param2,param3,0,param6,param7,param8,param9,param10);
         _loc11_.htmlText = param4;
         this.addChild(_loc11_);
         return _loc11_;
      }
      
      protected function createEndTimeText(param1:Number, param2:Number, param3:int, param4:int, param5:uint = 16777215, param6:int = 18) : void
      {
         this.createTitleText(param1,param2,param3,Unify.getEndTimeById(param4),0,"center",param6,param5,true);
      }
      
      protected function createtTitleTextMultiline(param1:int, param2:int, param3:int, param4:int, param5:String, param6:int = 0, param7:int = 14, param8:uint = 6233605, param9:Boolean = false, param10:uint = 0, param11:int = 4) : TextField
      {
         if(param6 > 0)
         {
            param5 = ItemVoManager.getIns().getTipsContentById(param6);
         }
         var _loc12_:TextField = TextManager.createTextMultiline(param1,param2,param3,param4,param7,param8,param9,param10,param11);
         _loc12_.htmlText = param5;
         this.addChild(_loc12_);
         return _loc12_;
      }
      
      public function get pNum() : int
      {
         return _pNum;
      }
      
      public function setInitData(param1:Object) : void
      {
      }
      
      override public function destroy() : void
      {
         if(background && this.contains(background))
         {
            this.removeChild(background);
            background = null;
         }
         if(help)
         {
            help.dispose();
            help = null;
         }
         removeRoleHead();
         moduleName = null;
         super.destroy();
      }
   }
}

