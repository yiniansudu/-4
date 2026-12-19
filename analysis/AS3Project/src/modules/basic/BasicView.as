package modules.basic
{
   import com.game.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.NumPageBar;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   
   public class BasicView extends BasicSprite
   {
      
      protected var mainPanel:MovieClip;
      
      protected var moduleName:String;
      
      protected var cover:Sprite;
      
      protected var removeCoverTime:int;
      
      protected var _ass:AssetManager = AssetManager.getIns();
      
      protected var tipType:String = "backpack";
      
      protected var simpleBtns:Vector.<SimpleButton>;
      
      public var renderComplete:Function;
      
      protected var basHelp:BasicHelp;
      
      protected var pMessage:PropMessage;
      
      public function BasicView()
      {
         super();
      }
      
      override protected function render() : void
      {
         if(Boolean(renderComplete))
         {
            this.renderComplete();
         }
         super.render();
      }
      
      public function setModuleName(param1:String) : void
      {
         this.moduleName = param1;
         this.setModuleNameComplete();
      }
      
      protected function setModuleNameComplete() : void
      {
      }
      
      public function get simpleteButtons() : Vector.<SimpleButton>
      {
         var _loc2_:int = 0;
         var _loc1_:DisplayObject = null;
         if(simpleBtns == null && mainPanel != null)
         {
            simpleBtns = new Vector.<SimpleButton>();
            _loc2_ = 0;
            while(_loc2_ < mainPanel.numChildren)
            {
               _loc1_ = mainPanel.getChildAt(_loc2_);
               if(_loc1_ is SimpleButton)
               {
                  simpleBtns.push(_loc1_);
               }
               _loc2_++;
            }
         }
         return simpleBtns;
      }
      
      protected function createMcButton(param1:String, param2:MovieClip = null, param3:String = null) : McButton
      {
         var _loc5_:MovieClip = null;
         if(param1 != null)
         {
            if(param2)
            {
               _loc5_ = param2.getChildByName(param1) as MovieClip;
            }
            else
            {
               _loc5_ = mainPanel[param1];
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
      
      protected function createMcMoreButton(param1:String, param2:MovieClip = null, param3:String = null) : McMoreButton
      {
         var _loc5_:MovieClip = null;
         if(param1 != null)
         {
            if(param2)
            {
               _loc5_ = param2[param1];
            }
            else
            {
               _loc5_ = mainPanel[param1];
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
      
      protected function hasObjByName(param1:String) : Boolean
      {
         return mainPanel[param1];
      }
      
      protected function getMc(param1:String) : MovieClip
      {
         var _loc2_:MovieClip = mainPanel[param1];
         if(_loc2_)
         {
            _loc2_.gotoAndStop(1);
         }
         return _loc2_;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainPanel[param1] as SimpleButton;
      }
      
      public function getMainPanel() : MovieClip
      {
         return mainPanel;
      }
      
      protected function onMoonHandler(param1:MoonEvent) : void
      {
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
      
      public function getMcTabBar(param1:Array, param2:MovieClip) : McTabBar
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         var _loc5_:McTabBar = new McTabBar();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param2[param1[_loc6_]];
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc4_;
            _loc5_.addMcItem(_loc3_);
            _loc6_++;
         }
         _loc5_.newAddEventListener("change",onTabbarChange);
         return _loc5_;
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
      
      public function addCover(param1:Number = -1) : void
      {
         removeCover();
         if(this.parent)
         {
            cover = new Sprite();
            cover.graphics.beginFill(0,0);
            cover.graphics.drawRect(0,0,GameData.STAGE_WIDTH,GameData.STAGE_HEIGHT);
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
            clearTimeout(removeCoverTime);
            cover.parent.removeChild(cover);
            cover = null;
         }
      }
      
      protected function createTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "center", param6:int = 14, param7:uint = 16777215, param8:Boolean = true, param9:uint = 0, param10:String = "") : TextField
      {
         var _loc11_:TextField = TextManager.createTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         _loc11_.text = param10;
         this.addChild(_loc11_);
         return _loc11_;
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
      
      protected function createPropBodyMessage(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0) : PropMessage
      {
         var _loc7_:PropMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),param3,param4,param5,param6);
         this.addChild(_loc7_);
         _loc7_.x = param1;
         _loc7_.y = param2;
         return _loc7_;
      }
      
      protected function hidePropBody(param1:*) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1.propBodys.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            param1.propBodys[_loc3_].visible = false;
            _loc3_++;
         }
      }
      
      protected function addPropEvent(param1:PropBody) : void
      {
         removePropEvent(param1);
         param1.addEvent();
         param1.newAddEventListener("click",onMousePropHandler);
         param1.newAddEventListener("mouseOver",onMousePropHandler);
      }
      
      protected function removePropEvent(param1:PropBody) : void
      {
         param1.removeEvent();
         param1.newRemoveEventListener("click",onMousePropHandler);
         param1.newRemoveEventListener("mouseOver",onMousePropHandler);
      }
      
      protected function addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            if(_loc2_.prop)
            {
               addPropEvent(_loc2_);
            }
            _loc4_++;
         }
      }
      
      protected function removePropBodyAll(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            removePropEvent(_loc2_);
            _loc4_++;
         }
         param1.removePropAll();
      }
      
      protected function addPropOnlyOne(param1:PropMessage, param2:int, param3:int = 0) : void
      {
         this.removePropBodyAll(param1);
         var _loc4_:PropBody = param1.propBodys[0];
         _loc4_.addPropByItemVo(new ItemVo(param2,param3));
         this.addPropBodyEvent(param1);
      }
      
      protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
         }
      }
      
      public function btnIsMouseEnabled(param1:SimpleButton, param2:Boolean) : void
      {
         if(param1.mouseEnabled != param2)
         {
            imageIsGray(param1,!param2);
            param1.mouseEnabled = param2;
         }
      }
      
      protected function removeMcBtnEvent(param1:McButton) : void
      {
         param1.removeEvent();
         param1.isButtonModel = false;
         param1.newRemoveEventListener("event-up",onMoonHandler);
         param1.newRemoveEventListener("event-down",onMoonHandler);
      }
      
      protected function addMcBtnEvent(param1:McButton) : void
      {
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-down",onMoonHandler);
      }
      
      protected function addMcBtnEventMouseUp(param1:McButton) : void
      {
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-up",onMoonHandler);
      }
      
      public function addMovieClipAt(param1:String, param2:int = 0) : MovieClip
      {
         var _loc3_:MovieClip = addMovieClip(param1);
         this.addChildAt(_loc3_,param2);
         return _loc3_;
      }
      
      public function addMovieClip(param1:String, param2:Number = 0, param3:Number = 0, param4:Sprite = null) : MovieClip
      {
         var _loc5_:MovieClip = getMovieClip(param1);
         _loc5_.x = param2;
         _loc5_.y = param3;
         if(param4)
         {
            param4.addChild(_loc5_);
         }
         else
         {
            this.addChild(_loc5_);
         }
         return _loc5_;
      }
      
      public function addItem(param1:DisplayObject) : void
      {
         mainPanel.addChild(param1);
      }
      
      public function getSimpleButton(param1:String) : SimpleButton
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function createTitleText(param1:Number, param2:Number, param3:int, param4:String, param5:int = 0, param6:String = "center", param7:int = 18, param8:uint = 6233605, param9:Boolean = false, param10:uint = 0) : TextField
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
      
      public function alert(param1:int = 0, param2:String = "") : void
      {
         var _loc3_:String = null;
         if(param1 > 0)
         {
            _loc3_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc3_ = param2;
         }
         CreateComponent.createAutoWarnBar(_loc3_);
      }
      
      public function againSure(param1:int = 0, param2:String = "", param3:Boolean = false) : WarnBar
      {
         var _loc4_:String = null;
         if(param1 > 0)
         {
            _loc4_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc4_ = param2;
         }
         return CreateComponent.createWarnBar(_loc4_,param1,param3);
      }
      
      public function hide(param1:String) : void
      {
         mainPanel.getChildByName(param1) ? (mainPanel.getChildByName(param1).visible = false) : null;
      }
      
      public function show(param1:String) : void
      {
         mainPanel.getChildByName(param1) ? (mainPanel.getChildByName(param1).visible = true) : null;
      }
      
      public function hides(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            hide(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function shows(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            show(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function setPointByNames(param1:String, param2:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:DisplayObject = null;
         var _loc3_:Array = param1.split(",");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = mainPanel[_loc3_[_loc5_]];
            if(_loc4_)
            {
               if(param2.x)
               {
                  _loc4_.x = param2.x;
               }
               if(param2.y)
               {
                  _loc4_.y = param2.y;
               }
            }
            _loc5_++;
         }
      }
      
      public function addBtnEventByNames(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = param1.split(",");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            this.addBtnEventByName(_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      public function addBtnEventByName(param1:String) : SimpleButton
      {
         var _loc2_:SimpleButton = null;
         if(mainPanel[param1])
         {
            _loc2_ = mainPanel[param1] as SimpleButton;
            _loc2_.addEventListener("click",onBtnClick);
         }
         return _loc2_;
      }
      
      public function removeBtnEventByName(param1:String) : void
      {
         var _loc2_:SimpleButton = null;
         if(mainPanel && mainPanel[param1])
         {
            _loc2_ = mainPanel[param1] as SimpleButton;
            _loc2_.removeEventListener("click",onBtnClick);
         }
      }
      
      public function addNode(param1:DisplayObject, param2:int = -1) : void
      {
         if(param2 >= 0)
         {
            this.mainPanel.addChildAt(param1,param2);
         }
         else
         {
            this.mainPanel.addChild(param1);
         }
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
      }
      
      protected function addSimpleBtnEvent() : void
      {
         this.simpleteButtons;
         for each(var _loc1_:SimpleButton in simpleBtns)
         {
            this.addBtnEventByName(_loc1_.name);
         }
      }
      
      protected function removeSimpleBtnEvent() : void
      {
         if(simpleBtns)
         {
            for each(var _loc1_:SimpleButton in simpleBtns)
            {
               this.removeBtnEventByName(_loc1_.name);
            }
            simpleBtns = null;
         }
      }
      
      override public function dispose() : void
      {
         if(basHelp)
         {
            basHelp.dispose();
            basHelp = null;
         }
         if(pMessage)
         {
            removePropBodyAll(pMessage);
            pMessage.removeFromParent(true);
            pMessage = null;
         }
         removeSimpleBtnEvent();
         clearTimeout(removeCoverTime);
         super.dispose();
         mainPanel = null;
      }
   }
}

