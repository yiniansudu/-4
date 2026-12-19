package modules.yaoyuan
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.UserModelManager;
   import models.vo.LandDataVO;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.TipsVo;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   import viewers.component.MovieClipButton;
   import viewers.component.ViewerBasic;
   import viewers.container.BattleMap;
   import viewers.container.YaoYuanBattleMap;
   
   public class YaoYuanLockView extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var btn_lbanClass:Class;
      
      private var vos:Vector.<PropVo>;
      
      private var _currentProp:PropVo;
      
      private var landData:LandDataVO;
      
      private var _listBtn:Vector.<MovieClipButton> = new Vector.<MovieClipButton>();
      
      private var _txt_des:TextField;
      
      private var mcNPNBar:McNextPrevNumBar;
      
      private var onePageNum:int = 6;
      
      private var _lockIds:Array = [];
      
      public function YaoYuanLockView(param1:LandDataVO)
      {
         this.landData = param1;
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         var _loc1_:Class = _ass.getClass("yaoyuanui","mc_lock");
         _mc = new _loc1_();
         addChild(_mc);
         btn_lbanClass = _ass.getClass("yaoyuanui","btn_lban");
         _mc.mcs.mc.visible = false;
         _txt_des = buildText(_mc.txt_des,true);
         _mc.btn_lock.addEventListener("click",onBtnLockClick);
         _mc.btn_close.addEventListener("click",onBtnCloseClick);
         updateSeedList();
         showDes();
      }
      
      private function onBtnLockClick(param1:MouseEvent) : void
      {
         var _loc2_:Object = {
            "landNum":this.landData.id,
            "seeds":this._lockIds
         };
         var _loc3_:RequestVO = new RequestVO("scene.leagueHandler.lockLand",_loc2_,onCallBack);
         _loc3_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
         _currentProp;
         this.landData.lockSeedIds;
      }
      
      private function onCallBack(param1:Object) : void
      {
         var _loc2_:YaoYuanBattleMap = null;
         if(param1.hasOwnProperty("plantLandInfo"))
         {
            UnionModelManager.getIns().landInfo.updateByLockCallBack(param1.plantLandInfo);
            _loc2_ = YaoYuanBattleMap(BattleMap.Ins);
            if(_loc2_)
            {
               _loc2_.refresh();
            }
            this.destroy();
         }
      }
      
      private function onBtnCloseClick(param1:MouseEvent) : void
      {
         destroy();
      }
      
      private function showDes() : void
      {
         var _loc1_:int = 293;
         if(this.landData.lockSeedIds.length > 0)
         {
         }
         var _loc2_:TipsVo = ItemVoManager.getIns().getTipsVoById(_loc1_);
         if(_loc2_)
         {
            _txt_des.text = _loc2_.contentText;
         }
      }
      
      private function updateSeedList() : void
      {
         var _loc6_:int = 0;
         var _loc2_:MovieClipButton = null;
         var _loc5_:TextField = null;
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc1_:TextField = null;
         vos = ItemVoManager.getIns().getPropsVoByType(48);
         _loc6_ = 0;
         while(_loc6_ < vos.length)
         {
            _loc2_ = new MovieClipButton(new btn_lbanClass(),false);
            _loc2_.addEventListener("click",onListClick);
            _listBtn.push(_loc2_);
            _loc2_.display["id"] = _loc6_;
            _loc5_ = _loc2_.display["txt_name"];
            _loc4_ = 0;
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(vos[_loc6_].id);
            if(_loc3_)
            {
               _loc4_ = _loc3_.count;
            }
            _loc5_.text = vos[_loc6_].name;
            _loc1_ = buildText(_loc5_);
            _loc1_.text = _loc5_.text;
            _loc2_.display["btn_lock"]["id"] = _loc6_;
            _loc2_.display["btn_lock"]["lock"].visible = this.landData.lockSeedIds.indexOf(vos[_loc6_].id) > -1;
            if(_loc2_.display["btn_lock"]["lock"].visible)
            {
               this._lockIds.push(vos[_loc6_].id);
            }
            _loc6_++;
         }
         mcNPNBar = new McNextPrevNumBar();
         _mc.mcs.addChild(mcNPNBar);
         mcNPNBar.newAddEventListener("change",onNumTabBarHandler);
         mcNPNBar.setData(Math.ceil(_listBtn.length / onePageNum));
         mcNPNBar.createPageBar(90,173);
      }
      
      private function onItemLockClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         param1.currentTarget;
         var _loc2_:int = int(param1.currentTarget["id"]);
         param1.currentTarget["lock"].visible = !param1.currentTarget["lock"].visible;
         _currentProp = vos[_loc2_];
         if(param1.currentTarget["lock"].visible)
         {
            this._lockIds.push(_currentProp.id);
         }
         else
         {
            _loc3_ = this._lockIds.indexOf(_currentProp.id);
            this._lockIds.splice(this._currentProp.id,1);
         }
      }
      
      protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:MovieClipButton = null;
         var _loc4_:int = mcNPNBar.getCurrentPaget();
         var _loc7_:Array = [];
         var _loc5_:int = 0;
         if(param1)
         {
            _loc5_ = int(param1.data) - 1;
         }
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc2_ = _loc6_ + _loc5_ * onePageNum;
            if(_loc2_ < _listBtn.length)
            {
               _loc7_.push(_listBtn[_loc2_]);
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _listBtn.length)
         {
            _loc3_ = _listBtn[_loc6_];
            _loc3_.display.y = 0;
            if(_mc.mcs.contains(_loc3_.display))
            {
               _mc.mcs.removeChild(_loc3_.display);
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc3_ = _loc7_[_loc6_];
            _loc3_.display.y += _loc6_ * 29;
            _mc.mcs.addChild(_loc3_.display);
            _loc6_++;
         }
      }
      
      private function buildText(param1:TextField, param2:Boolean = false) : TextField
      {
         var _loc4_:TextField = new TextField();
         _loc4_.embedFonts = true;
         var _loc3_:TextFormat = param1.defaultTextFormat;
         if(_loc4_)
         {
            _loc4_.multiline = param2;
            _loc4_.wordWrap = param2;
         }
         _loc4_.defaultTextFormat = _loc3_;
         param1.visible = false;
         _loc4_.x = param1.x;
         _loc4_.y = param1.y;
         _loc4_.width = param1.width;
         _loc4_.height = param1.height;
         param1.parent.addChild(_loc4_);
         _loc4_.filters = param1.filters;
         _loc4_.selectable = false;
         _loc4_.mouseEnabled = false;
         return _loc4_;
      }
      
      protected function onListClick(param1:Event) : void
      {
         this.select(param1.currentTarget.display);
      }
      
      private function select(param1:*) : void
      {
         var _loc3_:int = 0;
         if(this._lockIds.length >= 9 && !param1["btn_lock"]["lock"].visible)
         {
            CreateComponent.createAutoWarnBar("锁定种子数量超过上限");
            return;
         }
         var _loc2_:int = int(param1["id"]);
         _currentProp = vos[_loc2_];
         param1["btn_lock"]["lock"].visible = !param1["btn_lock"]["lock"].visible;
         if(param1["btn_lock"]["lock"].visible)
         {
            this._lockIds.push(_currentProp.id);
         }
         else
         {
            _loc3_ = this._lockIds.indexOf(_currentProp.id);
            this._lockIds.splice(_loc3_,1);
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         if(_mc && _mc.btn_seed)
         {
            _mc.btn_lock.removeEventListener("click",onBtnLockClick);
            _mc.btn_close.removeEventListener("click",onBtnCloseClick);
         }
         _loc1_ = 0;
         while(_loc1_ < _listBtn.length)
         {
            _listBtn[_loc1_].removeEventListener("click",onListClick);
            _loc1_++;
         }
         _listBtn.length = 0;
         super.destroy();
      }
   }
}

