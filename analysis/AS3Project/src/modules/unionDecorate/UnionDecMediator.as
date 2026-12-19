package modules.unionDecorate
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.unionDecorate.model.UnionDecModelManager;
   import modules.unionDecorate.view.UnionDecLibMediator;
   import modules.unionDecorate.view.WoodShopFqgmMediator;
   import modules.unionDecorate.view.WoodShopGmzMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionDecMediator extends MediatorBasic
   {
      
      private var _viewer:UnionDecModule;
      
      private var param:Object;
      
      public function UnionDecMediator(param1:String = null, param2:Object = null)
      {
         NAME = "UnionDecMediator";
         super(NAME,param2);
      }
      
      public function init(param1:Object) : void
      {
         this.param = param1;
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as UnionDecModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         if(param == "lib")
         {
            _viewer.mainViewer.visible = false;
            facade.sendNotification("OPEN_UN_DEC_LIB");
         }
         else if(UnionDecModelManager.getIns().startDeList.length > 0)
         {
            _viewer.tabbarIndex = 0;
         }
         else
         {
            _viewer.tabbarIndex = 1;
         }
      }
      
      private function backFunction(param1:int) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1 == 0)
         {
            facade.sendNotification("OPEN_WOOD_SHOP_GMZ");
         }
         else
         {
            facade.sendNotification("OPEN_WOOD_SHOP_FQGM");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new UnionDecLibMediator("UN_DEC_LIB_MEDIATOR",_viewer));
         facade.registerMediator(new WoodShopGmzMediator("WOOD_SHOP_GMZ_MEDIATOR",_viewer));
         facade.registerMediator(new WoodShopFqgmMediator("WOOD_SHOP_FQGM_MEDIATOR",_viewer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case Const.CLOSE_MODULE:
               removeMySelf();
               break;
            case "UPDATE_CON":
               _viewer.updateGx();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.CLOSE_MODULE,"UPDATE_CON"];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("UN_DEC_LIB_MEDIATOR");
         facade.removeMediator("WOOD_SHOP_GMZ_MEDIATOR");
         facade.removeMediator("WOOD_SHOP_FQGM_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

