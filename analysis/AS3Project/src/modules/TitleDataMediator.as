package modules
{
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.TitleOpenVo;
   import models.vo.module.TitleVo;
   import models.vo.players.ItemVo;
   import modules.title.model.TitleModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TitleDataMediator extends Mediator
   {
      
      protected var NAME:String = "TitleDataMediator";
      
      public function TitleDataMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_ROLE_LEVEL_UPDATE","NF_ROLE_FIGHT_UPDATE","nfMissionComplete"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "NF_ROLE_LEVEL_UPDATE":
            case "NF_ROLE_FIGHT_UPDATE":
               break;
            case "nfMissionComplete":
               if(param1.getBody() == 1)
               {
                  checkData(5);
               }
         }
      }
      
      private function checkData(param1:int) : void
      {
         var _loc3_:TitleOpenVo = null;
         var _loc5_:LevelConfigVO = null;
         var _loc6_:Vector.<ItemVo> = undefined;
         var _loc7_:int = 0;
         var _loc4_:TitleVo = null;
         var _loc2_:TitleVo = null;
         if(param1 == 5)
         {
            _loc5_ = BattleModelManager.getIns().levelInfo;
            if(_loc5_.dailyCount > 0)
            {
               _loc3_ = TitleModelManager.getIns().getTitleOpenVoByAT1(_loc5_.id);
            }
         }
         if(_loc3_)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().titleBag)
            {
               _loc6_ = UserModelManager.getIns().getCurretPlayerInfo().titleBag.itemVos;
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  _loc4_ = Unify.vo(_loc3_.id,"Title.xml");
                  _loc2_ = Unify.vo(_loc6_[_loc7_].id,"Title.xml");
                  if(_loc4_.originalTitleId == _loc2_.originalTitleId)
                  {
                     return;
                  }
                  _loc7_++;
               }
            }
            if(_loc3_.type == param1)
            {
               CreateComponent.createAutoWarnBar(_loc3_.describe,10);
            }
         }
      }
   }
}

