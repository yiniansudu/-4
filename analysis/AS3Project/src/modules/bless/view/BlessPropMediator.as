package modules.bless.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.bless.model.BlessModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BlessPropMediator extends Mediator
   {
      
      private var _viewer:BlessPropView;
      
      private var container:Sprite;
      
      public function BlessPropMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new BlessPropView();
         _viewer.getBtn("btn_send").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerFourthHandler.upgradeBless",_viewer.data,backFun);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function backFun(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UpdateVo = null;
         trace(param1);
         _loc3_ = 0;
         while(_loc3_ < param1.useItems.length)
         {
            _loc2_ = new UpdateVo();
            _loc2_.setItemId(param1.useItems[_loc3_].id,param1.useItems[_loc3_].count,2);
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
            _loc3_++;
         }
         _loc2_ = new UpdateVo();
         _loc2_.setItemId(param1.addItem.id,param1.addItem.count,0);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         CreateComponent.createAutoWarnBar("进阶守护成功");
         BlessModelManager.getIns().updatePropId();
         facade.sendNotification("UPDATE");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BLESS_PROP","CLOSE_OTHER","UPDATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_OTHER":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
               break;
            case "OPEN_BLESS_PROP":
               container.addChild(_viewer);
               break;
            case "UPDATE":
               _viewer.updateProp();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_send").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

