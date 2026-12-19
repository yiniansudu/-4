package modules.union.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import modules.union.model.UnionModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnionSetApplyMediator extends Mediator
   {
      
      private var _viewer:UnionSetApplyView;
      
      protected var container:Sprite;
      
      public function UnionSetApplyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnionSetApplyView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_sure").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:RequestProxy = null;
         if(param1.currentTarget.name == "btn_close")
         {
            _viewer.removeFromParent();
         }
         else if(_viewer.hasChange)
         {
            _loc2_ = new RequestProxy();
            _loc2_.sendMessage("scene.leagueHandler.leagueSetting",getSetApplyBack,_viewer.param);
         }
      }
      
      protected function getSetApplyBack(param1:Object) : void
      {
         UnionModelManager.getIns().personData.totalContribution = param1.totalContribution;
         _viewer.alert(0,"设置成功");
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SETAPPLY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_SETAPPLY" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_sure").removeEventListener("click",onClick);
         super.onRemove();
      }
   }
}

