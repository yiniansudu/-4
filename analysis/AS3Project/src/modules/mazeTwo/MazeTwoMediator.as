package modules.mazeTwo
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.RequestVO;
   import models.vo.module.GridEventsVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.mazeTwo.model.MazeTwoModelManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   
   public class MazeTwoMediator extends MediatorBasic
   {
      
      private var _viewer:MazeTwoModule;
      
      public function MazeTwoMediator(param1:String = null, param2:Object = null)
      {
         NAME = "MazeTwoMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as MazeTwoModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_start").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_get").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_removeCd").addEventListener("click",onSendMessage);
         _viewer.mazeTwoView.newAddEventListener("scene.holidayHandler.goGrid",onStopStepSend);
         requestData();
      }
      
      private function requestData() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.holidayHandler.getGridActiveInfo",{"gridOrder":CommonConfig.gridOrder},onBackInfo);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      protected function onStopStepSend(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO(param1.type,param1.data,onBackEvent);
         facade.sendNotification("cmdRequestServer",_loc2_);
         _viewer.setStartBtn(true);
      }
      
      private function onBackItem(param1:Object) : void
      {
         var _loc3_:UpdateVo = new UpdateVo();
         _loc3_.setItemId(param1.itemId,param1.itemNum,0);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
         CreateComponent.createAutoWarnBar("领取成功");
         var _loc2_:Number = Number(param1.nextTime);
         _viewer.setTimeData(param1);
      }
      
      private function onBackRemoveCd(param1:Object) : void
      {
         CreateComponent.createAutoWarnBar("成功消除等待时间");
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         MazeTwoModelManager.getIns().remainTime = 1;
      }
      
      private function onBackInfo(param1:Object) : void
      {
         _viewer.setData(param1.gridActiveInfo);
      }
      
      private function onBackEvent(param1:Object) : void
      {
         var hasBg:Boolean;
         var eventsId:int;
         var gridEventsVo:GridEventsVo;
         var str:String;
         var uvo:UpdateVo;
         var buffVo:BuffSceneConfigVo;
         var sprite:Number;
         var data:Object = param1;
         trace(data);
         hasBg = false;
         if(data.type == 0)
         {
            return;
         }
         if(data.hasOwnProperty("eventsId"))
         {
            eventsId = int(data.eventsId);
            gridEventsVo = MazeTwoModelManager.getIns().getGridEventsVoById(eventsId);
            str = gridEventsVo.describe;
         }
         if(data.hasOwnProperty("nextGrid"))
         {
            hasBg = true;
            str += Math.abs(data.nextGrid) + "步";
         }
         if(data.hasOwnProperty("itemId"))
         {
            uvo = new UpdateVo();
            uvo.setItemId(data.itemId,data.num,0);
            facade.sendNotification("CMD_UPDATE_BACKPACK",uvo);
            str += ItemVoManager.getIns().getPropName(data.itemId) + data.num + "个";
            if(data.itemId == 143200006)
            {
               _viewer.updateProp();
            }
         }
         if(data.hasOwnProperty("buffs"))
         {
            buffVo = ItemVoManager.getIns().getBuffSceneConfigVoById(data.buffId);
            str += buffVo.name;
            BuffSceneManager.getIns().clear();
            BuffSceneManager.getIns().clearSuit();
            BuffSceneManager.getIns().data = data;
            facade.sendNotification("NF_UPDATE_BUFF_SCENE");
            BuffSceneManager.getIns().Start(0);
         }
         if(data.hasOwnProperty("totalSpirit"))
         {
            sprite = data.totalSpirit - UserModelManager.getIns().getCurretPlayerInfo().spirit;
            if(sprite > 0)
            {
               str += sprite + "灵魂";
            }
            UserModelManager.getIns().totalSpirit = data.totalSpirit;
         }
         CreateComponent.createAutoWarnBar(str,3,-1,hasBg);
         if(data.hasOwnProperty("nextGrid"))
         {
            _viewer.setStartBtn(false);
            setTimeout((function():*
            {
               var delay:Function;
               return delay = function():void
               {
                  if(_viewer)
                  {
                     _viewer.mazeTwoView.goGrid(data.nextGrid);
                  }
               };
            })(),1000);
         }
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var rvo:RequestVO;
         var warnBar:WarnBar;
         var e:MouseEvent = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_start":
               if(_viewer.hasProp)
               {
                  if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasEmptyNum == 0)
                  {
                     CreateComponent.createAutoWarnBar("道具背包空间不足",3,3);
                     return;
                  }
                  rvo = new RequestVO("scene.playerHandler.useItem1",{
                     "itemId":143200006,
                     "pNum":1
                  },onBackUseItem);
                  facade.sendNotification("cmdRequestServer",rvo);
                  _viewer.addCover(1);
               }
               else
               {
                  CreateComponent.createAutoWarnBar("道具不足");
               }
               break;
            case "btn_get":
               rvo = new RequestVO("scene.holidayHandler.getGridActiveItem",{"gridOrder":CommonConfig.gridOrder},onBackItem);
               facade.sendNotification("cmdRequestServer",rvo);
               break;
            case "btn_removeCd":
               warnBar = CreateComponent.createWarnBar("你确定花费10点券消除等待时间？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarn:Function;
                  return onWarn = function(param1:MoonEvent):void
                  {
                     rvo = new RequestVO("scene.holidayHandler.removeActiveCD",{"gridOrder":CommonConfig.gridOrder},onBackRemoveCd);
                     facade.sendNotification("cmdRequestServer",rvo);
                  };
               })());
         }
      }
      
      private function onBackUseItem(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.itemId,1,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _viewer.onStart();
         _viewer.updateProp();
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_start").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_get").removeEventListener("click",onSendMessage);
         _viewer.mazeTwoView.newRemoveEventListener("scene.holidayHandler.goGrid",onStopStepSend);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

