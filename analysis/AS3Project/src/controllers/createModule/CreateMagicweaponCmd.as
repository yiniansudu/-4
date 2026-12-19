package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.constants.Const;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import modules.magicweapon.MagicWeaponMediator;
   import modules.magicweapon.MagicWeaponModule;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateMagicweaponCmd extends UICommnd
   {
      
      public function CreateMagicweaponCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:Boolean = false;
         if(UserModelManager.getIns().getCurretPlayerInfo().p1.equipments.amulet)
         {
            _loc3_ = true;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().p2.equipments.amulet)
            {
               _loc2_ = true;
            }
         }
         if(_loc3_ || _loc2_)
         {
            addLoad();
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("magicweapon"),"swf",onLoadC,onProgree);
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,14);
            facade.sendNotification(Const.OPEN_CLOSE_MODULE,{"boo":true});
         }
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:MagicWeaponModule = new MagicWeaponModule();
         var _loc3_:MagicWeaponMediator = new MagicWeaponMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

