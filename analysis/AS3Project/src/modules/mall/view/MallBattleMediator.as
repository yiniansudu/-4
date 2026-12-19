package modules.mall.view
{
   import org.puremvc.as3.interfaces.INotification;
   
   public class MallBattleMediator extends MallBasicMediator
   {
      
      public function MallBattleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new MallBattleView();
         initBuyItemEvent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_BATTLE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_BATTLE" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

