package modules.activity.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChristmasMediator extends EveryDayCopyMediator
   {
      
      public function ChristmasMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new ChristmasView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.newAddEventListener("GOTO_COPY",onSendMessage);
         _viewer.newAddEventListener("AGAIN_FIGHT",onSendMessage);
         _viewer.newAddEventListener("change",onSendChange);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasEmptyNum < 5)
         {
            CreateComponent.createAutoWarnBar("你的背包栏位不足，请预留5个空位");
            return;
         }
         super.onSendMessage(param1);
         if(param1.type == "AGAIN_FIGHT")
         {
            facade.sendNotification("AGAIN_FIGHT",param1.data);
         }
      }
      
      protected function onSendChange(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         if(param1.data.type == 1)
         {
            _loc2_ = new RequestVO("scene.playerThirdHandler.christmasGift",{
               "id":param1.data.id,
               "index":param1.data.index
            },onBackFun);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else
         {
            facade.sendNotification("CMD_CREATE_TITLE");
            facade.sendNotification("CLOSE_MAIN");
         }
      }
      
      private function onBackFun(param1:Object) : void
      {
         trace(param1);
         var _loc4_:Array = ["小童","书小呆","胖小墩","萌小妹","酷小弟"];
         var _loc3_:Array = ["小白星","小绿星","小蓝星","小紫星","小金星"];
         var _loc2_:Array = ["喜笑颜开","","手舞足蹈","","欢呼雀跃","笑靥如花","欣喜若狂"];
         CreateComponent.createAutoWarnBar("" + _loc4_[param1.id - 1] + "收下礼物后" + _loc2_[param1.addCount - 1] + "，回赠你" + param1.addCount + "个快乐" + _loc3_[param1.id - 1]);
         var _loc5_:UpdateVo = new UpdateVo();
         _loc5_.setItemId(param1.addItemId,param1.addCount,0);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
         _loc5_ = new UpdateVo();
         _loc5_.setItemId(param1.subItemId,param1.subCount,1);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
         ChristmasView(_viewer).updateTxt();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CHRISTMAS"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_CHRISTMAS" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("GOTO_COPY",onSendMessage);
         _viewer.newRemoveEventListener("AGAIN_FIGHT",onSendMessage);
         _viewer.newRemoveEventListener("change",onSendChange);
         super.onRemove();
      }
   }
}

