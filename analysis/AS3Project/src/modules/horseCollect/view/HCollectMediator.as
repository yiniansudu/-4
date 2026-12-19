package modules.horseCollect.view
{
   import com.ywxgame.models.manager.HorseCollectManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.horseCollect.model.HCollectProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HCollectMediator extends EventMediator
   {
      
      protected var viewer:HCollectView = new HCollectView();
      
      protected var proxy:HCollectProxy;
      
      protected var index:int = 0;
      
      public function HCollectMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("HorseElfProxy") as HCollectProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var data:Object;
         var e:MoonEvent = param1;
         var name:String = String(e.dataType);
         index = Number(e.data);
         viewer.index = index;
         HorseCollectManager.getIns().addIndex(index);
         switch(name)
         {
            case "btn_close":
               break;
            case "btn_add_pet":
               facade.sendNotification("OPEN_P_SEL_PET",index);
               break;
            case "btn_add_prop":
               if(HorseCollectManager.getIns().hasSelecthorseByIndex(index))
               {
                  facade.sendNotification("OPEN_P_SEL_PROP",index);
               }
               else
               {
                  viewer.alert(0,"请先选择坐骑");
               }
               break;
            case "btn_get":
               proxy.getReward({
                  "pos":index,
                  "type":0
               });
               break;
            case "btn_get_doubble":
               data = serverData;
               proxy.againSure(0,Unify.tip(315,[HorseCollectManager.getIns().helpVo.triplecollectPointTicket,data.prop.name,data.prop.tripleCollectNum])).backFunction = function():void
               {
                  proxy.getReward({
                     "pos":index,
                     "type":1
                  });
               };
               break;
            case "btn_remove_cd":
               data = serverData;
               proxy.againSure(0,Unify.tip(314,[HorseCollectManager.getIns().getCdTicket(index),data.prop.name,data.prop.collectNum])).backFunction = function():void
               {
                  proxy.removeCd({"pos":index});
               };
               break;
            case "btn_start":
               if(HorseCollectManager.getIns().everyNumber <= 0)
               {
                  proxy.alert(0,"今日次数已用完");
                  return;
               }
               if(HorseCollectManager.getIns().checkIsCollect(index))
               {
                  proxy.collect(HorseCollectManager.getIns().getHorseProp(index));
                  HorseCollectManager.getIns().removeIndex(index);
               }
         }
      }
      
      private function get serverData() : Object
      {
         var _loc1_:Object = HorseCollectManager.getIns().getHorsePropServer(index);
         return _loc1_.data;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_P_COLLECT","CLOSE_VIEW","ADD_PET","ADD_PROP","UPDATE_COLLECT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_P_COLLECT":
               _loc2_.addChild(viewer);
               break;
            case "ADD_PET":
               HorseCollectManager.getIns().addhorse(index,_loc2_);
               viewer.addPet();
               break;
            case "ADD_PROP":
               HorseCollectManager.getIns().addProp(index,_loc2_);
               viewer.addProp();
               break;
            case "UPDATE_COLLECT":
               viewer.update();
         }
      }
   }
}

