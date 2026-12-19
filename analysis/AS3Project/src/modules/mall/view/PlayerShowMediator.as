package modules.mall.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import modules.mall.model.MallModelManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PlayerShowMediator extends Mediator
   {
      
      protected var container:Sprite;
      
      protected var _viewer:PlayerShowView;
      
      public function PlayerShowMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PlayerShowView();
         _viewer.getBtn("btn_cz").addEventListener("click",onClick);
         _viewer.getBtn("btn_ljgm").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc7_:MallVo = null;
         var _loc4_:String = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:WarnBar = null;
         var _loc3_:DisplayObject = param1.currentTarget as DisplayObject;
         if(_loc3_ == _viewer.getBtn("btn_cz"))
         {
            _viewer.removeFashion(0);
            _viewer.removeFashion(1);
         }
         else
         {
            if(_viewer.data.length == 0)
            {
               return;
            }
            _loc7_ = MallModelManager.getIns().getMallVoById(_viewer.data[0].id);
            if(_loc7_ && !MallModelManager.getIns().canBuyCheck(_loc7_))
            {
               return;
            }
            _loc4_ = _viewer.data[0].name;
            _loc2_ = 0;
            if(_viewer.data.length == 2)
            {
               _loc4_ += "和" + _viewer.data[1].name;
            }
            _loc6_ = 0;
            while(_loc6_ < _viewer.data.length)
            {
               _loc2_ += _viewer.data[_loc6_].price;
               _loc6_++;
            }
            if(_loc2_ <= UserModelManager.getIns().getCurretPlayerInfo().pointTicket)
            {
               _loc5_ = CreateComponent.createWarnBar("你确定花费" + _loc2_ + "点券购买" + _loc4_ + " ？",-1,true);
               _loc5_.newAddEventListener("sure",onWarnBar);
            }
            else
            {
               CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(49));
            }
         }
      }
      
      protected function onWarnBar(param1:MoonEvent) : void
      {
         var _loc3_:WarnBar = param1.currentTarget as WarnBar;
         var _loc2_:String = _loc3_.name;
         _loc3_.newRemoveEventListener("sure",onWarnBar);
         _loc3_.removeFromParent(true);
         _loc3_ = null;
         facade.sendNotification("BUY_ITEM_MORE",_viewer.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_MALL_FASHION","OPEN_MALL_WING","CLICK_FASHION","CLICK_WING"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               if(_viewer.parent)
               {
                  container.removeChild(_viewer);
               }
               break;
            case "OPEN_MALL_FASHION":
               container.addChildAt(_viewer,container.numChildren - 1);
               _viewer.update();
               _viewer.setType(1);
               break;
            case "OPEN_MALL_WING":
               container.addChild(_viewer);
               _viewer.update();
               _viewer.setType(2);
               break;
            case "CLICK_FASHION":
               _viewer.addFashion(param1.getBody());
               break;
            case "CLICK_WING":
               _viewer.addWing(param1.getBody());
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

