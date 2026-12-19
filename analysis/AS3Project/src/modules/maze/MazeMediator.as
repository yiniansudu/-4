package modules.maze
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.constants.Const;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.maze.model.MazeModelManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MazeMediator extends MediatorBasic
   {
      
      private var _viewer:MazeModule;
      
      public function MazeMediator(param1:String = null, param2:Object = null)
      {
         NAME = "MazeModule";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as MazeModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         this.checkTime();
      }
      
      private function backFunction(param1:int) : void
      {
         if(param1 == -1)
         {
            removeMySelf();
            return;
         }
         var _loc2_:RequestVO = new RequestVO("scene.playerSecondHandler.getTreasures",{"openNum":param1},backOpen);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function checkTime() : void
      {
         if(MazeModelManager.getIns().remainTime > 0)
         {
            _viewer.setItemId(0,0);
         }
      }
      
      private function backOpen(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         trace(param1);
         MazeModelManager.getIns().setData(param1);
         _viewer.setItemId(param1.itemId);
         if(param1.itemId > 0)
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemId = param1.itemId;
            _loc2_.num = 1;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
            facade.sendNotification(Const.UPDATE_TOP_BUTTON);
            facade.sendNotification("CMD_PROP_FLY_PACK",{
               "id":param1.itemId,
               "pos":_viewer.getBoxPoint()
            });
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            facade.removeMediator(NAME);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         super.onRemove();
      }
   }
}

