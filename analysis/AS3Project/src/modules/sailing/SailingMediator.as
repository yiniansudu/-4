package modules.sailing
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.sailing.model.SailingModelManager;
   import org.moon.TipsManager;
   
   public class SailingMediator extends MediatorBasic
   {
      
      private var _viewer:SailingModule;
      
      private var proxy:RequestProxy;
      
      public function SailingMediator(param1:String = null, param2:Object = null)
      {
         NAME = "SailingMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as SailingModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_go").addEventListener("click",onSendMessage);
         _viewer.getBtn("btnReward").addEventListener("click",onSendMessage);
         _viewer.getBtn("btnReward").addEventListener("mouseMove",onTips);
         _viewer.visible = false;
         proxy = new RequestProxy();
         proxy.sendMessage("scene.playerSecondHandler.getSailingInfo",backFunction);
      }
      
      private function backFunction(param1:Object) : void
      {
         if(param1.hasOwnProperty("sailingInfo"))
         {
            SailingModelManager.getIns().setData(param1.sailingInfo);
            _viewer.visible = true;
            _viewer.updateNum();
         }
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var vo:RequestVO;
         var e:Event = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btnReward":
               getReward();
               break;
            case "btn_go":
               if(SailingModelManager.getIns().isNoCanFight)
               {
                  proxy.alert(171);
                  return;
               }
               vo = new RequestVO("scene.playerSecondHandler.getCurDateTime",{},(function():*
               {
                  var backServerTime:Function;
                  return backServerTime = function(param1:Object):void
                  {
                     GameData.time = param1.time;
                     facade.sendNotification("cmdCreateBattle",-1,"searWar");
                  };
               })());
               facade.sendNotification("cmdRequestServer",vo);
               removeMySelf();
         }
      }
      
      private function onTips(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         TipsManager.getIns().showSimpleById(170,_loc2_);
      }
      
      private function getReward() : void
      {
         proxy.sendMessage("scene.playerSecondHandler.getSailingReward",backReward);
      }
      
      private function backReward(param1:Object) : void
      {
         var _loc4_:String = null;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:UpdateVo = null;
         if(_viewer && _viewer.parent)
         {
            SailingModelManager.getIns().rewardAdd();
            _viewer.updateNum();
            _loc4_ = "恭喜你获得:";
            _loc6_ = 0;
            while(_loc6_ < param1.items.length)
            {
               _loc2_ = int(param1.items[_loc6_].id);
               _loc3_ = int(param1.items[_loc6_].count);
               _loc5_ = new UpdateVo();
               _loc5_.setItemId(_loc2_,_loc3_,0);
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
               _loc4_ += ItemVoManager.getIns().getPropName(_loc2_) + "x" + _loc3_;
               if(_loc6_ < param1.items.length - 1)
               {
                  _loc4_ += ",";
               }
               _loc6_++;
            }
            proxy.alert(0,_loc4_);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         super.onRemove();
      }
   }
}

