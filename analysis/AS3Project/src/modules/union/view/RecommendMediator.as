package modules.union.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import modules.union.model.UnionModelManager;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RecommendMediator extends Mediator
   {
      
      private var _viewer:RecommendView;
      
      private var container:Sprite;
      
      public function RecommendMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new RecommendView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_sure").addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
            case "btn_sure":
               this.onSend();
         }
      }
      
      private function onSend() : void
      {
         var proxy:RequestProxy = new RequestProxy();
         proxy.againSure(0,_viewer.tips).backFunction = function():void
         {
            _viewer.removeFromParent();
            proxy.sendMessageSPW("scene.leagueHandler.setRecommendLeagueList",function(param1:Object):void
            {
               proxy.alert(0,"推荐成功");
               Unify.updateGem(param1);
               UnionModelManager.getIns().unionData.recommendNum = param1.time;
               facade.sendNotification("UPDATE_RECOMMEND");
            },{"index":_viewer.tabbarIndex});
         };
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RECOMMEND"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_RECOMMEND" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_sure").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

