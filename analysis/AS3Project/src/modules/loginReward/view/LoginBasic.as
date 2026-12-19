package modules.loginReward.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   import modules.loginReward.iface.ILogin;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   
   public class LoginBasic extends BasicView implements ILogin
   {
      
      protected var onePageNum:int;
      
      protected var datas:Array;
      
      protected var btnClose:SimpleButton;
      
      protected var btnGetReward:SimpleButton;
      
      protected var propBody:PropBody;
      
      protected var light:MovieClip;
      
      protected var propMessage:PropMessage;
      
      public var closeHandler:Function;
      
      public var getRewardHandler:Function;
      
      public var goShopHandler:Function;
      
      public var goRechargeHandler:Function;
      
      public var routeHandler:Function;
      
      public function LoginBasic()
      {
         this.moduleName = "loginReward";
         super();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnClose)
         {
            callClose();
         }
      }
      
      public function callClose() : void
      {
         if(Boolean(closeHandler))
         {
            closeHandler();
         }
      }
      
      public function callGetReward() : void
      {
         if(Boolean(getRewardHandler))
         {
            getRewardHandler();
         }
      }
      
      public function callGoShop() : void
      {
         if(Boolean(goShopHandler))
         {
            goShopHandler();
         }
      }
      
      public function callGoRecharge() : void
      {
         if(Boolean(goRechargeHandler))
         {
            goRechargeHandler();
         }
      }
      
      public function buyItem(param1:int, param2:int) : void
      {
         var _loc3_:Object = null;
         if(Boolean(routeHandler))
         {
            _loc3_ = {
               "type":"buy_mall",
               "buyList":[{
                  "id":param1,
                  "count":param2
               }]
            };
            routeHandler(_loc3_);
         }
      }
      
      public function update() : void
      {
      }
      
      override public function dispose() : void
      {
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage = null;
         }
         super.dispose();
      }
   }
}

