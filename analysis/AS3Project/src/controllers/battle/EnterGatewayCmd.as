package controllers.battle
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.SimpleTextLog;
   import controllers.team2.TeamHorseModelManager;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.SoulStoneManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMap;
   import viewers.container.XingTianBattleMap;
   
   public class EnterGatewayCmd extends SimpleCommand
   {
      
      public static var SEND:Boolean;
      
      public function EnterGatewayCmd()
      {
         super();
         "enterGateway";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:PropVo = null;
         var _loc4_:ItemVo = null;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:XingTianBattleMap = null;
         SimpleTextLog.getIns().log2("BattleConst.ENTER_GATEWAY");
         if(EnterGatewayCmd.SEND)
         {
            return;
         }
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":1});
            return;
         }
         var _loc9_:ObjectVO = param1.getBody().objvo as ObjectVO;
         if(_loc9_)
         {
            if(_loc9_.properties.hasOwnProperty("transPos"))
            {
               return;
            }
            if(_loc9_.properties.hasOwnProperty("transScreen"))
            {
               BattleMap.Ins.transScreen(_loc9_);
               return;
            }
            if(_loc9_.properties.hasOwnProperty("enterNeedItem"))
            {
               _loc8_ = ItemVoManager.getIns().getPropVoById(_loc9_.properties.enterNeedItem);
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc9_.properties.enterNeedItem);
               if(!_loc4_)
               {
                  CreateComponent.createAutoWarnBar("没有" + _loc8_.name,3);
                  return;
               }
            }
         }
         if(param1.getBody().hasOwnProperty("dungeonProp"))
         {
            _loc7_ = int(param1.getBody().dungeonProp);
            _loc8_ = ItemVoManager.getIns().getPropVoById(_loc7_);
            _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc7_);
            if(!_loc4_)
            {
               CreateComponent.createAutoWarnBar("没有" + _loc8_.name,3);
               return;
            }
         }
         EnterGatewayCmd.SEND = true;
         _loc10_ = int(param1.getBody().battleId);
         BehaviorManager.getIns().destroy();
         BuffModelManager.getIns().clearAllBuff();
         BuffSceneManager.getIns().End();
         SoulStoneManager.getIns().clear();
         var _loc6_:RequestProxy = new RequestProxy();
         _loc6_.sendMessage("scene.copyHandler.finishDungeon",null,{"dungeonId":BattleModelManager.getIns().levelInfo.id});
         if(BattleMap.Ins)
         {
            BattleMap.Ins.EnterGateWay();
         }
         if(_loc10_ == 0)
         {
            _loc5_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().hp / UserModelManager.getIns().playerUserVo1.getCurrentUVO().hpMax;
            _loc2_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().mp / UserModelManager.getIns().playerUserVo1.getCurrentUVO().mpMax;
            if(BattleModelManager.getIns().levelInfo)
            {
               _loc3_ = BattleMap.Ins as XingTianBattleMap;
               if(_loc3_)
               {
                  _loc5_ = _loc3_.uvos[0].getCurrentUVO().hp / _loc3_.uvos[0].getCurrentUVO().hpMax;
                  _loc2_ = _loc3_.uvos[0].getCurrentUVO().mp / _loc3_.uvos[0].getCurrentUVO().mpMax;
               }
            }
            facade.sendNotification("cmdMissionComplete",{
               "result":1,
               "time":BattleModelManager.getIns().getBattleTime(),
               "hpPer":_loc5_,
               "hitCombo":BattleModelManager.getIns().hitComboMax,
               "mpPer":_loc2_,
               "down":param1.getBody().down,
               "enterW":1
            });
         }
         else
         {
            facade.sendNotification(Const.CMD_SYNC_DROP,{
               "bid":_loc10_,
               "must":true,
               "res":true,
               "enterW":1
            },"enterGate");
         }
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().stop();
         }
      }
   }
}

