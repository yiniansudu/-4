package modules.yaoyuan
{
   import com.game.utils.Filters;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.UserModelManager;
   import models.vo.LandDataVO;
   import models.vo.LandInfoVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   import viewers.component.MovieClipButton;
   import viewers.component.ViewerBasic;
   
   public class YaoYuanSeedView extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var btn_lbanClass:Class;
      
      private var vos:Vector.<PropVo>;
      
      private var _currentProp:PropVo;
      
      private var landData:LandDataVO;
      
      private var _listBtn:Vector.<MovieClipButton> = new Vector.<MovieClipButton>();
      
      private var _txt_zzmc:TextField;
      
      private var _txt_zznr:TextField;
      
      private var mcNPNBar:McNextPrevNumBar;
      
      private var onePageNum:int = 6;
      
      private var _firstSel:Boolean;
      
      private var _lockBtns:Array = [];
      
      public function YaoYuanSeedView(param1:LandDataVO)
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
         var _loc1_:Class = _ass.getClass("yaoyuanui","mc_zz");
         _mc = new _loc1_();
         addChild(_mc);
         btn_lbanClass = _ass.getClass("yaoyuanui","btn_lban");
         _mc.mcs.mc.visible = false;
         _txt_zzmc = buildText(_mc.txt_zzmc);
         _txt_zznr = buildText(_mc.txt_zznr,true);
         _mc.btn_seed.addEventListener("click",onBtnSeedClick);
         _mc.btn_close.addEventListener("click",onBtnCloseClick);
         updateSeedList();
      }
      
      private function onBtnSeedClick(param1:MouseEvent) : void
      {
         if(this.landData.lockSeedIds.length > 0 && this.landData.lockSeedIds.indexOf(_currentProp.id) < 0)
         {
            CreateComponent.createAutoWarnBar("不能种植该植物");
            return;
         }
         _currentProp;
         ApplicationFacade.getInstance().sendNotification("cmdLandOperate",{
            "route":"scene.leagueHandler.tillLand",
            "landData":this.landData,
            "param":{"itemId":_currentProp.id}
         });
         destroy();
      }
      
      private function onBtnCloseClick(param1:MouseEvent) : void
      {
         destroy();
      }
      
      private function showDes(param1:*) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _listBtn.length)
         {
            if(_lockBtns.indexOf(_listBtn[_loc3_]) <= -1)
            {
               if(_loc3_ == param1)
               {
                  _listBtn[_loc3_].selected(true);
               }
               else
               {
                  _listBtn[_loc3_].selected(false);
               }
            }
            _loc3_++;
         }
         _currentProp = vos[param1];
         _txt_zzmc.text = _currentProp.name;
         _txt_zznr.text = "";
         var _loc2_:Array = _currentProp.describe.split("\\n");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc4_ > 0)
            {
               _txt_zznr.text += "\n" + _loc2_[_loc4_];
            }
            else
            {
               _txt_zznr.text = _loc2_[_loc4_];
            }
            _loc4_++;
         }
      }
      
      private function updateSeedList() : void
      {
         var _loc8_:int = 0;
         var _loc2_:MovieClipButton = null;
         var _loc6_:TextField = null;
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc1_:TextField = null;
         var _loc7_:int = -1;
         vos = ItemVoManager.getIns().getPropsVoByType(48);
         var _loc3_:LandInfoVO = UnionModelManager.getIns().landInfo;
         _loc8_ = 0;
         while(_loc8_ < vos.length)
         {
            _loc2_ = new MovieClipButton(new btn_lbanClass(),false);
            _loc2_.display["btn_lock"].visible = false;
            _loc2_.addEventListener("click",onListClick);
            _listBtn.push(_loc2_);
            _loc2_.display["id"] = _loc8_;
            _loc6_ = _loc2_.display["txt_name"];
            _loc5_ = 0;
            _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(vos[_loc8_].id);
            if(_loc4_)
            {
               _loc5_ = _loc4_.count;
            }
            _loc6_.text = vos[_loc8_].name + "(" + _loc5_ + ")";
            _loc1_ = buildText(_loc6_);
            _loc1_.text = _loc6_.text;
            if(this.landData.lockSeedIds.length > 0)
            {
               if(this.landData.lockSeedIds.indexOf(vos[_loc8_].id) > -1)
               {
                  if(_loc7_ == -1)
                  {
                     _loc7_ = _loc8_;
                  }
               }
               else
               {
                  _loc2_.removeEventListener("click",onListClick);
                  _loc1_.filters = null;
                  _loc1_.textColor = 10066329;
                  _loc2_.display.filters = [Filters.grayFilter];
                  _loc2_.enabled(false);
                  _lockBtns.push(_loc2_);
               }
            }
            _loc8_++;
         }
         if(_loc7_ == -1)
         {
            _loc7_ = 0;
         }
         showDes(_loc7_);
         mcNPNBar = new McNextPrevNumBar();
         _mc.mcs.addChild(mcNPNBar);
         mcNPNBar.newAddEventListener("change",onNumTabBarHandler);
         mcNPNBar.setData(Math.ceil(_listBtn.length / onePageNum));
         mcNPNBar.createPageBar(90,173);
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
      
      private function buildText(param1:TextField, param2:Boolean = false, param3:* = null) : TextField
      {
         var _loc5_:TextField = new TextField();
         _loc5_.embedFonts = true;
         var _loc4_:TextFormat = param1.defaultTextFormat;
         if(_loc5_)
         {
            _loc5_.multiline = param2;
            _loc5_.wordWrap = param2;
         }
         _loc5_.defaultTextFormat = _loc4_;
         param1.visible = false;
         _loc5_.x = param1.x;
         _loc5_.y = param1.y;
         _loc5_.width = param1.width;
         _loc5_.height = param1.height;
         param3 ||= param1.parent;
         param3.addChild(_loc5_);
         _loc5_.filters = param1.filters;
         _loc5_.selectable = false;
         _loc5_.mouseEnabled = false;
         return _loc5_;
      }
      
      protected function onListClick(param1:Event) : void
      {
         showDes(param1.currentTarget.display["id"]);
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         if(_mc && _mc.btn_seed)
         {
            _mc.btn_seed.removeEventListener("click",onBtnSeedClick);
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

