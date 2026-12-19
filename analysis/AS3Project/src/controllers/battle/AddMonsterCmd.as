package controllers.battle
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.MonsterBirthVO;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMapBase;
   import viewers.container.BattleMapMediator;
   
   public class AddMonsterCmd extends SimpleCommand
   {
      
      public function AddMonsterCmd()
      {
         super();
         "addMonster";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:BattleMapBase = null;
         super.execute(param1);
         var _loc7_:BattleMapMediator = facade.retrieveMediator("BattleMapMediator") as BattleMapMediator;
         if(!_loc7_)
         {
            return;
         }
         _loc4_ = _loc7_.getViewComponent() as BattleMapBase;
         var _loc6_:UserVO = param1.getBody().userVo;
         var _loc3_:Boolean = false;
         _loc3_ = UserModelManager.getIns().getCurretPlayerInfo() && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2 && BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLegBoss() == false || BattleModelManager.getIns().isTeam;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _loc3_ = false;
         }
         if(_loc3_)
         {
            if(_loc6_.campId != 1)
            {
               _loc6_.atk += _loc6_.atk * CommonConfig.doubleMonsterAtk;
               _loc6_.hpMax += _loc6_.hpMax * CommonConfig.doubleMonsterHp;
               if(_loc6_.shareUpdateHpMax > 0)
               {
                  _loc6_.shareUpdateHpMax += _loc6_.shareUpdateHpMax * CommonConfig.doubleMonsterHp;
               }
               _loc6_.hp = _loc6_.hpMax;
               _loc6_.protectedData.setValue("atk",_loc6_.atk);
               _loc6_.protectedData.setValue("hp",_loc6_.hp);
               _loc6_.protectedData.setValue("hpMax",_loc6_.hpMax);
            }
         }
         if(param1.getBody().npc == 1)
         {
            _loc6_.type = "npc";
            _loc6_.campId = 1;
            if(param1.getBody().mbvo)
            {
               if(MonsterBirthVO(param1.getBody().mbvo).properties.hasOwnProperty("campId"))
               {
                  _loc6_.campId = MonsterBirthVO(param1.getBody().mbvo).properties.campId;
               }
            }
         }
         var _loc8_:Vector2D = param1.getBody().pos;
         var _loc5_:int = int(param1.getBody().birthId);
         var _loc2_:int = int(param1.getBody().scaleX);
         if(param1.getBody().mbvo && param1.getBody().mbvo.properties.hasOwnProperty("isManualScreen"))
         {
            _loc4_.createMonster2(_loc6_,_loc8_,_loc5_,param1.getBody().parent,_loc2_,param1.getBody().obj,param1.getBody().mbvo);
         }
         else
         {
            _loc4_.createMonster(_loc6_,_loc8_,_loc5_,param1.getBody().parent,_loc2_,param1.getBody().obj);
         }
         SimpleTextLog.getIns().log2("添加怪物：" + _loc6_.configVo.name,"出生点：=" + _loc5_,"uvo.charID=" + _loc6_.charID);
         if(_loc6_.configVo.boss == 1)
         {
            facade.sendNotification("nfAddBoss",_loc6_);
         }
      }
   }
}

