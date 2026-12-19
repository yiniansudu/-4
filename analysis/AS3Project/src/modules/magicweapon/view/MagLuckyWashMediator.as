package modules.magicweapon.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.magicweapon.model.MagicModelManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MagLuckyWashMediator extends Mediator
   {
      
      private var _viewer:MagLuckyWashView;
      
      private var container:Sprite;
      
      private var param:Object;
      
      public function MagLuckyWashMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new MagLuckyWashView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_reset").addEventListener("click",onClick);
         _viewer.newAddEventListener("change",onChange);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         sendMessage("scene.equipHandler.resetAmuletLucky",_viewer.target,callBack1);
      }
      
      private function sendMessage(param1:String, param2:Object, param3:Function) : void
      {
         var _loc4_:RequestProxy = new RequestProxy();
         if(param1 == "scene.equipHandler.resetAmuletLucky")
         {
            _loc4_.sendMessage(param1,param3,param2,allCallBack);
         }
         else
         {
            _loc4_.sendMessageSPW(param1,param3,param2,allCallBack);
         }
      }
      
      private function allCallBack(param1:Object) : void
      {
         if(param1.code != 200)
         {
            _viewer.removeFromParent();
         }
      }
      
      private function callBack1(param1:Object) : void
      {
         _viewer.update(param1.magicEquip);
      }
      
      private function callBack2(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         MagicModelManager.getIns().updateLucky(param1.amuletLuckyReset);
         _viewer.removeFromParent();
         var _loc3_:Object = param1["magicEquip"];
         if(_loc3_ != null)
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemVo = new ItemVo();
            _loc2_.itemVo.buildFromObject(_loc3_);
            _loc2_.type = param1["pNum"];
            facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
            facade.sendNotification("UPDATE");
            Unify.alert(0,"强运洗炼成功");
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
            case "btn_reset":
               if(_viewer.canSend)
               {
                  _viewer.againSure(0,Unify.tip(386,_viewer.params)).backFunction = function():void
                  {
                     sendMessage("scene.equipHandler.luckyResetAmuletConfirm",_viewer.target,callBack2);
                  };
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_LUCKY_WASH"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_LUCKY_WASH" === _loc2_)
         {
            param = param1.getBody();
            param["new"] = 0;
            _viewer.initData(param);
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_reset").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

