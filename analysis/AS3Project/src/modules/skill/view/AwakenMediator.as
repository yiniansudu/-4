package modules.skill.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.FightSkillVo;
   import models.vo.players.UpdateVo;
   import modules.skill.utils.SkillConst;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class AwakenMediator extends Mediator
   {
      
      private var _viewer:AwakenView;
      
      private var container:Sprite;
      
      private var skillId:int;
      
      public function AwakenMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new AwakenView();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_jx1").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_jx2").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cz").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:RequestProxy = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_.name == "btn_close")
         {
            _viewer.removeFromParent();
         }
         else if(_loc2_.name == "btn_jx1")
         {
            startAwaken(0);
         }
         else if(_loc2_.name == "btn_jx2")
         {
            startAwaken(1);
         }
         else if(_loc2_.name == "btn_cz")
         {
            if(_viewer.isCanSend == false)
            {
               _viewer.alert(0,"暂无可重置的觉醒");
               return;
            }
            _loc4_ = CommonConfig.skillAwakeningResetItem;
            if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc4_))
            {
               createWarnBar();
            }
            else
            {
               _loc3_ = new RequestProxy();
               _loc3_.fastBuyItem({
                  "itemId":108100002,
                  "backFun":createWarnBar,
                  "totalNum":1
               });
            }
         }
      }
      
      private function createWarnBar() : void
      {
         var itemId:int = CommonConfig.skillAwakeningResetItem;
         var propName:String = ItemVoManager.getIns().getPropName(itemId);
         var warnBar:WarnBar = CreateComponent.createWarnBar("是否消耗" + propName + "，重置觉醒");
         warnBar.newAddEventListener("sure",(function():*
         {
            var onSure:Function;
            return onSure = function(param1:MoonEvent):void
            {
               var _loc2_:int = UserModelManager.getIns().getCurretPlayerInfo().pNum;
               var _loc3_:RequestVO = new RequestVO("scene.playerThirdHandler.resetAwakenSkill",{
                  "pNum":_loc2_,
                  "skillId":skillId
               },backResetFun);
               facade.sendNotification("cmdRequestServer",_loc3_);
            };
         })());
      }
      
      private function startAwaken(param1:int) : void
      {
         var _loc2_:int = UserModelManager.getIns().getCurretPlayerInfo().pNum;
         var _loc3_:RequestVO = new RequestVO("scene.playerHandler.awakenSkill",{
            "pNum":_loc2_,
            "skillId":skillId,
            "awakenNum":param1
         },backFunction);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = param1.pNum;
         _loc2_.fightSkillVo = new FightSkillVo();
         _loc2_.fightSkillVo.buildFromObject(param1["skill"]);
         _loc3_ = _loc2_.fightSkillVo.awakeSkId;
         if(param1.heartType == 1)
         {
            _loc2_.key = SkillConst.SKILL1;
         }
         else
         {
            _loc2_.key = SkillConst.SKILL2;
         }
         _loc2_.num = param1.awakenPoint;
         _loc2_.isAddKey = false;
         _loc2_.data.isAwaken = true;
         facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         facade.sendNotification(SkillConst.UPDATE_AWAKEN_POINT,{
            "skillId":skillId,
            "awakeSkId":_loc3_
         });
         _viewer.update(skillId);
      }
      
      protected function backResetFun(param1:*) : void
      {
         trace(param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = param1.pNum;
         if(param1.heartType == 1)
         {
            _loc2_.key = SkillConst.SKILL1;
         }
         else
         {
            _loc2_.key = SkillConst.SKILL2;
         }
         _loc2_.data.skillId = param1.skillId;
         _loc2_.data.type = SkillConst.REMOVE_AWAKEN;
         _loc2_.data.awakenPoint1 = param1.awakenPoint1;
         _loc2_.data.awakenPoint2 = param1.awakenPoint2;
         facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         facade.sendNotification(SkillConst.UPDATE_AWAKEN_POINT,{
            "skillId":skillId,
            "awakeSkId":0
         });
         _viewer.resetUpdate();
         _loc2_ = new UpdateVo();
         _loc2_.setItemId(param1.itemId,1,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_AWAKEN","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_AWAKEN":
               container.addChild(_viewer);
               _viewer.setData(param1.getBody());
               skillId = param1.getBody().skillId;
               break;
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

