package modules.union.view
{
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionCampMediator extends UnionBasicMediator
   {
      
      public function UnionCampMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new UnionCampView();
         _viewer.getBtn("btn_qd").addEventListener("click",onClick);
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var campId:int;
         var itemVo:ItemVo;
         var name:String;
         var warnBar:WarnBar;
         var e:MouseEvent = param1;
         if(e.currentTarget == _viewer.getBtn("btn_close"))
         {
            _viewer.removeFromParent();
         }
         else
         {
            campId = int(UnionCampView(_viewer).campId);
            if(campId == UnionModelManager.getIns().unionData.camp)
            {
               CreateComponent.createAutoWarnBar("不可以选择与自己相同的阵营",3,67);
               return;
            }
            itemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(CommonConfig.campItem);
            if(itemVo && itemVo.count > 0)
            {
               name = UnionModelManager.getIns().getCampName(campId);
               warnBar = CreateComponent.createWarnBar("你确认加入" + name + "联盟阵营吗？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarnBar:Function;
                  return onWarnBar = function(param1:MoonEvent):void
                  {
                     var _loc2_:RequestVO = new RequestVO("scene.leagueHandler.choiceLeagueCamp",{"campId":campId},backFunction);
                     facade.sendNotification("cmdRequestServer",_loc2_);
                  };
               })());
            }
            else
            {
               CreateComponent.createAutoWarnBar("道具不足");
            }
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.itemId = param1.itemId;
         _loc2_.num = 1;
         _loc2_.type = 2;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         UnionModelManager.getIns().unionData.camp = param1.camp;
         CreateComponent.createAutoWarnBar("成功加入" + UnionModelManager.getIns().unionData.campName + "阵营");
         _viewer.removeFromParent();
         facade.sendNotification("UPDATE_CAMP");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_UNION_CAMP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_UNION_CAMP" === _loc2_)
         {
            container.addChild(_viewer);
            UnionCampView(_viewer).update();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("sure",onSendMessage);
         super.onRemove();
      }
   }
}

