package modules.union.view
{
   import com.game.utils.StringUtils;
   import models.constants.Const;
   import models.proxys.RequestProxy;
   import models.vo.players.UpdateVo;
   import modules.union.model.UnionModelManager;
   import modules.union.model.UnionPersonVo;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateUnionMediator extends UnionBasicMediator
   {
      
      public function CreateUnionMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new CreateUnionView();
         _viewer.newAddEventListener("sure",onSendMessage);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestProxy = null;
         super.onSendMessage(param1);
         if(StringUtils.containsFilter(String(param1.data)))
         {
            CreateComponent.createAutoWarnBar("名字不可以带敏感字符");
            return;
         }
         if(param1.type == "sure")
         {
            _loc2_ = new RequestProxy();
            _loc2_.sendMessage("scene.leagueHandler.createLeague",backFunction,{"name":param1.data});
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc3_:UpdateVo = new UpdateVo();
         _loc3_.itemId = 141300001;
         _loc3_.num = 1;
         _loc3_.type = 2;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
         UnionModelManager.getIns().unionId = param1.leagueInfo.leagueId;
         UnionModelManager.getIns().unionPost = 2;
         UnionModelManager.getIns().setUnionData(param1.leagueInfo);
         trace("得到个人在联盟中的数据");
         var _loc2_:Object = new UnionPersonVo();
         UnionModelManager.getIns().setPersonData(_loc2_);
         facade.sendNotification("CLOSE_VIEW");
         facade.sendNotification("OPEN_MY_UNION");
         facade.sendNotification(Const.I_HAVE_UNION);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_CREATE_UNION"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_CREATE_UNION" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("sure",onSendMessage);
         super.onRemove();
      }
   }
}

