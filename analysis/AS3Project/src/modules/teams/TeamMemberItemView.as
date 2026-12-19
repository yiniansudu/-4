package modules.teams
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.UserModelManager;
   import models.vo.TeamMemberVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.ViewerBasic;
   import viewers.entitys.man.RoleDisplay;
   
   public class TeamMemberItemView extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var memvo:TeamMemberVO;
      
      private var _roleDisplay:RoleDisplay;
      
      public function TeamMemberItemView(param1:Class, param2:TeamMemberVO)
      {
         var _loc8_:int = 0;
         var _loc6_:MovieClip = null;
         super();
         this.memvo = param2;
         _mc = new param1();
         addChild(_mc);
         _mc.txt_name = buildText(_mc.txt_name);
         _mc.txt_name.text = "" + memvo.name;
         _mc.mc_captain.visible = _mc.btn_kick.visible = false;
         if(memvo.isCaptain)
         {
            _mc.mc_captain.visible = true;
         }
         else if(UserModelManager.getIns().playerUserVo1.isCaptain)
         {
            _mc.btn_kick.visible = true;
         }
         _mc.btn_kick.addEventListener("click",onBtnKickClick);
         var _loc4_:Array = String(this.memvo.playerInfo.atkPoint).split("");
         var _loc9_:Number = 82;
         var _loc7_:Number = 257;
         var _loc3_:Class = _ass.getClass("team","num");
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc6_ = new _loc3_();
            _loc6_.mouseChildren = _loc6_.mouseEnabled = false;
            _loc6_.cacheAsBitmap = true;
            _loc6_.gotoAndStop(int(_loc4_[_loc8_]) + 1);
            addChild(_loc6_);
            _loc6_.x = _loc9_;
            _loc6_.y = _loc7_;
            _loc9_ += 16;
            _loc8_++;
         }
         _roleDisplay = new RoleDisplay();
         _roleDisplay.display.x = 110;
         _roleDisplay.display.y = 194;
         addChild(_roleDisplay.display);
         var _loc5_:UserVO = new UserVO();
         _loc5_.buildFromObject(this.memvo.playerInfo);
         _roleDisplay.showRoleId(_loc5_.charID,_loc5_);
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
      
      private function onBtnKickClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
            "op":6,
            "roomId":memvo.roomId,
            "targetPlayerId":memvo.playerId
         });
      }
      
      public function ping(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(this.memvo.playerId == param1.playerId)
         {
            _loc2_ = 1;
            if(param1.time <= 50)
            {
               _loc2_ = 1;
            }
            else if(param1.time > 50 && param1.time <= 100)
            {
               _loc2_ = 2;
            }
            else
            {
               _loc2_ = 3;
            }
            this._mc.mc_xh.gotoAndStop(_loc2_);
         }
      }
   }
}

