package controllers.battle
{
   import com.game.engine.utils.SimpleTextLog;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PickUpBattleBoxCmd extends SimpleCommand
   {
      
      private var prop:PropVo;
      
      private var pNum:int;
      
      private var enterW:Boolean;
      
      private var body:Object;
      
      public function PickUpBattleBoxCmd()
      {
         super();
         "PICK_UP_BATTLE_BOX";
      }
      
      override public function execute(param1:INotification) : void
      {
         if(param1.getBody().hasOwnProperty("enterW"))
         {
            prop = param1.getBody().box.item;
            pNum = param1.getBody().box.pNum;
            this.enterW = true;
            this.body = param1.getBody().body;
         }
         else
         {
            prop = param1.getBody().item;
            pNum = param1.getBody().pNum;
         }
         BattleModelManager.getIns().removeDropBaoXian();
         facade.sendNotification(Const.CMD_SYNC_DROP,{"callBack":onC});
         SimpleTextLog.getIns().log2("BattleConst.PICK_UP_BATTLE_BOX;",JSON.stringify(param1.getBody()));
      }
      
      private function onC() : void
      {
         var _loc1_:RequestVO = null;
         if(UserModelManager.getIns().getCurretPlayerInfo().getIsItemBgFull() == false)
         {
            _loc1_ = new RequestVO("scene.playerHandler.useItem1",{
               "itemId":prop.id,
               "pNum":pNum
            },backFunction);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
         else
         {
            success();
         }
      }
      
      private function success() : void
      {
         if(this.body)
         {
            if(this.body.callBack != null)
            {
               this.body.callBack.call();
            }
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc5_:UpdateVo = null;
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Vector.<UpdateVo> = new Vector.<UpdateVo>();
         if(param1["items"] && param1["items"].length)
         {
            _loc4_ = 0;
            while(_loc4_ < param1["items"].length)
            {
               _loc5_ = new UpdateVo();
               _loc5_.itemVo = new ItemVo();
               _loc5_.itemVo.buildFromObject(param1["items"][_loc4_]);
               _loc5_.type = 0;
               _loc3_.push(_loc5_);
               _loc4_++;
            }
         }
         if(param1["equips"] && param1["equips"].length)
         {
            _loc4_ = 0;
            while(_loc4_ < param1["equips"].length)
            {
               _loc5_ = new UpdateVo();
               _loc5_.itemVo = new ItemVo();
               _loc5_.itemVo.buildFromObject(param1["equips"][_loc4_]);
               _loc5_.type = 0;
               _loc3_.push(_loc5_);
               _loc4_++;
            }
         }
         for each(_loc5_ in _loc3_)
         {
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
         }
         if(param1.buffs)
         {
            _loc2_ = param1.buffs;
            BuffSceneManager.getIns().updateBattle(param1);
         }
         success();
      }
   }
}

