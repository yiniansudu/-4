package controllers
{
   import models.proxys.PreloadProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.PreloadMediator;
   import viewers.component.ProgressBarFlashMediator;
   
   public class StartupCommand extends SimpleCommand
   {
      
      public function StartupCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         trace("StartupCommand: ");
         facade.registerMediator(new ProgressBarFlashMediator(param1.getBody().loadingBar));
         facade.registerMediator(new PreloadMediator(param1.getBody()));
         facade.registerCommand("loadBundleAssets",LoadBundleAssetCmd);
         facade.registerProxy(new PreloadProxy());
      }
   }
}

