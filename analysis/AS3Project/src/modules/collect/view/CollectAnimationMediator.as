package modules.collect.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CollectAnimationMediator extends Mediator
   {
      
      private var _viewer:CollectAnimationView;
      
      private var container:Sprite;
      
      public function CollectAnimationMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new CollectAnimationView();
         _viewer.getBtn("btn_tzcj").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ljwc").addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("TIME_OVER",onTimeOver);
      }
      
      private function onTimeOver(param1:MoonEvent) : void
      {
         var _loc2_:Object = {"isSubGem":0};
         requestOverData(_loc2_);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_tzcj":
               createWarnBar(0);
               break;
            case "btn_ljwc":
               createWarnBar(1);
         }
      }
      
      private function createWarnBar(param1:int) : void
      {
         var str:String;
         var gem:int;
         var warnBar:WarnBar;
         var type:int = param1;
         if(type == 0)
         {
            str = "采集还未结束，停止采集将只获得部分材料，\n你确定停止采集吗？";
         }
         else
         {
            gem = CommonConfig.collectPointTicket * _viewer.remainCollectNum;
            str = "你确定花费" + gem + "点券立即完成采集？";
         }
         warnBar = CreateComponent.createWarnBar(str);
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarn:Function;
            return onWarn = function(param1:MoonEvent):void
            {
               var _loc2_:Object = {"isSubGem":type};
               requestOverData(_loc2_);
            };
         })());
      }
      
      private function onBackCollectOver(param1:Object) : void
      {
         var _loc6_:String = null;
         _loc6_ = "采集结束,恭喜你获得:";
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:UpdateVo = null;
         var _loc7_:WarnBar = null;
         trace(param1);
         _viewer.removeFromParent();
         updatePower(param1);
         var _loc4_:String = "采集结束,恭喜你获得:";
         _loc8_ = 0;
         while(_loc8_ < param1.data.length)
         {
            _loc3_ = int(param1.data[_loc8_].count);
            if(_loc3_ > 0)
            {
               _loc2_ = int(param1.data[_loc8_].id);
               _loc5_ = new UpdateVo();
               _loc5_.setItemId(_loc2_,_loc3_,0);
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
               _loc4_ += ItemVoManager.getIns().getPropName(_loc2_) + "x" + _loc3_;
            }
            _loc8_++;
         }
         if(_loc4_ != "采集结束,恭喜你获得:")
         {
            _loc7_ = CreateComponent.createWarnBar(_loc4_);
            _loc7_.onlyShowSureBtn();
         }
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
      }
      
      private function onBackCollectStart(param1:Object) : void
      {
         trace(param1);
         updatePower(param1);
         _viewer.setData(param1);
         container.addChild(_viewer);
      }
      
      private function updatePower(param1:Object) : void
      {
         UserModelManager.getIns().getCurretPlayerInfo().collectPower = param1.collectPower;
         facade.sendNotification("UPDATE_POWER");
      }
      
      private function requestOverData(param1:Object) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.copyHandler.endCollectData",param1,onBackCollectOver);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function requestStartData(param1:Object) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.copyHandler.collectData",param1,onBackCollectStart);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_COLLECT_ANIMATION",Const.CMD_START_RECONNECT_SERVER];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:WarnBar = null;
         switch(param1.getName())
         {
            case "OPEN_COLLECT_ANIMATION":
               requestStartData(param1.getBody());
               break;
            case Const.CMD_START_RECONNECT_SERVER:
               _viewer.removeFromParent();
               _loc2_ = CreateComponent.createWarnBar(ItemVoManager.getIns().getTipsContentById(87));
               _loc2_.onlyShowSureBtn();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_tzcj").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ljwc").removeEventListener("click",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

