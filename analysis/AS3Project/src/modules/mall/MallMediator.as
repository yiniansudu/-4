package modules.mall
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.constants.Const;
   import models.managers.PlatformManager;
   import modules.MediatorBasic;
   import modules.mall.model.MallModelManager;
   import modules.mall.view.MallBattleMediator;
   import modules.mall.view.MallDiscountMediator;
   import modules.mall.view.MallFashionMediator;
   import modules.mall.view.MallGiftBagMediator;
   import modules.mall.view.MallHorseMediator;
   import modules.mall.view.MallItemMediator;
   import modules.mall.view.MallPetMediator;
   import modules.mall.view.MallRecommendMediator;
   import modules.mall.view.MallTimeMediator;
   import modules.mall.view.MallWingMediator;
   import modules.mall.view.PlayerShowMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MallMediator extends MediatorBasic
   {
      
      private var _viewer:MallModule;
      
      public var mallType:int = 0;
      
      public function MallMediator(param1:String = null, param2:Object = null)
      {
         NAME = "MallMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as MallModule;
         MallModelManager.getIns().updateMallVo();
         super.onRegister();
         if(mallType == 0)
         {
            _viewer.backFunction = openViewHandler;
            _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
            _viewer.getBtn("btn_cz").addEventListener("click",onSendMessage);
            _viewer.newAddEventListener("event-click",onSeek);
         }
         else if(mallType == 1)
         {
            _viewer.hideMainContent();
            facade.registerMediator(new MallGiftBagMediator("MALL_GIFT_BAG_MEDIATOR",_viewer));
            facade.sendNotification("OPEN_MALL_GIFT_BAG");
         }
         else if(mallType == 2)
         {
            _viewer.hideMainContent();
            facade.registerMediator(new MallTimeMediator("MALL_TIME_MEDIATOR",_viewer));
            facade.sendNotification("OPEN_MALL_TIME_MEDIATOR");
         }
      }
      
      protected function onSeek(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         prepareView(0);
         facade.sendNotification("OPEN_MALL_SEEK",param1.data.name);
      }
      
      private static const TAB_MEDIATORS:Array = ["MALL_RECOMMEND_MEDIATOR","MALL_ITEM_MEDIATOR","MALL_FASHION_MEDIATOR",
         "MALL_HORSE_MEDIATOR","MALL_PET_MEDIATOR","MALL_BATTLE_MEDIATOR","MALL_DISCOUNT_MEDIATOR","MALL_WING_MEDIATOR"];

      private function prepareView(tab:int) : void
      {
         if(tab < 0 || tab >= TAB_MEDIATORS.length)
         {
            return;
         }
         var name:String = TAB_MEDIATORS[tab];
         if(!facade.hasMediator(name))
         {
            switch(tab)
            {
               case 0: facade.registerMediator(new MallRecommendMediator(name,_viewer)); break;
               case 1: facade.registerMediator(new MallItemMediator(name,_viewer)); break;
               case 2: facade.registerMediator(new MallFashionMediator(name,_viewer)); break;
               case 3: facade.registerMediator(new MallHorseMediator(name,_viewer)); break;
               case 4: facade.registerMediator(new MallPetMediator(name,_viewer)); break;
               case 5: facade.registerMediator(new MallBattleMediator(name,_viewer)); break;
               case 6: facade.registerMediator(new MallDiscountMediator(name,_viewer)); break;
               case 7: facade.registerMediator(new MallWingMediator(name,_viewer)); break;
            }
         }
         if((tab == 2 || tab == 7) && !facade.hasMediator("PLAYER_SHOW_MEDIATOR"))
         {
            facade.registerMediator(new PlayerShowMediator("PLAYER_SHOW_MEDIATOR",_viewer));
         }
      }

      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case Const.CLOSE_MODULE:
               removeMySelf();
               break;
            case "UPDATE_POINT_TICKET":
            case "NF_UPDATE_POINT_TICKET":
               _viewer.update();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_POINT_TICKET","NF_UPDATE_POINT_TICKET",Const.CLOSE_MODULE];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_cz":
               PlatformManager.getIns().goTopUp();
         }
      }
      
      private function openViewHandler(param1:int) : void
      {
         MallModelManager.getIns().updateMallVo();
         facade.sendNotification("CLOSE_VIEW");
         prepareView(param1);
         switch(param1)
         {
            case 0:
               facade.sendNotification("OPEN_MALL_RECOMMEND");
               break;
            case 1:
               facade.sendNotification("OPEN_MALL_ITEM");
               break;
            case 2:
               facade.sendNotification("OPEN_MALL_FASHION");
               break;
            case 3:
               facade.sendNotification("OPEN_MALL_HORSE");
               break;
            case 4:
               facade.sendNotification("OPEN_MALL_PET");
               break;
            case 5:
               facade.sendNotification("OPEN_BATTLE");
               break;
            case 6:
               facade.sendNotification("OPEN_DISCOUNT");
               break;
            case 7:
               facade.sendNotification("OPEN_MALL_WING");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("MALL_FASHION_MEDIATOR");
         facade.removeMediator("MALL_WING_MEDIATOR");
         facade.removeMediator("MALL_ITEM_MEDIATOR");
         facade.removeMediator("MALL_HORSE_MEDIATOR");
         facade.removeMediator("MALL_RECOMMEND_MEDIATOR");
         facade.removeMediator("MALL_PET_MEDIATOR");
         facade.removeMediator("MALL_GIFT_BAG_MEDIATOR");
         facade.removeMediator("MALL_TIME_MEDIATOR");
         facade.removeMediator("MALL_DISCOUNT_MEDIATOR");
         facade.removeMediator("MALL_BATTLE_MEDIATOR");
         facade.removeMediator("PLAYER_SHOW_MEDIATOR");
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cz").removeEventListener("click",onSendMessage);
         _viewer.newRemoveEventListener("event-click",onSeek);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

