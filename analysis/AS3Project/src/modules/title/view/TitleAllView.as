package modules.title.view
{
   import flash.text.TextField;
   import models.vo.BuffSceneConfigVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleVo;
   import modules.basic.BasicViewNumPage;
   import modules.title.model.TitleModelManager;
   import modules.utils.ArrayManager;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class TitleAllView extends BasicViewNumPage
   {
      
      protected var btns:Vector.<McButton> = new Vector.<McButton>();
      
      protected var texts:Vector.<TextField> = new Vector.<TextField>();
      
      protected var currentBtn:McButton;
      
      protected var currentProp:Prop;
      
      protected var wayDescribe:TextField;
      
      protected var btnJh:McButton;
      
      protected var titleVos:Vector.<TitleVo> = new Vector.<TitleVo>();
      
      protected var thisName:String;
      
      public var currentVo:TitleVo;
      
      public function TitleAllView()
      {
         onePageNum = 8;
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "title";
         thisName = "title_all";
         mainPanel = getMovieClip(thisName);
         btnJh = createMcButton("btn_jh",mainPanel);
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         mainPanel.x = 588;
         mainPanel.y = 195;
      }
      
      public function update() : void
      {
         mainPanel.visible = true;
         removeBtns();
         if(TitleModelManager.getIns().allTitleVos.length > 0)
         {
            titleVos = TitleModelManager.getIns().allTitleVos;
            filtrate();
            titleVos.sort(Unify.onSortByOrder);
            this.doTitleVos(titleVos);
            createNumPageBar(titleVos.length,375,455);
         }
         else
         {
            mainPanel.visible = false;
         }
      }
      
      private function doTitleVos(param1:Vector.<TitleVo>) : void
      {
         var _loc4_:int = 0;
         var _loc3_:TitleVo = null;
         var _loc2_:TitleVo = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            if(TitleModelManager.getIns().checkTitleIsOpen(_loc3_))
            {
               _loc2_ = param1.splice(_loc4_,1)[0];
               param1.unshift(_loc2_);
            }
            _loc4_++;
         }
      }
      
      private function filtrate() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TitleVo = null;
         _loc2_ = 0;
         while(_loc2_ < titleVos.length)
         {
            _loc1_ = titleVos[_loc2_];
            if(_loc1_.is2pShow == 1 && Unify.hasP2 == false)
            {
               titleVos.splice(_loc2_,1);
            }
            _loc2_++;
         }
      }
      
      public function seek(param1:Object) : void
      {
         var _loc2_:Object = null;
         if(param1)
         {
            _loc2_ = TitleModelManager.getIns().seek(param1);
            if(_loc2_)
            {
               if(numPagebar)
               {
                  numPagebar.tabbarIndex = _loc2_.page;
               }
               if(_loc2_.select < btns.length)
               {
                  removeEventSelectBtn(btns[_loc2_.select]);
               }
            }
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:Vector.<TitleVo> = ArrayManager.getIns().getCurrentPageTitleVos(titleVos,onePageNum,param1);
         createButtonGroup(_loc2_);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      protected function removeBtns() : void
      {
         if(btns.length > 0)
         {
            for each(var _loc1_:McButton in btns)
            {
               this.removeChild(_loc1_.buttonmc);
               _loc1_.removeEvent();
               _loc1_.isButtonModel = false;
               _loc1_.newRemoveEventListener("event-up",onMouseUp);
               _loc1_.dispose();
               _loc1_ = null;
            }
            btns.length = 0;
         }
      }
      
      protected function removeButtonGroup() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McButton = null;
         _loc2_ = 0;
         while(_loc2_ < btns.length)
         {
            _loc1_ = btns[_loc2_];
            _loc1_.removeEvent();
            _loc1_.newRemoveEventListener("event-up",onMouseUp);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         btns.length = 0;
      }
      
      protected function createButtonGroup(param1:Vector.<TitleVo>) : void
      {
         param1.sort(Unify.onSortByParam);
         param1.reverse();
         this.doTitleVos(param1);
         this.addButtonGroup(param1);
      }
      
      protected function addButtonGroup(param1:Vector.<TitleVo>) : void
      {
         var _loc3_:McButton = null;
         var _loc6_:int = 0;
         var _loc5_:TitleVo = null;
         var _loc4_:Prop = null;
         var _loc2_:TextField = null;
         removeButtonGroup();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = param1[_loc6_];
            _loc3_ = new McButton();
            _loc3_.buttonmc = getMovieClip("btn_bg");
            _loc3_.buttonmc.iconActive.visible = false;
            _loc3_.buttonmc.x = 162 + int(_loc6_ % 2) * _loc3_.buttonmc.width;
            _loc3_.buttonmc.y = 168 + int(_loc6_ / 2) * _loc3_.buttonmc.height;
            _loc3_.addEvent();
            _loc3_.isButtonModel = true;
            _loc3_.data = _loc5_;
            _loc3_.newAddEventListener("event-up",onMouseUp);
            _loc4_ = new Prop(_loc3_.data.id);
            _loc4_.x = 75;
            _loc4_.y = 15;
            _loc3_.buttonmc.addChild(_loc4_);
            _loc2_ = CreateComponent.createTextField(25,22,36,23,"center",16,16763904);
            _loc2_.text = "Lv" + int(_loc3_.data.lv);
            _loc3_.buttonmc.addChild(_loc2_);
            this.addChild(_loc3_.buttonmc);
            btns.push(_loc3_);
            if(thisName == "title_all")
            {
               if(TitleModelManager.getIns().checkTitleIsOpen(_loc5_))
               {
                  _loc3_.buttonmc.iconActive.visible = true;
                  _loc3_.buttonmc.iconActive.gotoAndStop(1);
               }
            }
            _loc6_++;
         }
         if(btns.length > 0)
         {
            selectBtn(btns[0]);
         }
         showP1P2Icon();
      }
      
      public function showP1P2Icon() : void
      {
      }
      
      private function removeEventSelectBtn(param1:McButton) : void
      {
         var _loc3_:int = 0;
         var _loc2_:McButton = null;
         _loc3_ = 0;
         while(_loc3_ < btns.length)
         {
            _loc2_ = btns[_loc3_];
            _loc2_.currentStatc = "button-up";
            _loc2_.removeEvent();
            _loc2_.addEvent();
            _loc2_.isButtonModel = true;
            _loc3_++;
         }
         selectBtn(param1);
      }
      
      private function onMouseUp(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         removeEventSelectBtn(_loc2_);
      }
      
      protected function setBtn(param1:McButton) : void
      {
         param1.removeEvent();
         param1.isButtonModel = false;
         param1.currentStatc = "button-down";
         currentVo = param1.data as TitleVo;
         createTextGroup(currentVo,5,11);
         if(currentProp)
         {
            currentProp.removeFromParent(true);
            currentProp = null;
         }
         currentProp = new Prop(currentVo.id);
         currentProp.x = 36;
         currentProp.y = -42;
         mainPanel.addChild(currentProp);
         if(mainPanel.btn_jh)
         {
            btnJh.removeEvent();
            btnJh.buttonIsEnabled(false);
            if(TitleModelManager.getIns().checkTitleIsOpen(currentVo))
            {
               btnJh.addEvent();
               btnJh.buttonIsEnabled(true);
            }
         }
      }
      
      protected function selectBtn(param1:McButton) : void
      {
         setBtn(param1);
         if(wayDescribe)
         {
            mainPanel.removeChild(wayDescribe);
            wayDescribe = null;
         }
         wayDescribe = CreateComponent.createTextMultiline(5,144,183,100,"none",18,16777215);
         wayDescribe.text = currentVo.wayDescribe;
         mainPanel.addChild(wayDescribe);
      }
      
      protected function createTextGroup(param1:TitleVo, param2:int, param3:int, param4:Boolean = true) : void
      {
         var _loc12_:Number = NaN;
         var _loc13_:BuffSceneConfigVo = null;
         var _loc15_:String = null;
         var _loc11_:int = 0;
         var _loc18_:Object = null;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:TextField = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         if(param4)
         {
            for each(var _loc14_:TextField in texts)
            {
               if(mainPanel.contains(_loc14_))
               {
                  mainPanel.removeChild(_loc14_);
               }
            }
            texts.length = 0;
         }
         var _loc19_:Array = AttributeValue.getNameValues(param1);
         if(param1.buffSceneId != "-1")
         {
            _loc12_ = param1.buffSceneId0;
            _loc13_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc12_);
            if(_loc13_)
            {
               _loc15_ = _loc13_.describe;
               if(_loc19_.length % 2 != 0)
               {
                  _loc19_.push({"buffStr":""});
               }
               _loc19_.push({"buffStr":_loc15_});
            }
         }
         _loc11_ = 0;
         while(_loc11_ < _loc19_.length)
         {
            _loc18_ = _loc19_[_loc11_];
            _loc10_ = param2 + int(_loc11_ % 2) * 100;
            _loc9_ = param3 + int(_loc11_ / 2) * 23;
            _loc5_ = createText(_loc10_,_loc9_);
            if(_loc18_.hasOwnProperty("buffStr"))
            {
               _loc5_.text = _loc18_.buffStr;
            }
            else
            {
               _loc5_.text = _loc18_.name + "+" + _loc18_.num;
            }
            mainPanel.addChild(_loc5_);
            texts.push(_loc5_);
            _loc11_++;
         }
         if(param1.isShowBuff)
         {
            _loc6_ = AttributeValue.vipTitleBuff(param1);
            _loc11_ = 0;
            while(_loc11_ < _loc6_.length)
            {
               _loc15_ = _loc6_[_loc11_];
               _loc9_ = param3 + _loc11_ * 23;
               _loc5_ = createText(_loc10_,_loc9_,180,23,16);
               _loc5_.text = _loc15_;
               mainPanel.addChild(_loc5_);
               texts.push(_loc5_);
               _loc11_++;
            }
         }
         if(_loc19_.length > 10)
         {
            _loc7_ = texts.length - _loc19_.length;
            _loc8_ = 0;
            param3 -= 1;
            _loc16_ = 0.8;
            _loc17_ = 16;
            if(_loc19_.length >= 14)
            {
               _loc16_ = 0.7;
               _loc17_ = 14;
            }
            _loc11_ = _loc7_;
            while(_loc11_ < texts.length)
            {
               _loc5_ = texts[_loc11_];
               _loc5_.scaleX = _loc5_.scaleY = _loc16_;
               _loc9_ = param3 + int(_loc8_ / 2) * _loc17_;
               _loc5_.y = _loc9_;
               _loc8_++;
               _loc11_++;
            }
         }
      }
      
      protected function createText(param1:int, param2:int, param3:int = 180, param4:int = 23, param5:int = 18, param6:uint = 15306543) : TextField
      {
         return CreateComponent.createTextField(param1,param2,param3,param4,"left",param5,param6);
      }
   }
}

