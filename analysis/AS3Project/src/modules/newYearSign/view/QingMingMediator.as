package modules.newYearSign.view
{
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class QingMingMediator extends MediatorBasic
   {
      
      private var _viewer:QingMingView;
      
      private var container:Sprite;
      
      public function QingMingMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
      }
      
      override public function onRegister() : void
      {
         _viewer = new QingMingView();
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:RequestVO = null;
         if(param1.type == 1)
         {
            _loc2_ = new RequestVO("scene.playerThirdHandler.sign",param1,onBackSigin);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else
         {
            _loc2_ = new RequestVO("scene.playerThirdHandler.signTotalReward",param1,onBackReward);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function requestData() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.playerThirdHandler.getSignInfo",{},onBackSiginInfo);
         facade.sendNotification("cmdRequestServer",_loc1_);
         _viewer.visible = false;
      }
      
      private function onBackSiginInfo(param1:Object) : void
      {
         _viewer.setData(param1);
         _viewer.visible = true;
      }
      
      private function onBackSigin(param1:Object) : void
      {
         trace(param1);
         _viewer.updateSign(param1);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         showReward(param1);
      }
      
      private function onBackReward(param1:Object) : void
      {
         trace(param1);
         _viewer.updateReward(param1);
         showReward(param1);
      }
      
      private function showReward(param1:Object) : void
      {
         var str:String;
         var num:int;
         var total:int;
         var i:int;
         var id:int;
         var count:int;
         var updateVo:UpdateVo;
         var data:Object = param1;
         var checkLen:* = function():void
         {
            num = num + 1;
            if(num == total)
            {
               str += "\n";
            }
         };
         JudgmentManager.updateSignIn(data);
         str = "恭喜你获得:";
         num = 0;
         total = 4;
         i = 0;
         while(i < data.items.length)
         {
            id = int(data.items[i].id);
            count = int(data.items[i].count);
            updateVo = new UpdateVo();
            updateVo.setItemId(id,count,0);
            facade.sendNotification("CMD_UPDATE_BACKPACK",updateVo);
            str += ItemVoManager.getIns().getPropName(id) + "x" + count;
            if(i < data.items.length - 1)
            {
               str += ",";
            }
            checkLen();
            i = i + 1;
         }
         if(data["feathers"] && data["feathers"].length > 0)
         {
            i = 0;
            while(i < data.feathers.length)
            {
               updateVo = new UpdateVo();
               updateVo.itemVo = new ItemVo();
               updateVo.itemVo.buildFromObject(data["feathers"][i]);
               updateVo.type = 0;
               id = updateVo.itemVo.id;
               count = updateVo.itemVo.count;
               facade.sendNotification("CMD_UPDATE_BACKPACK",updateVo);
               str += ItemVoManager.getIns().getPropName(id) + "x" + count;
               checkLen();
               i = i + 1;
            }
         }
         CreateComponent.createAutoWarnBar(str);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_QINGMING" === _loc2_)
         {
            container.addChild(_viewer);
            requestData();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_QINGMING"];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         super.onRemove();
      }
   }
}

