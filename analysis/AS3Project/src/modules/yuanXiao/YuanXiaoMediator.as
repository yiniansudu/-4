package modules.yuanXiao
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import modules.MediatorBasic;
   import modules.activity.model.ActivityModelManager;
   import modules.utils.CreateComponent;
   import modules.yuanXiao.model.YXRequestProxy;
   import modules.yuanXiao.view.YuanXiaoResultView;
   import modules.yuanXiao.view.YuanXiaoTitleMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class YuanXiaoMediator extends MediatorBasic
   {
      
      private var _viewer:YuanXiaoModule;
      
      private var proxy:YXRequestProxy;
      
      private var isAnswerOpen:Boolean;
      
      private var isShopOpen:Boolean;
      
      private var result:YuanXiaoResultView;
      
      public function YuanXiaoMediator(param1:String = null, param2:Object = null)
      {
         NAME = "YuanXiaoMediator";
         super(NAME,param2);
         isAnswerOpen = ActivityModelManager.getIns().activityIsOpenById(220);
         isShopOpen = ActivityModelManager.getIns().activityIsOpenById(221);
         result = new YuanXiaoResultView();
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as YuanXiaoModule;
         super.onRegister();
         _viewer.isOpen(isAnswerOpen);
         addSimpleteButtonEvent();
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new YXRequestProxy("PROXY_REQUEST");
         facade.registerProxy(proxy);
         facade.registerMediator(new YuanXiaoTitleMediator("YX_TITLE_MEDIATOR",_viewer));
         requestData();
      }
      
      private function requestData() : void
      {
         _viewer.visible = false;
         proxy.request();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_DATA":
               _viewer.visible = true;
               _viewer.setData(param1.getBody());
               break;
            case "OPEN_YX_RESULT":
               _viewer.addChild(result);
               result.setData(param1.getBody());
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               proxy.buyNum();
               break;
            case "CLOSE_SHOPMAIN":
               proxy.updateCoin();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_DATA");
         nameList.push("OPEN_YX_RESULT");
         nameList.push("NF_SECOND_PASSWORD_COMPLETE");
         nameList.push("CLOSE_SHOPMAIN");
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var str:String;
         var index:int;
         var e:MouseEvent = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_yxsd":
               if(isShopOpen)
               {
                  proxy.openShop();
               }
               else
               {
                  CreateComponent.createAutoWarnBar("活动结束");
               }
               break;
            case "btn_add":
               str = "你确定花费" + _viewer.buyMoney + "点券增加3次猜谜";
               CreateComponent.createSecondPassWordInput(str,proxy.buyNum);
               break;
            default:
               if(_viewer.remainNum > 0)
               {
                  index = int(btn.name.split("_")[1]) - 1;
                  _viewer.play(index);
                  setTimeout((function():*
                  {
                     var delay:Function;
                     return delay = function():void
                     {
                        facade.sendNotification("OPEN_YX_TITLE");
                     };
                  })(),200);
               }
               else
               {
                  CreateComponent.createAutoWarnBar("次数已用完");
               }
         }
      }
      
      override public function onRemove() : void
      {
         removeSimpleteButtonEvent();
         facade.removeMediator("YX_TITLE_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

