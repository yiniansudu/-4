package viewers.component
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ProgressBarFlashMediator extends Mediator
   {
      
      public static const NAME:String = "ProgressBarFlashMediator";
      
      public function ProgressBarFlashMediator(param1:Object = null)
      {
         super("ProgressBarFlashMediator",param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfLoadingAssets"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("nfLoadingAssets" === _loc2_)
         {
            handLoading(param1.getBody());
         }
      }
      
      private function handLoading(param1:Object) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:String = null;
         if(param1 is String)
         {
            if(param1 == "tip")
            {
               ProgressBarFlash(viewComponent).updateTip();
            }
            _loc2_ = String(param1);
            _loc3_ = 1;
         }
         else
         {
            _loc3_ = Number(param1[0]);
            _loc2_ = "正在加载...\t(" + param1[1] + ")\t" + int(_loc3_ * 100) + "%";
         }
         ProgressBarFlash(viewComponent).update(_loc3_,_loc2_);
      }
   }
}

