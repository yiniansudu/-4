package modules.title.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import modules.title.model.TitleModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TitleActiveMediator extends Mediator
   {
      
      private var _viewer:TitleActiveView;
      
      private var container:Sprite;
      
      public function TitleActiveMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new TitleActiveView();
         _viewer.getBtn("btn_equip").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_unequip").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         if(checkNoDo)
         {
            if(_viewer.currentVo && _viewer.currentVo.replace == -1)
            {
               CreateComponent.createAutoWarnBar(_viewer.currentVo.name + "称号不能在副本中替换");
               return;
            }
            if(_viewer.bodyTitle && _viewer.bodyTitle.replace == -1)
            {
               CreateComponent.createAutoWarnBar(_viewer.bodyTitle.name + "称号不能在副本中替换");
               return;
            }
         }
         var _loc2_:Object = {
            "id":_viewer.currentVo.id,
            "pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum
         };
         var _loc3_:RequestVO = new RequestVO("scene.equipHandler.equipTitle1",_loc2_,backFunction);
         if(param1.currentTarget == _viewer.getBtn("btn_equip"))
         {
            _loc3_.param.unEquip = 1;
         }
         else
         {
            _loc3_.param.unEquip = 0;
            _loc3_.param.pNum = _viewer.currentVo.status;
         }
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function get checkNoDo() : Boolean
      {
         var _loc1_:LevelConfigVO = null;
         if(GameData.playerIsInTown == false)
         {
            _loc1_ = BattleModelManager.getIns().levelInfo;
            if(_loc1_.id == 1004 || _loc1_.id == 1007)
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:ItemVo = null;
         trace(param1);
         TitleModelManager.getIns().changeTitleStatus(param1.id,param1.status);
         if(param1.status == 0)
         {
            UserModelManager.getIns().getCurretPlayerInfo().removeBodyById(param1.id,param1.pNum);
         }
         else
         {
            if(param1.oldTitleId)
            {
               TitleModelManager.getIns().changeTitleStatus(param1.oldTitleId,0);
               UserModelManager.getIns().getCurretPlayerInfo().removeBodyById(param1.oldTitleId,param1.pNum);
            }
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().titleBag.hasItemById(param1.id);
            UserModelManager.getIns().getCurretPlayerInfo().addBodyItemByVo(_loc2_,param1.pNum);
         }
         TitleModelManager.getIns().setTitleBuff1(param1);
         facade.sendNotification("nfPlayerChangeFashion",param1.pNum);
         _viewer.showP1P2Icon();
         _viewer.changeStatus(param1.status);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TITLE_ACTIVE","REMOVE_TITLE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TITLE_ACTIVE":
               container.addChild(_viewer);
               _viewer.update();
               _viewer.seek(param1.getBody());
               break;
            case "REMOVE_TITLE":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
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

