package modules.collect.model
{
   import models.GameData;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   
   public class CollectProxy extends RequestProxy
   {
      
      public static const NAME:String = "CollectProxy";
      
      public function CollectProxy(param1:String = null, param2:Object = null)
      {
         super("CollectProxy",param2);
      }
      
      public function start(param1:Object) : void
      {
         sendMessageSPWByType("scene.copyHandler.collectData",startBack,param1,param1.payWithTickets === true);
      }
      
      protected function startBack(param1:Object) : void
      {
         trace(param1);
         GameData.time = param1.serverTime;
         facade.sendNotification("scene.copyHandler.collectData",param1.collectInfo);
         this.updatePower(param1);
      }
      
      public function over(param1:Object) : void
      {
         sendMessageSPWByType("scene.copyHandler.endCollectData",overBack,param1,param1.isSubGem == 1);
      }
      
      protected function overBack(param1:Object) : void
      {
         var _loc6_:String = null;
         _loc6_ = "恭喜你获得:";
         var _loc4_:String = null;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:UpdateVo = null;
         var _loc7_:WarnBar = null;
         GameData.time = param1.serverTime;
         if(param1.data && param1.data.length > 0)
         {
            _loc4_ = _loc6_;
            _loc8_ = 0;
            while(_loc8_ < param1.data.length)
            {
               _loc3_ = int(param1.data[_loc8_].count);
               if(_loc3_ > 0)
               {
                  _loc2_ = int(param1.data[_loc8_].id);
                  _loc5_ = new UpdateVo();
                  _loc5_.setItemId(_loc2_,_loc3_,0);
                  facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
                  _loc4_ += ItemVoManager.getIns().getPropName(_loc2_) + "x" + _loc3_;
               }
               _loc8_++;
            }
            if(_loc4_ != _loc6_)
            {
               _loc7_ = CreateComponent.createWarnBar(_loc4_);
               _loc7_.onlyShowSureBtn();
            }
         }
         facade.sendNotification("scene.copyHandler.collectData",param1.collectInfo);
         this.updatePower(param1);
      }
      
      protected function updatePower(param1:Object) : void
      {
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         if(param1.hasOwnProperty("collectPower"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().collectPower = param1.collectPower;
            facade.sendNotification("UPDATE_POWER");
         }
      }
   }
}

