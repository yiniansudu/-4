package controllers
{
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowItemCmd extends SimpleCommand
   {
      
      public function ShowItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:int = 0;
         var _loc2_:Object = null;
         var _loc7_:String = param1.getType();
         var _loc4_:Object = param1.getBody();
         var _loc3_:String = "恭喜你获得：\n";
         if(_loc4_.hasOwnProperty("addItems"))
         {
            _loc8_ = 0;
            while(_loc8_ < _loc4_.addItems.length)
            {
               _loc2_ = _loc4_.addItems[_loc8_];
               _loc3_ += ItemVoManager.getIns().getPropName(_loc2_.id) + "x" + _loc2_.num + "\n";
               _loc8_++;
            }
         }
         _loc3_ = _loc3_.substring(0,_loc3_.length - 1);
         if(_loc3_ != "~恭喜你获得：\n")
         {
            CreateComponent.createAutoWarnBar(_loc3_);
         }
      }
   }
}

