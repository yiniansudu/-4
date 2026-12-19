package modules.cloudLadder
{
   import modules.BasicModule;
   import modules.cloudLadder.model.CLDataVo;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.cloudLadder.view.CloudLadderBasic;
   import modules.cloudLadder.view.CloudLadderSpring;
   import modules.cloudLadder.view.CloudLadderSummer;
   import org.moon.event.MoonEvent;
   
   public class CloudLadderModule extends BasicModule
   {
      
      private var game:CloudLadderBasic;
      
      public function CloudLadderModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         var _loc1_:String = CloudLadderProxy.helpVo.type;
         switch(_loc1_)
         {
            case "spring":
               game = new CloudLadderSpring(_loc1_);
               break;
            case "summer":
               game = new CloudLadderSummer(_loc1_);
         }
         this.addChild(game);
         game.newAddEventListener("event-click",onClick);
         game.newAddEventListener("change",onClick);
         game.newAddEventListener("update",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override public function setInitData(param1:Object) : void
      {
         game.setInitData(param1);
      }
      
      public function updateFree() : void
      {
         game.updateFree();
      }
      
      public function initNextData() : void
      {
         game.initNextData();
      }
      
      public function openDiceView() : void
      {
         game.openDiceView();
      }
      
      public function startHandler(param1:Object) : void
      {
         game.startHandler(param1);
      }
      
      public function get remain() : int
      {
         return game.remain;
      }
      
      public function isFree() : Boolean
      {
         return game.isFree;
      }
      
      public function get vo() : CLDataVo
      {
         return game.vo;
      }
   }
}

