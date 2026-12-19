package modules.teams
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.LandDataVO;
   import models.vo.TeamVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.TipsVo;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import org.moon.TipsManager;
   import viewers.component.PropIconViewer;
   import viewers.component.ViewerBasic;
   
   public class TeamView extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var btn_lbanClass:Class;
      
      private var vos:Vector.<PropVo>;
      
      private var _currentProp:PropVo;
      
      private var landData:LandDataVO;
      
      private var txt_d1:TextField;
      
      private var txt_d2:TextField;
      
      private var yb:int;
      
      private var _obj:Object;
      
      private var _mes:Vector.<TeamMemberItemView> = new Vector.<TeamMemberItemView>();
      
      private var _loadingData:Boolean;
      
      public function TeamView(param1:Object)
      {
         _obj = param1;
         super();
      }
      
      public function get obj() : Object
      {
         return _obj;
      }
      
      override protected function init() : void
      {
         super.init();
         _mc.btn_tips.addEventListener("mouseOver",onover);
      }
      
      protected function onover(param1:MouseEvent) : void
      {
         var _loc3_:TipsVo = ItemVoManager.getIns().getTipsVoById(116);
         var _loc2_:String = _loc3_.contentText;
         _loc2_ = TipsManager.white(_loc2_);
         TipsManager.getIns().showSimple(_loc2_,_mc.btn_tips);
      }
      
      override public function initialization() : void
      {
         super.initialization();
         var _loc2_:Class = _ass.getClass("team","team");
         _mc = new _loc2_();
         addChild(_mc);
         _mc.btn_enter.addEventListener("click",onBtnEnterClick);
         _mc.btn_close.addEventListener("click",onBtnCloseClick);
         var _loc3_:TeamVO = _obj.team;
         _mc.txt_name = buildText(_mc.txt_name);
         var _loc4_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc3_.dungeonId);
         _mc.txt_name.text = _loc4_.name;
         _mc.txt_prop = buildText(_mc.txt_prop);
         _mc.txt_prop.text = ItemVoManager.getIns().getPropVoById(_loc4_.dungeonProp).name;
         var _loc5_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc4_.dungeonProp);
         if(_loc5_)
         {
            _mc.txt_prop.text += _loc5_.count + "";
         }
         else
         {
            _mc.txt_prop.text += "0";
         }
         _mc.txt_prop.text += "/1";
         var _loc1_:Array = _loc4_.showItemId.split(";");
         showReward(_loc1_);
         showMem();
      }
      
      private function showReward(param1:Array) : void
      {
         var _loc7_:int = 0;
         var _loc2_:PropIconViewer = null;
         var _loc4_:Boolean = false;
         var _loc3_:Class = _ass.getClass("team","rewardbackground");
         var _loc8_:Number = 178;
         var _loc5_:Number = 146;
         var _loc6_:Number = 242 - _loc8_;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc2_ = new PropIconViewer(param1[_loc7_],_loc3_);
            _loc4_ = false;
            if(_loc2_.propVo.roleConditions > 0)
            {
               if(_loc2_.propVo.roleConditions + 2000 == UserModelManager.getIns().playerUserVo1.charID)
               {
                  _loc4_ = true;
               }
            }
            else
            {
               _loc4_ = true;
            }
            if(_loc4_)
            {
               addChild(_loc2_);
               _loc2_.x = _loc8_;
               _loc2_.y = _loc5_;
               _loc8_ += _loc6_;
            }
            _loc7_++;
         }
      }
      
      public function onPingWaitingRoom(param1:Object) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _mes.length)
         {
            _mes[_loc2_].ping(param1);
            _loc2_++;
         }
      }
      
      public function updateTeamVO(param1:TeamVO) : void
      {
         var _loc2_:TeamVO = _obj.team;
         if(_loc2_.roomId == param1.roomId)
         {
            _obj.team = param1;
            showMem();
         }
      }
      
      private function showMem() : void
      {
         var _loc1_:Class = null;
         var _loc3_:TeamMemberItemView = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:TeamVO = _obj.team;
         _loc1_ = _ass.getClass("team","teamMember");
         _loc4_ = 0;
         while(_loc4_ < _mes.length)
         {
            _loc3_ = _mes[_loc4_];
            _loc3_.destroy();
            _loc4_++;
         }
         _mes.length = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.members.length)
         {
            _loc3_ = new TeamMemberItemView(_loc1_,_loc2_.members[_loc5_]);
            addChild(_loc3_);
            _loc3_.x = 100 + _loc5_ * 260;
            _loc3_.y = 218;
            _mes.push(_loc3_);
            _loc5_++;
         }
         if(UserModelManager.getIns().playerUserVo1.isCaptain == false)
         {
            _mc.btn_enter.visible = false;
         }
         else
         {
            _mc.btn_enter.visible = true;
         }
      }
      
      private function onBtnEnterClick(param1:MouseEvent) : void
      {
         if(_loadingData)
         {
            return;
         }
         _loadingData = true;
         var _loc2_:TeamVO = _obj.team;
         ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
            "op":4,
            "back":onComplete,
            "dungeonId":_loc2_.dungeonId,
            "roomId":_loc2_.roomId
         });
      }
      
      private function onComplete() : void
      {
      }
      
      private function onBtnCloseClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().removeMediator("TeamViewMediator");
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
         if(_mc && _mc.btn_seed)
         {
            _mc.btn_close.removeEventListener("click",onBtnCloseClick);
            _mc.btn_enter.removeEventListener("click",onBtnEnterClick);
         }
         if(_mc && _mc.btn_tips)
         {
            _mc.btn_tips.removeEventListener("mouseOver",onover);
         }
         var _loc1_:TeamVO = _obj.team;
         ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
            "op":3,
            "back":null,
            "roomId":_loc1_.roomId
         });
         super.destroy();
      }
   }
}

