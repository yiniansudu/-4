package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import modules.task.TaskMediator;
   import modules.task.TaskModule;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTaskCmd extends UICommnd
   {
      
      public static var OnReadying:Boolean = false;
      
      private var type:int = 0;
      
      public function CreateTaskCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!UserModelManager.getIns().getCurretPlayerInfo().taskListVo)
         {
            Unify.alert(0,"任务未加载成功，请稍后再开");
            return;
         }
         if(OnReadying == false)
         {
            OnReadying = true;
            this.type = int(param1.getBody());
            addLoad();
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("task"),"swf",onLoadC,onProgree);
         }
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:TaskModule = new TaskModule();
         var _loc3_:TaskMediator = new TaskMediator(null,_loc2_);
         _loc3_.type = type;
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         OnReadying = false;
      }
   }
}

