package modules.hardCopy.view
{
   import modules.collect.view.CollectPowerView;
   
   public class HandCopyPowerView extends CollectPowerView
   {
      
      public function HandCopyPowerView()
      {
         super();
      }
      
      override protected function setAssetName() : void
      {
         this.moduleName = "hardCopy";
      }
   }
}

