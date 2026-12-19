package modules.teams
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import modules.ApplicationFacade;
   import viewers.component.ViewerBasic;
   
   public class CreateTeamView extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var lvs:Vector.<LevelConfigVO>;
      
      private var _btnPages:Array = [];
      
      private var _tempItems:Vector.<LevelItemView> = new Vector.<LevelItemView>();
      
      private var _currentLevel:LevelItemView;
      
      private var _loadingData:Boolean;
      
      public function CreateTeamView()
      {
         super();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         var _loc1_:Class = _ass.getClass("team","createteam");
         _mc = new _loc1_();
         addChild(_mc);
         _mc.btn_create.addEventListener("click",onBtnCreateClick);
         _mc.btn_close.addEventListener("click",onBtnCloseClick);
         initData();
         createTotalPage();
         showPage(1);
      }
      
      private function initData() : void
      {
         lvs = new Vector.<LevelConfigVO>();
         var _loc1_:int = 8001;
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc1_);
         while(_loc2_)
         {
            lvs.push(_loc2_);
            _loc1_++;
            _loc2_ = LevelModelManager.getIns().getLevelByID(_loc1_);
         }
         lvs.sort(order);
      }
      
      private function order(param1:LevelConfigVO, param2:LevelConfigVO) : int
      {
         if(param1.order < param2.order)
         {
            return -1;
         }
         if(param1.order == param2.order)
         {
            return 0;
         }
         return 1;
      }
      
      private function createTotalPage() : void
      {
         var _loc6_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:int = Math.ceil(lvs.length / 6);
         if(_loc1_ <= 1)
         {
            return;
         }
         if(_loc1_ > 10)
         {
            _loc1_ = 10;
         }
         var _loc3_:Class = _ass.getClass("team","btnpage");
         var _loc5_:Number = (940 - 45 * _loc1_) / 2;
         var _loc4_:Number = 479;
         _loc6_ = 0;
         while(_loc6_ < _loc1_)
         {
            _loc2_ = new _loc3_();
            addChild(_loc2_);
            _loc2_.buttonMode = true;
            _loc2_.useHandCursor = true;
            _loc2_.mouseChildren = false;
            _loc2_.txt_p.text = _loc6_ + 1 + "";
            _loc2_.x = _loc5_;
            _loc2_.y = _loc4_;
            _loc5_ += 45;
            _loc2_.id = _loc6_ + 1;
            _loc2_.addEventListener("click",onBtnpclick);
            _loc2_.btn_1.gotoAndStop(1);
            _btnPages.push(_loc2_);
            _loc6_++;
         }
      }
      
      protected function onBtnpclick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(param1.currentTarget.id);
         showPage(_loc2_);
      }
      
      private function showPage(param1:int) : void
      {
         var _loc13_:LevelItemView = null;
         var _loc12_:int = 0;
         var _loc6_:LevelItemView = null;
         var _loc3_:Class = _ass.getClass("team","levelitem");
         var _loc7_:int = 6;
         var _loc5_:int = (param1 - 1) * _loc7_;
         var _loc4_:int = param1 * _loc7_;
         if(_loc4_ > lvs.length)
         {
            _loc4_ = int(lvs.length);
         }
         var _loc15_:Number = 199;
         var _loc14_:Number = 131;
         var _loc9_:Number = 386;
         var _loc2_:Number = 293;
         var _loc10_:int = 0;
         var _loc11_:Number = _loc15_;
         var _loc8_:Number = _loc14_;
         clearOld();
         while(_loc5_ < _loc4_)
         {
            _loc13_ = new LevelItemView(_loc3_,lvs[_loc5_]);
            addChild(_loc13_);
            _loc13_.selected = false;
            _loc13_.buttonMode = true;
            _loc13_.useHandCursor = true;
            _loc13_.x = _loc11_;
            _loc13_.y = _loc8_;
            _loc13_.addEventListener("click",onItemClick);
            _tempItems.push(_loc13_);
            if(++_loc10_ % 3 == 0)
            {
               _loc11_ = _loc15_;
               _loc8_ += _loc2_ - _loc14_;
            }
            else
            {
               _loc11_ += _loc9_ - _loc15_;
            }
            _loc5_++;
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
         if(_tempItems.length > 0)
         {
            _loc6_ = _tempItems[0];
            _loc6_.selected = true;
            _currentLevel = _loc6_;
         }
      }
      
      protected function onItemClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _tempItems.length)
         {
            _tempItems[_loc3_].selected = false;
            _loc3_++;
         }
         var _loc2_:LevelItemView = param1.currentTarget as LevelItemView;
         _loc2_.selected = true;
         _currentLevel = _loc2_;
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
      
      private function onBtnCreateClick(param1:MouseEvent) : void
      {
         var _loc3_:int = _currentLevel.levelConfig.id;
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc3_);
         var _loc4_:Boolean = _loc2_.getCanEnter(true);
         if(_loc4_)
         {
            if(_loadingData)
            {
               return;
            }
            _loadingData = true;
            ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
               "op":1,
               "dungeonId":_loc2_.id,
               "back":onComplete
            });
         }
      }
      
      private function onComplete() : void
      {
         _loadingData = false;
      }
      
      private function onBtnCloseClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().removeMediator("CreateTeamViewMediator");
      }
   }
}

