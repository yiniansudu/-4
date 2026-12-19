package modules.recharge.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.RecordNewManager;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RechargeSelectMediator extends Mediator
   {
      
      private var _viewer:RechargeSelectView;
      
      private var container:Sprite;
      
      public function RechargeSelectMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new RechargeSelectView();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_qblq").addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("GET_REWARD",onGetReward);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
            case "btn_qblq":
               this.onGetRewardAll();
         }
      }
      
      private function onGetReward(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerFourthHandler.getRechargeAddGift",param1.data,backReward);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SELECT","NF_UPDATE_POINT_TICKET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SELECT":
               container.addChild(_viewer);
               _viewer.initData(param1.getBody());
               break;
            case "NF_UPDATE_POINT_TICKET":
               if(_viewer.parent)
               {
                  _viewer.setData();
               }
         }
      }
      
      private function onGetRewardAll() : void
      {
         trace("_viewer.currId是选择的栏目");
         if(_viewer.currId == 1)
         {
            CreateComponent.createAutoWarnBar("获得此页面-充值大反馈奖励：\n已领取0元档：\n" + "三级强化石x1\n" + "资质果x1\n" + "幻化石x1\n" + "墨金x1\n" + "\n请保存重进存档~~~");
            LocalServerEquipHandler.addItem(106200003);
            LocalServerEquipHandler.addItem(160100001);
            LocalServerEquipHandler.addItem(105300016);
            LocalServerEquipHandler.addItem(105300019);
         }
         if(_viewer.currId == 2)
         {
            CreateComponent.createAutoWarnBar("获得此页面-充值大反馈奖励：\n已领取10元档：\n" + "时装百变宝盒x1\n" + "中级幸运符x1\n" + "成长洗练石x1\n" + "羽枝x30\n" + "\n请保存重进存档~~~");
            LocalServerEquipHandler.addItem(196300045);
            LocalServerEquipHandler.addItem(107100002);
            LocalServerEquipHandler.addItem(150200002);
            LocalServerEquipHandler.addItem(172300001,30);
         }
         if(_viewer.currId == 3)
         {
            CreateComponent.createAutoWarnBar("获得此页面-充值大反馈奖励：\n已领取30元档：\n" + "4级百变宝石袋x1\n" + "幻兵百变宝盒x1\n" + "高级幸运符x1\n" + "羽枝x50\n" + "\n请保存重进存档~~~");
            LocalServerEquipHandler.addItem(196300001);
            LocalServerEquipHandler.addItem(196300046);
            LocalServerEquipHandler.addItem(107200003);
            LocalServerEquipHandler.addItem(172300001,50);
         }
         if(_viewer.currId == 4)
         {
            CreateComponent.createAutoWarnBar("获得此页面-充值大反馈奖励：\n已领取100元档：\n" + "5级百变宝石袋x1\n" + "4级强化石x1\n" + "五行洗练石x3\n" + "羽枝x150\n" + "\n请保存重进存档~~~");
            LocalServerEquipHandler.addItem(196400001);
            LocalServerEquipHandler.addItem(106300004);
            LocalServerEquipHandler.addItem(150200001,3);
            LocalServerEquipHandler.addItem(172300001,150);
         }
         if(_viewer.currId == 5)
         {
            CreateComponent.createAutoWarnBar("获得此页面-充值大反馈奖励：\n已领取200元档：\n" + "灵羽百变宝盒x1\n" + "宝珠百变宝盒x1\n" + "显象之翼x1\n" + "羽枝x200\n" + "\n请保存重进存档~~~");
            LocalServerEquipHandler.addItem(196400056);
            LocalServerEquipHandler.addItem(196300015);
            LocalServerEquipHandler.addItem(171300089);
            LocalServerEquipHandler.addItem(172300001,200);
         }
         if(_viewer.currId == 6)
         {
            CreateComponent.createAutoWarnBar("获得此页面-充值大反馈奖励：\n已领取400元档：\n" + "6级百变宝石袋x1\n" + "至臻百变袋x1\n" + "属性洗练石x8\n" + "羽枝x300\n" + "\n请保存重进存档~~~");
            LocalServerEquipHandler.addItem(196400012);
            LocalServerEquipHandler.addItem(196400057);
            LocalServerEquipHandler.addItem(150200003,8);
            LocalServerEquipHandler.addItem(172300001,300);
         }
      }
      
      private function backReward(param1:Object) : void
      {
         this._viewer.addCover(0.2);
         RecordNewManager.getIns().rechargeAdd = param1.rechargeAdd;
         facade.sendNotification("CMD_GET_REWARD",param1);
         _viewer.removeFromParent();
         container.addChild(_viewer);
         _viewer.setData();
         facade.sendNotification("NF_UPDATE_SHOUCHONG_BTN");
         facade.sendNotification("NF_UPDATE_POINT_TICKET");
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_qblq").removeEventListener("click",onSendMessage);
         _viewer.newRemoveEventListener("GET_REWARD",onGetReward);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

