package modules.union.view
{
   import flash.events.MouseEvent;
   import models.managers.BuffSceneManager;
   import models.proxys.RequestProxy;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionWelfareMediator extends UnionBasicMediator
   {
      
      public function UnionWelfareMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new UnionWelfareView();
         _viewer.getBtn("btn_sure").addEventListener("click",onClick);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "CLOSE_MAIN")
         {
            _viewer.removeFromParent();
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         _viewer.addCover(1);
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.sendMessage("scene.leagueHandler.getLeagueWelfare",backFunction,UnionWelfareView(_viewer).param);
      }
      
      private function backFunction(param1:Object) : void
      {
         CreateComponent.createAutoWarnBar("领取成功");
         if(param1.contribution)
         {
            UnionModelManager.getIns().personData.totalContribution = param1.contribution;
         }
         UnionModelManager.getIns().personData.unionBuffDayNum++;
         UnionWelfareView(_viewer).update();
         BuffSceneManager.getIns().updateBattle(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_UNION_WELFARE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_UNION_WELFARE" === _loc2_)
         {
            container.addChild(_viewer);
            UnionWelfareView(_viewer).initData();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_sure").removeEventListener("click",onClick);
         super.onRemove();
      }
   }
}

