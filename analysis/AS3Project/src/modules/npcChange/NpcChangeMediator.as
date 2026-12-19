package modules.npcChange
{
   import flash.display.Sprite;
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.NpcChangeVo;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class NpcChangeMediator extends Mediator
   {
      
      private var _viewer:NpcChangeModule;
      
      private var npcId:int;
      
      private var npcChangeVo:NpcChangeVo;
      
      private var container:Sprite;
      
      private var npcChangeInfo:Object;
      
      public function NpcChangeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new NpcChangeModule();
         if(_viewer.mcButton)
         {
            _viewer.mcButton.newAddEventListener("event-down",onSendMessage);
            _viewer.mcButton.newAddEventListener("event-over",onShowTip);
         }
         var _loc3_:RequestVO = new RequestVO("scene.playerSecondHandler.getNpcChangeInfo",{},backGenInfoFun);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onShowTip(param1:MoonEvent) : void
      {
         if(_viewer.mcButton.buttonmc.filters.length > 0)
         {
            TipsManager.getIns().showSimple(TipsManager.white(ItemVoManager.getIns().getTipsContentById(79)),_viewer.mcButton.buttonmc);
         }
      }
      
      private function backGenInfoFun(param1:Object) : void
      {
         trace(param1);
         if(param1.hasOwnProperty("npcChangeInfo"))
         {
            npcChangeInfo = param1["npcChangeInfo"];
            updateBtn();
         }
      }
      
      private function updateBtn() : void
      {
         if(npcChangeVo && npcChangeInfo[npcId] == npcChangeVo.changeTimeMax)
         {
            _viewer.mcButton.buttonIsEnabled(false);
            _viewer.mcButton.isButtonModel = true;
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:ItemVo = null;
         var _loc4_:RequestVO = null;
         var _loc2_:String = null;
         if(_viewer.mcButton.buttonmc.filters.length == 0)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(npcChangeVo.changeId);
            if(_loc3_)
            {
               _loc4_ = new RequestVO("scene.playerSecondHandler.npcGetGoods",{"npcId":npcId},backGenBuffFun);
               facade.sendNotification("cmdRequestServer",_loc4_);
            }
            else
            {
               _loc2_ = ItemVoManager.getIns().getPropName(npcChangeVo.changeId);
               CreateComponent.createAutoWarnBar("你的道具" + _loc2_ + "不足");
            }
         }
      }
      
      private function backGenBuffFun(param1:Object) : void
      {
         trace(param1);
         BuffSceneManager.getIns().clear();
         BuffSceneManager.getIns().clearSuit();
         CreateComponent.createAutoWarnBar("送花成功，获得" + this.npcChangeVo.name + "祝福。");
         BuffSceneManager.getIns().data = param1;
         facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         BuffSceneManager.getIns().Start(0);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.itemId,1,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         if(npcChangeInfo == null)
         {
            npcChangeInfo = {};
         }
         if(npcChangeInfo[npcId] == null)
         {
            npcChangeInfo[npcId] = 1;
         }
         else
         {
            var _loc3_:int = npcId;
            var _loc4_:Number = npcChangeInfo[_loc3_] + 1;
            npcChangeInfo[_loc3_] = _loc4_;
         }
         updateBtn();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = param1.getName();
         if("OPEN_NPCCHANGE" === _loc3_)
         {
            _loc2_ = param1.getBody();
            npcId = _loc2_.npcId;
            npcChangeVo = ItemVoManager.getIns().getNpcChangeVoById(npcId);
            if(_viewer.mcButton)
            {
               _viewer.mcButton.buttonmc.x = _loc2_.x;
               _viewer.mcButton.buttonmc.y = _loc2_.y;
            }
            container.addChild(_viewer);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_NPCCHANGE"];
      }
      
      override public function onRemove() : void
      {
         if(_viewer.mcButton)
         {
            _viewer.mcButton.newRemoveEventListener("event-down",onSendMessage);
            _viewer.mcButton.newRemoveEventListener("event-over",onShowTip);
         }
         _viewer.removeFromParent(true);
         _viewer = null;
         super.onRemove();
      }
   }
}

