package modules.shop
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.shop.model.ShopModelManager;
   import modules.shop.view.ShopArenaMediator;
   import modules.shop.view.ShopChildMediator;
   import modules.shop.view.ShopFishMediator;
   import modules.shop.view.ShopGksdMediator;
   import modules.shop.view.ShopHdsdMediator;
   import modules.shop.view.ShopMidMediator;
   import modules.shop.view.ShopNianShouMediator;
   import modules.shop.view.ShopPetMediator;
   import modules.shop.view.ShopShareMediator;
   import modules.shop.view.ShopStoneMediator;
   import modules.shop.view.ShopTreeDayMediator;
   import modules.shop.view.ShopUnionMediator;
   import modules.shop.view.ShopWsjMediator;
   import modules.shop.view.ShopXHJFMediator;
   import modules.shop.view.ShopZMHYMediator;
   import modules.union.UnionMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShopMediator extends MediatorBasic
   {
      
      private var _viewer:ShopModule;
      
      public var type:int = 0;
      
      public function ShopMediator(param1:String = null, param2:Object = null)
      {
         NAME = "ShopMediator";
         Unify.showTime(0,"开启商店时间");
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as ShopModule;
         _viewer.alpha = 0;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ptsd").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_smsd").addEventListener("click",onSendMessage);
         openType();
      }
      
      private function openType() : void
      {
         var _loc1_:RequestVO = null;
         if(type == 0 || type == 101)
         {
            _loc1_ = new RequestVO("scene.itemHandler.enterSecretShop",{},backShopItemData);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
         else
         {
            _viewer.alpha = 1;
            _viewer.viewVisible = false;
            ShopModelManager.getIns().shopType = type;
            if(type == 1)
            {
               facade.sendNotification("OPEN_SHOP_CHILD",1);
            }
            else if(type == 2)
            {
               facade.registerMediator(new ShopArenaMediator("SHOP_ARENA_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_ARENA");
            }
            else if(type == 3)
            {
               facade.registerMediator(new ShopUnionMediator("SHOP_UNION_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_UNION");
            }
            else if(type == 4)
            {
               facade.registerMediator(new ShopMidMediator("SHOP_MID_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_MID");
            }
            else if(type == 5)
            {
               facade.registerMediator(new ShopWsjMediator("SHOP_WSJ_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_WSJ");
            }
            else if(type == 6)
            {
               facade.registerMediator(new ShopPetMediator("SHOP_PET_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_PET");
            }
            else if(type == 7)
            {
               facade.registerMediator(new ShopHdsdMediator("SHOP_HDSD_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_HDSD");
            }
            else if(type == 8)
            {
               facade.registerMediator(new ShopGksdMediator("SHOP_GKSD_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_GKSD");
            }
            else if(type == 10)
            {
               facade.registerMediator(new ShopStoneMediator("SHOP_STONE_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_STONE");
            }
            else if(type == 11)
            {
               facade.registerMediator(new ShopNianShouMediator("SHOP_NIANSHOU_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_NIANSHOU");
            }
            else if(type == 14)
            {
               facade.registerMediator(new ShopZMHYMediator("SHOP_ZMHY_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_ZMHY");
            }
            else if(type == 15)
            {
               facade.registerMediator(new ShopXHJFMediator("SHOP_XHJF_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_XHJF");
            }
            else if(type == 19)
            {
               facade.registerMediator(new ShopTreeDayMediator("SHOP_TREE_DAY_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_TREE_DAY");
            }
            else if(type == 21)
            {
               facade.registerMediator(new ShopFishMediator("SHOP_FISH_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_FISH");
            }
            else
            {
               facade.registerMediator(new ShopShareMediator("SHOP_SHARE_MEDIATOR",_viewer));
               facade.sendNotification("OPEN_SHOP_SHARE",type);
            }
         }
         Unify.showTime(1,"开启商店时间");
      }
      
      private function backShopItemData(param1:Object) : void
      {
         _viewer.alpha = 1;
         ShopModelManager.getIns().secretStallNum = param1.secretStallNum;
         ShopModelManager.getIns().blackMarket = param1.blackMarket;
         ShopModelManager.getIns().shopItemData = param1.stallData;
         facade.sendNotification("GET_DATA");
         ShopModelManager.getIns().shopType = 0;
         if(type == 101)
         {
            facade.sendNotification("OPEN_SHOP_CHILD",101);
            _viewer.viewVisible = false;
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new ShopChildMediator("SHOP_CHILD_MEDIATOR",_viewer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_SHOPMAIN" === _loc2_)
         {
            if(param1.getBody() == "no")
            {
               canStartGame = false;
            }
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_SHOPMAIN"];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_ptsd":
               facade.sendNotification("OPEN_SHOP_CHILD",0);
               _viewer.viewVisible = false;
               break;
            case "btn_smsd":
               facade.sendNotification("OPEN_SHOP_CHILD",101);
               _viewer.viewVisible = false;
         }
      }
      
      override protected function pauseGame() : void
      {
         var _loc1_:UnionMediator = facade.retrieveMediator(UnionMediator.MName) as UnionMediator;
         if(_loc1_ == null)
         {
            super.pauseGame();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("SHOP_CHILD_MEDIATOR");
         facade.removeMediator("SHOP_ARENA_MEDIATOR");
         facade.removeMediator("SHOP_UNION_MEDIATOR");
         facade.removeMediator("SHOP_MID_MEDIATOR");
         facade.removeMediator("SHOP_WSJ_MEDIATOR");
         facade.removeMediator("SHOP_PET_MEDIATOR");
         facade.removeMediator("SHOP_HDSD_MEDIATOR");
         facade.removeMediator("SHOP_GKSD_MEDIATOR");
         facade.removeMediator("SHOP_STONE_MEDIATOR");
         facade.removeMediator("SHOP_NIANSHOU_MEDIATOR");
         facade.removeMediator("SHOP_SHARE_MEDIATOR");
         facade.removeMediator("SHOP_ZMHY_MEDIATOR");
         facade.removeMediator("SHOP_XHJF_MEDIATOR");
         facade.removeMediator("SHOP_TREE_DAY_MEDIATOR");
         facade.removeMediator("SHOP_FISH_MEDIATOR");
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ptsd").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_smsd").removeEventListener("click",onSendMessage);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

