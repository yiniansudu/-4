package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.constants.Const;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.horse.HorseMediator;
   import modules.horse.HorseModule;
   import modules.horse.model.HorseModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateHorseCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateHorseCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         param = param1.getBody();
         if(HorseModelManager.getIns().getHorseInfoVos().length > 0)
         {
            addLoad();
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("horse"),"swf",onLoadC,onProgree);
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,2);
            facade.sendNotification(Const.OPEN_CLOSE_MODULE,{"boo":true});
         }
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:HorseModule = new HorseModule(param);
         var _loc3_:HorseMediator = new HorseMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

