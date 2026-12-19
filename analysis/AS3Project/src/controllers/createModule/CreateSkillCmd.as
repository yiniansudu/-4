package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.skill.SkillMediator;
   import modules.skill.SkillModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateSkillCmd extends UICommnd
   {
      
      protected var data:Object;
      
      public function CreateSkillCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         data = param1.getBody();
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("skill"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:SkillModule = new SkillModule(data);
         var _loc3_:SkillMediator = new SkillMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

