package modules.union.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnionIntroduceMediator extends Mediator
   {
      
      private var _viewer:UnionIntroduceView;
      
      protected var container:Sprite;
      
      public function UnionIntroduceMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnionIntroduceView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_change").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:RequestProxy = null;
         if(param1.currentTarget.name == "btn_close")
         {
            _viewer.removeFromParent();
         }
         else
         {
            _loc2_ = new RequestProxy();
            _loc2_.sendMessage("league.leagueHandler.changeInviteNotice",backFunction,{"inviteNotice":_viewer.data});
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         UnionModelManager.getIns().unionData.inviteNotice = _viewer.data;
         CreateComponent.createAutoWarnBar("修改成功");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNION_INTRODUCE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_UNION_INTRODUCE" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_change").removeEventListener("click",onClick);
         super.onRemove();
      }
   }
}

