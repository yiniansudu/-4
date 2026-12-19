package modules.bless.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BlessBuffMediator extends Mediator
   {
      
      private var _viewer:BlessBuffView;
      
      private var container:Sprite;
      
      public function BlessBuffMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new BlessBuffView();
         _viewer.getBtn("btn_send").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerFourthHandler.getBless",_viewer.data,backFun);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function backFun(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("CMD_GET_REWARD",param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.useItem.id,param1.useItem.count,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _viewer.update();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BLESS_BUFF","CLOSE_OTHER","UPDATE"];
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
            case "OPEN_BLESS_BUFF":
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

