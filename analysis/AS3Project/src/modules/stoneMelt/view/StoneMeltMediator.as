package modules.stoneMelt.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class StoneMeltMediator extends Mediator
   {
      
      private var _viewer:StoneMeltView;
      
      private var container:Sprite;
      
      public function StoneMeltMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new StoneMeltView();
         _viewer.getBtn("btn_melt").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_melt" === _loc3_)
         {
            if(_viewer.data.eIds.length > 0)
            {
               if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
               {
                  facade.sendNotification("CMD_SECOND_PASSWORD",_viewer.data,"input");
                  return;
               }
               sendSecondMessage();
            }
            else
            {
               CreateComponent.createAutoWarnBar("没有宝石可分解");
            }
         }
      }
      
      private function onBackFun(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UpdateVo = null;
         _loc3_ = 0;
         while(_loc3_ < param1.eIds.length)
         {
            _loc2_ = new UpdateVo();
            _loc2_.setItemId(param1.eIds[_loc3_],1,2);
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
            _loc3_++;
         }
         _loc2_ = new UpdateVo();
         _loc2_.setItemId(param1.item.id,param1.count,0);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _viewer.updateBag();
         _viewer.updateMoney();
         CreateComponent.createAutoWarnBar("分解成功，获得" + param1.count + "个宝石结晶");
         facade.sendNotification("UPDATE_ITEM_BAG");
      }
      
      private function sendSecondMessage() : void
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasEmptyNum == 0)
         {
            CreateComponent.createAutoWarnBar("背包已满");
            return;
         }
         var _loc1_:RequestVO = new RequestVO("scene.itemHandler.resolveStone",_viewer.data,onBackFun);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_STONE_MELT","NF_SECOND_PASSWORD_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_STONE_MELT":
               container.addChild(_viewer);
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               sendSecondMessage();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

