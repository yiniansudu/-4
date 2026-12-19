package modules.tiShenTuJian
{
   import modules.BasicMediator;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TiShenTuJianMediator extends BasicMediator
   {
      
      private var devLocal_viewer:TiShenTuJianModule;
      
      public function TiShenTuJianMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as TiShenTuJianModule;
         devLocal_viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:NeZhaNewProxy = new NeZhaNewProxy();
         var _loc3_:Object = param1.data;
         if(param1.dataType == "btn_goReward")
         {
            _loc2_.getReward(_loc3_);
         }
         else
         {
            _loc2_.goFight(_loc3_.battleId);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("NF_UPDATE_BUFF_SCENE");
         nameList.push("UPDATE_REWARD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "NF_UPDATE_BUFF_SCENE":
            case "UPDATE_REWARD":
               break;
            default:
               return;
         }
         devLocal_viewer.update();
      }
      
      override public function onRemove() : void
      {
         this.updateToolRight();
         super.onRemove();
      }
   }
}

