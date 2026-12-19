package modules.unionDecorate.view
{
   import flash.display.Sprite;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.WoodShopVo;
   import modules.union.model.UnionModelManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WoodShopFqgmMediator extends Mediator
   {
      
      private var _viewer:WoodShopFqgmView;
      
      private var container:Sprite;
      
      private var param:Object;
      
      public function WoodShopFqgmMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new WoodShopFqgmView();
         _viewer.newAddEventListener("league.leagueHandler.startBuyDecorate",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         param = param1.data;
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.sendMessage(param.type == 1 ? "league.leagueHandler.startBuyDecorate" : "scene.leagueHandler.startBuyDecorate",onBackCon,param);
      }
      
      private function onBackCon(param1:Object) : void
      {
         var _loc2_:RequestProxy = null;
         var _loc3_:WoodShopVo = ItemVoManager.getIns().getWoodShopVoById(param.id);
         if(_loc3_.devoteType == 2)
         {
            _loc2_ = new RequestProxy();
            _loc2_.updateSaveData({"removeItems":[_loc3_.removeItem]});
         }
         Unify.alert(0,"发起购买成功，请邀请你的盟员一起来购买");
         UnionModelManager.getIns().personData.totalContribution = param1.totalContribution;
         facade.sendNotification("UPDATE_CON");
      }
      
      private function onBackFun(param1:Object) : void
      {
         trace(param1);
         if(_viewer.parent)
         {
            _viewer.updateItem(param1.singleDeList.id);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WOOD_SHOP_FQGM","CLOSE_VIEW","NF_UNION_BUY_DECORATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WOOD_SHOP_FQGM":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CLOSE_VIEW":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
               break;
            case "NF_UNION_BUY_DECORATE":
               onBackFun(param1.getBody());
         }
      }
   }
}

