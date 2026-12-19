package modules.helpTip
{
   import modules.BasicMediator;
   
   public class HelpTipMediator extends BasicMediator
   {
      
      private var devLocal_viewer:HelpTipModule;
      
      public function HelpTipMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as HelpTipModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

