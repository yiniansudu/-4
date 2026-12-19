package modules.teams
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.TeamModelManager;
   import models.managers.UserModelManager;
   import models.vo.LandDataVO;
   import models.vo.TeamVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import viewers.component.ViewerBasic;
   
   public class ShowTeamView extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var btn_lbanClass:Class;
      
      private var vos:Vector.<PropVo>;
      
      private var _currentProp:PropVo;
      
      private var landData:LandDataVO;
      
      private var txt_d1:TextField;
      
      private var txt_d2:TextField;
      
      private var yb:int;
      
      private var _btnPages:Array = [];
      
      private var _tempItems:Vector.<TeamListItemView> = new Vector.<TeamListItemView>();
      
      private var _loadingData:Boolean;
      
      public function ShowTeamView()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         onLoadC();
      }
      
      private function onLoadC(... rest) : void
      {
         var _loc2_:Class = _ass.getClass("team","teamlist");
         _mc = new _loc2_();
         addChild(_mc);
         _mc.btn_create.addEventListener("click",onBtnCreateClick);
         _mc.btn_close.addEventListener("click",onBtnCloseClick);
         _mc.btn_refresh.addEventListener("click",onBtnRefreshClick);
         _mc.txt_prop = buildText(_mc.txt_prop);
         var _loc3_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(8001);
         _mc.txt_prop.text = ItemVoManager.getIns().getPropVoById(_loc3_.dungeonProp).name;
         var _loc4_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc3_.dungeonProp);
         if(_loc4_)
         {
            _mc.txt_prop.text += _loc4_.count + "";
         }
         else
         {
            _mc.txt_prop.text += "0";
         }
         _mc.txt_prop.text += "/1";
         _loadingData = true;
         ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
            "op":0,
            "back":OnData
         });
      }
      
      private function onBtnCreateClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdCreateTeam");
      }
      
      private function OnData() : void
      {
         createTotalPage();
         showPage(1);
         _loadingData = false;
      }
      
      private function createTotalPage() : void
      {
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:MovieClip = null;
         _loc6_ = 0;
         while(_loc6_ < _btnPages.length)
         {
            if(_btnPages[_loc6_].parent && _btnPages[_loc6_].parent.contains(_btnPages))
            {
               _btnPages[_loc6_].parent.removeChild(_btnPages[_loc6_]);
            }
            _loc6_++;
         }
         _btnPages.length = 0;
         var _loc3_:Vector.<TeamVO> = TeamModelManager.getIns().teams;
         var _loc1_:int = Math.ceil(_loc3_.length / 6);
         if(_loc1_ <= 1)
         {
            return;
         }
         if(_loc1_ > 10)
         {
            _loc1_ = 10;
         }
         var _loc4_:Class = _ass.getClass("team","btnpage");
         var _loc7_:Number = (940 - 45 * _loc1_) / 2;
         var _loc5_:Number = 553;
         _loc8_ = 0;
         while(_loc8_ < _loc1_)
         {
            _loc2_ = new _loc4_();
            addChild(_loc2_);
            _loc2_.buttonMode = true;
            _loc2_.useHandCursor = true;
            _loc2_.mouseChildren = false;
            _loc2_.txt_p.text = _loc8_ + 1 + "";
            _loc2_.x = _loc7_;
            _loc2_.y = _loc5_;
            _loc7_ += 45;
            _loc2_.id = _loc8_ + 1;
            _loc2_.addEventListener("click",onBtnpclick);
            _loc2_.btn_1.gotoAndStop(1);
            _btnPages.push(_loc2_);
            _loc8_++;
         }
      }
      
      protected function onBtnpclick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(param1.currentTarget.id);
         showPage(_loc2_);
      }
      
      private function showPage(param1:int) : void
      {
         var _loc13_:TeamListItemView = null;
         var _loc12_:int = 0;
         var _loc3_:Vector.<TeamVO> = TeamModelManager.getIns().teams;
         var _loc4_:Class = _ass.getClass("team","team_item");
         var _loc7_:int = 6;
         var _loc6_:int = (param1 - 1) * _loc7_;
         var _loc5_:int = param1 * _loc7_;
         if(_loc5_ > _loc3_.length)
         {
            _loc5_ = int(_loc3_.length);
         }
         var _loc15_:Number = 74;
         var _loc14_:Number = 94;
         var _loc9_:Number = 472;
         var _loc2_:Number = 238;
         var _loc10_:int = 0;
         var _loc11_:Number = _loc15_;
         var _loc8_:Number = _loc14_;
         clearOld();
         while(_loc6_ < _loc5_)
         {
            _loc13_ = new TeamListItemView(_loc4_,_loc3_[_loc6_]);
            addChild(_loc13_);
            _loc13_.x = _loc11_;
            _loc13_.y = _loc8_;
            _tempItems.push(_loc13_);
            if(++_loc10_ % 2 == 0)
            {
               _loc11_ = _loc15_;
               _loc8_ += _loc2_ - _loc14_;
            }
            else
            {
               _loc11_ = _loc9_;
            }
            _loc6_++;
         }
         _loc12_ = 0;
         while(_loc12_ < _btnPages.length)
         {
            _btnPages[_loc12_].btn_1.gotoAndStop(1);
            _loc12_++;
         }
         if(_btnPages.length > 0)
         {
            _btnPages[param1 - 1].btn_1.gotoAndStop(3);
         }
      }
      
      private function clearOld() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _tempItems.length)
         {
            _tempItems[_loc1_].destroy();
            _loc1_++;
         }
         _tempItems.length = 0;
      }
      
      private function onBtnCloseClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().removeMediator("ShowTeamViewMediator");
      }
      
      private function onBtnRefreshClick(param1:MouseEvent) : void
      {
         if(_loadingData)
         {
            return;
         }
         _loadingData = true;
         ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
            "op":0,
            "back":OnData
         });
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
         _loc3_.width = param1.width;
         param1.parent.addChild(_loc3_);
         _loc3_.filters = param1.filters;
         _loc3_.selectable = false;
         return _loc3_;
      }
      
      override public function destroy() : void
      {
         var _loc1_:int = 0;
         if(_mc && _mc.btn_seed)
         {
            _mc.btn_close.removeEventListener("click",onBtnCloseClick);
            _mc.btn_enter.removeEventListener("click",onBtnCreateClick);
         }
         _loc1_ = 0;
         while(_loc1_ < _btnPages.length)
         {
            _btnPages[_loc1_].removeEventListener("click",onBtnpclick);
            _loc1_++;
         }
         _btnPages.length = 0;
         super.destroy();
      }
   }
}

