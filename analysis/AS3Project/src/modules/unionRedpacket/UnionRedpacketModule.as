package modules.unionRedpacket
{
   import flash.display.SimpleButton;
   import modules.ModuleBasic;
   
   public class UnionRedpacketModule extends ModuleBasic
   {
      
      public function UnionRedpacketModule()
      {
         super(false);
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

