package models.managers
{
   import flash.geom.Point;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.basic.BasicView;
   import modules.basic.BasicViewRoleHead;
   import org.moon.event.MoonEvent;
   
   public class ClickRoleHead extends BasicView
   {
      
      private static var _userVo:UserVO;
      
      public static var playerInfo:PlayerInfoVO;
      
      private static var _heart:int = 0;
      
      private var roleHead:BasicViewRoleHead;
      
      public function ClickRoleHead()
      {
         super();
      }
      
      public static function setUserVo(param1:UserVO) : void
      {
         _userVo = param1;
      }
      
      public static function get userVo() : UserVO
      {
         return _userVo;
      }
      
      public static function set pNum(param1:int) : void
      {
         _userVo = param1 == 1 ? playerInfo.p1 : playerInfo.p2;
      }
      
      public static function get pNum() : int
      {
         return userVo == playerInfo.p1 ? 1 : 2;
      }
      
      public static function setHeart(param1:*) : void
      {
         _heart = param1;
      }
      
      public static function get heart() : int
      {
         return _heart;
      }
      
      public static function initData() : void
      {
         _heart = 0;
         setUserVo(playerInfo.p1);
      }
      
      public function addLeftTop() : void
      {
         roleHead = new BasicViewRoleHead();
         roleHead.createRoleHead(new Point(5,5),new Point(120,5));
         roleHead.newAddEventListener("event-click",onClick);
         this.addChild(roleHead);
      }
      
      public function addLeftCenter() : void
      {
         roleHead = new BasicViewRoleHead();
         roleHead.createRoleHead(new Point(5,180),new Point(5,300));
         roleHead.newAddEventListener("event-click",onClick);
         this.addChild(roleHead);
      }
      
      public function initPlayerHeadP1(param1:Number = 5, param2:Number = 5) : void
      {
         roleHead = new BasicViewRoleHead();
         roleHead.initPlayerHeadP1(new Point(param1,param2));
         roleHead.newAddEventListener("event-click",onClickHead);
         this.addChild(roleHead);
      }
      
      protected function onClickHead(param1:MoonEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("CLICK_ROLE_HEAD");
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         setUserVo(param1.data == 0 ? playerInfo.p1 : playerInfo.p2);
         ApplicationFacade.getInstance().sendNotification("CHANGE_ROLE_HEAD");
      }
      
      public function set tabbarIndex(param1:int) : void
      {
         roleHead && (roleHead.tabbarIndex = param1);
      }
      
      override public function dispose() : void
      {
         if(roleHead)
         {
            roleHead.removeFromParent(true);
            roleHead = null;
         }
      }
   }
}

