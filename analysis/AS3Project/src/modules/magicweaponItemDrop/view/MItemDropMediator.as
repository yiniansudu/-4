package modules.magicweaponItemDrop.view
{
   import flash.display.Sprite;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MItemDropMediator extends EventMediator
   {
      
      protected var viewer:MItemDropView = new MItemDropView();
      
      public function MItemDropMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = viewer.vo.dungeonId;
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc3_);
         if(!_loc2_.getCanEnter_level(true))
         {
            return;
         }
         if(!_loc2_.getCanEnter_dungeonProp(true))
         {
            return;
         }
         if(!_loc2_.getCanEnter_equips(true))
         {
            return;
         }
         if(!_loc2_.getCanEnter_prevLevel(true))
         {
            return;
         }
         if(!_loc2_.getCanEnter_dailyCount(false))
         {
            _loc4_ = _loc2_.ticket;
            if(_loc2_.remainNum <= 0)
            {
               facade.sendNotification("AGAIN_FIGHT",{
                  "copyId":_loc3_,
                  "YB":_loc4_
               });
            }
            return;
         }
         facade.sendNotification("cmdCreateBattle",_loc3_,"-1");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_MITEM" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
   }
}

