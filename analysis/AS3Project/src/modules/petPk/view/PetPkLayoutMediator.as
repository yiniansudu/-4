package modules.petPk.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.petPk.model.PetPkModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetPkLayoutMediator extends Mediator
   {
      
      private var _viewer:PetPkLayoutView;
      
      private var container:Sprite;
      
      public function PetPkLayoutMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PetPkLayoutView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_qd").addEventListener("click",onClick);
         _viewer.getBtn("btn_gx").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.saveClientStore",{
            "key":"petArena",
            "value":_viewer.entityIds
         });
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc4_:RequestVO = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
            case "btn_qd":
               onSendMessage(null);
               facade.sendNotification("UPDATE_FIGHT");
               _viewer.removeFromParent();
               break;
            case "btn_gx":
               _loc3_ = _viewer.entityIds;
               if(_loc3_.length < 3)
               {
                  CreateComponent.createAutoWarnBar("需要有3只宠物上阵才能更新");
                  return;
               }
               _loc4_ = new RequestVO(PetPkModelManager.ARENA_UPDATE_FIGHT,{"eIdArray":_loc3_},backUpdateFightFunction);
               facade.sendNotification("cmdRequestServer",_loc4_);
               onSendMessage(null);
         }
      }
      
      private function backUpdateFightFunction(param1:Object) : void
      {
         facade.sendNotification("UPDATE_FIGHT");
         _viewer.removeFromParent();
         CreateComponent.createAutoWarnBar("战力更新成功");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_LAYOUT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_LAYOUT" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

