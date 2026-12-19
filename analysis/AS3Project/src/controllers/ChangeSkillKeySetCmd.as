package controllers
{
   import models.constants.Const;
   import models.managers.UserModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChangeSkillKeySetCmd extends SimpleCommand
   {
      
      public function ChangeSkillKeySetCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         super.execute(param1);
         var _loc2_:Array = param1.getBody() as Array;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(param1.getType() == "11")
            {
               UserModelManager.getIns().playerUserVo1.keyBoard.setKey(_loc3_.keyCode,_loc3_.ac);
            }
            else if(param1.getType() == "12")
            {
               UserModelManager.getIns().playerUserVo1.children.keyBoard.setKey(_loc3_.keyCode,_loc3_.ac);
            }
            if(param1.getType() == "21")
            {
               UserModelManager.getIns().playerUserVo2.keyBoard.setKey(_loc3_.keyCode,_loc3_.ac);
            }
            if(param1.getType() == "22")
            {
               UserModelManager.getIns().playerUserVo2.children.keyBoard.setKey(_loc3_.keyCode,_loc3_.ac);
            }
            _loc4_++;
         }
         facade.sendNotification(Const.NF_UPDATE_KEY_SET);
      }
   }
}

