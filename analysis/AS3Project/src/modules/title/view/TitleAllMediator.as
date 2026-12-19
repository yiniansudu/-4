package modules.title.view
{
   import flash.display.Sprite;
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleVo;
   import models.vo.players.Equipment;
   import models.vo.players.UpdateVo;
   import modules.title.model.TitleModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TitleAllMediator extends Mediator
   {
      
      private var _viewer:TitleAllView;
      
      private var container:Sprite;
      
      public function TitleAllMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new TitleAllView();
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:Equipment = null;
         var _loc6_:TitleVo = null;
         var _loc3_:int = UserModelManager.getIns().getCurretPlayerInfo().pNum;
         var _loc2_:Number = _viewer.currentVo.id;
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            if(_loc3_ == 1)
            {
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().p2.equipments;
            }
            else
            {
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().p1.equipments;
            }
            if(_loc4_ && _loc4_.title)
            {
               _loc6_ = ItemVoManager.getIns().getTitleVoById(_loc4_.title.id);
               if(_loc6_.nextTitle == _loc2_)
               {
                  CreateComponent.createAutoWarnBar("请脱下称号后再升级");
                  return;
               }
            }
         }
         var _loc5_:RequestVO = new RequestVO("scene.equipHandler.activateTitle",{
            "id":_loc2_,
            "pNum":_loc3_
         },backFunction);
         facade.sendNotification("cmdRequestServer",_loc5_);
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         trace(param1);
         TitleModelManager.getIns().pushTitleStatus(param1);
         facade.sendNotification("TITLE_ALL_COLLECT");
         CreateComponent.createAutoWarnBar("恭喜你激活成功");
         if(param1.itemId && param1.itemId > 0)
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemId = param1.itemId;
            _loc2_.num = param1.needNum;
            _loc2_.type = 2;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         if(param1.buffs)
         {
            BuffSceneManager.getIns().data = param1;
            facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         }
         _viewer.update();
         facade.sendNotification("UPDATE_ACTIVE_TITLE",param1.title.id);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TITLE_ALL","REMOVE_TITLE","UPDATE_ALL_TITLE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TITLE_ALL":
               container.addChild(_viewer);
               _viewer.update();
               _viewer.seek(param1.getBody());
               break;
            case "REMOVE_TITLE":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
               break;
            case "UPDATE_ALL_TITLE":
               _viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

