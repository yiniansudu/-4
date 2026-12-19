package modules.midAutumnMc.model
{
   import com.game.utils.Singleton;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.MidAutumnVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   
   public class MidMcModelManager extends Singleton
   {
      
      public var autumnNum:int = 0;
      
      public var randomNum:Array;
      
      public var midAutumnId:int;
      
      public function MidMcModelManager()
      {
         super();
      }
      
      public static function getIns() : MidMcModelManager
      {
         return Singleton.getIns(MidMcModelManager);
      }
      
      public function setData(param1:Object) : void
      {
         trace(param1);
         if(param1.hasOwnProperty("autumnNum"))
         {
            autumnNum = param1.autumnNum;
         }
         if(param1.hasOwnProperty("randomNum"))
         {
            randomNum = param1.randomNum;
         }
         if(param1.hasOwnProperty("rewardId"))
         {
            midAutumnId = param1.rewardId;
         }
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
      }
      
      public function get freeNum() : int
      {
         var _loc1_:int = 0;
         _loc1_ = CommonConfig.midAutumnFreeTime - autumnNum;
         return _loc1_ > 0 ? _loc1_ : 0;
      }
      
      public function getShowInfo() : void
      {
         var _loc1_:MidAutumnVo = ItemVoManager.getIns().getMidAutumnVoById(midAutumnId);
         if(midAutumnId)
         {
            CreateComponent.createAutoWarnBar("",3,_loc1_.tipsId,false,-100);
         }
      }
   }
}

