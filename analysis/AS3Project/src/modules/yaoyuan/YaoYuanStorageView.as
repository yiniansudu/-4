package modules.yaoyuan
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.prop.Prop;
   import org.moon.TipsManager;
   import org.moon.basic.BasicLabel;
   import viewers.component.MovieClipButton;
   import viewers.component.ViewerBasic;
   
   public class YaoYuanStorageView extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var btn_lbanClass:Class;
      
      private var vos:Vector.<PropVo>;
      
      private var currPage:MovieClipButton;
      
      private var dataArr:Array;
      
      private var _props:Array = [];
      
      public function YaoYuanStorageView()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:MovieClipButton = null;
         var _loc1_:MovieClip = null;
         super.initialization();
         var _loc2_:Class = _ass.getClass("yaoyuanui","mc_yyck");
         _mc = new _loc2_();
         addChild(_mc);
         _mc.btn_close.addEventListener("click",onBtnCloseClick);
         _mc.btn_toBag.addEventListener("click",onBtnToBagClick);
         _loc2_ = _ass.getClass("yaoyuanui","button_num_bg") as Class;
         var _loc6_:Class = _ass.getClass("yaoyuanui","button_num_icon") as Class;
         var _loc5_:int = CommonConfig.gardenHouseNum / 16;
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_)
         {
            _loc3_ = new _loc2_();
            _loc4_ = new MovieClipButton(_loc3_,false);
            _loc3_.x = 352 + _loc7_ * 40;
            _loc3_.y = 400;
            _loc3_.name = "page_" + (_loc7_ + 1);
            _loc4_.addEventListener("click",this.onBtnPageClick);
            this.addChild(_loc3_);
            _loc1_ = new _loc6_();
            this.addChild(_loc1_);
            _loc1_.x = _loc3_.x;
            _loc1_.y = _loc3_.y;
            _loc1_.mouseChildren = _loc1_.mouseEnabled = false;
            _loc7_++;
            _loc1_.gotoAndStop(_loc7_);
            if(!currPage)
            {
               currPage = _loc4_;
               currPage.selected(true);
            }
         }
         updateSeedList();
      }
      
      protected function onBtnPageClick(param1:MouseEvent) : void
      {
         var _loc3_:MovieClipButton = param1.currentTarget as MovieClipButton;
         var _loc2_:int = int(_loc3_.display.name.slice(5));
         if(currPage)
         {
            currPage.selected(false);
         }
         _loc3_.selected(true);
         currPage = _loc3_;
         showPage(_loc2_);
      }
      
      private function onBtnCloseClick(param1:MouseEvent) : void
      {
         destroy();
      }
      
      private function onBtnToBagClick(param1:MouseEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.leagueHandler.getResultItemToBag",null,onCall);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
         destroy();
      }
      
      private function onCall(param1:Object) : void
      {
         var _loc2_:ItemVo = null;
         if(param1.hasOwnProperty("items"))
         {
            for(var _loc3_:String in param1.items)
            {
               _loc2_ = new ItemVo();
               _loc2_.id = Number(_loc3_);
               _loc2_.count = param1.items[_loc3_];
               UserModelManager.getIns().getCurretPlayerInfo().addBagItemByVo(_loc2_);
            }
            UnionModelManager.getIns().personData.storageInfo = {};
            updateSeedList();
            CreateComponent.createAutoWarnBar("成功放入背包");
         }
      }
      
      private function updateSeedList() : void
      {
         var _loc2_:Prop = null;
         var _loc1_:int = this.numChildren;
         var _loc5_:int = _loc1_ - 1;
         while(_loc5_ >= 0)
         {
            if(getChildAt(_loc5_) is Prop)
            {
               removeChildAt(_loc5_);
            }
            _loc5_--;
         }
         if(!UnionModelManager.getIns().personData)
         {
            return;
         }
         var _loc3_:Object = UnionModelManager.getIns().personData.storageInfo;
         this.dataArr = [];
         this._props = [];
         for(var _loc4_:String in _loc3_)
         {
            _loc2_ = new Prop(int(_loc4_));
            this.dataArr.push([_loc2_,_loc3_[_loc4_]]);
         }
         showPage(1);
      }
      
      protected function showPage(param1:*) : void
      {
         var _loc3_:Prop = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:BasicLabel = null;
         var _loc6_:int = 162;
         var _loc7_:int = 354;
         var _loc4_:Array = this.dataArr.slice((param1 - 1) * 16,param1 * 16);
         _loc5_ = 0;
         while(_loc5_ < this._props.length)
         {
            this._props[_loc5_].parent.removeChild(this._props[_loc5_]);
            _loc5_++;
         }
         this._props.length = 0;
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc8_][0];
            addChild(_loc3_);
            this._props.push(_loc3_);
            _loc3_.addEventListener("mouseOver",onMouseOver);
            _loc3_.x = _loc7_;
            _loc3_.y = _loc6_;
            _loc2_ = new BasicLabel();
            _loc2_.text = _loc4_[_loc8_][1].toString();
            _loc2_.y = 33;
            _loc3_.addChild(_loc2_);
            _loc7_ += 62;
            if((_loc8_ + 1) % 4 == 0)
            {
               _loc7_ = 350;
               _loc6_ += 62;
            }
            _loc8_++;
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().ShowPropTips(param1.currentTarget as Prop,param1.currentTarget as DisplayObject,"backpack");
      }
      
      private function buildText(param1:TextField) : TextField
      {
         var _loc3_:TextField = new TextField();
         _loc3_.embedFonts = true;
         var _loc2_:TextFormat = param1.defaultTextFormat;
         _loc3_.defaultTextFormat = _loc2_;
         param1.visible = false;
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         param1.parent.addChild(_loc3_);
         _loc3_.filters = param1.filters;
         _loc3_.selectable = false;
         return _loc3_;
      }
      
      override public function destroy() : void
      {
         if(_mc && _mc.btn_seed)
         {
            _mc.btn_close.removeEventListener("click",onBtnCloseClick);
         }
         super.destroy();
      }
   }
}

