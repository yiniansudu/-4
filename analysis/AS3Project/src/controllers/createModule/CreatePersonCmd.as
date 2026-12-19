package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.GameData;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import modules.person.PersonMediator;
   import modules.person.PersonModule;
   import modules.personalShow.model.PSDataManager;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreatePersonCmd extends UICommnd
   {
      
      private var param:Object;
      
      private var assetName:String;
      
      private var uid:Number;
      
      public function CreatePersonCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:RequestProxy = null;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Object = null;
         var _loc7_:RequestVO = null;
         if(Unify.hasCdTime("CreatePersonCmd",2,""))
         {
            return;
         }
         assetName = param1.getType() || "person";
         var _loc6_:Object = param1.getBody();
         var _loc3_:String = _loc6_.rid;
         uid = _loc6_.uid;
         if(_loc3_ == null && uid === GameData.uid)
         {
            uid = GameData.uid;
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo()._id;
         }
         param = PSDataManager.getIns().getPersonData(uid,_loc3_,1);
         if(!param)
         {
            _loc4_ = new RequestProxy();
            _loc9_ = 10;
            _loc2_ = int(_loc4_.getTimerCountDown("CreatePersonCmd-time",_loc9_).time);
            if(_loc2_ != _loc9_ && uid != GameData.uid)
            {
               _loc4_.alert(0,"请勿频繁查询，" + _loc2_ + "秒后再查询");
               return;
            }
            _loc5_ = {
               "targetId":uid,
               "rid":_loc3_,
               "index":1
            };
            _loc7_ = new RequestVO("scene.socialHandler.getUserShowFigure",_loc5_,getServerData);
            facade.sendNotification("cmdRequestServer",_loc7_);
         }
         else
         {
            this.openModule();
         }
      }
      
      public function getServerData(param1:Object) : void
      {
         param = {};
         param.uid = uid;
         param.index = param1.index || 1;
         if(param.index == 2)
         {
            param1.info.p2 && (param.data = param1.info.p2);
         }
         PSDataManager.getIns().pushPersonData(param);
         this.openModule();
      }
      
      protected function openModule() : void
      {
         if(assetName === "person")
         {
            addLoad();
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("person"),"swf",onLoadC,onProgree);
         }
         else
         {
            facade.sendNotification("CMD_CREATE_MODULE",param,assetName);
         }
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:PersonModule = new PersonModule(param);
         var _loc3_:PersonMediator = new PersonMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

