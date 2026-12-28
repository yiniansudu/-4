package modules.skill.view
{
   import flash.display.Sprite;
   import models.managers.NewGuidManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.FightSkillVo;
   import models.vo.players.UpdateVo;
   import modules.skill.utils.SkillConst;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PassiveSkillMediator extends Mediator
   {
      
      private var _viewer:PassiveSkillView;
      
      private var container:Sprite;
      
      public function PassiveSkillMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PassiveSkillView();
         addSkillEvent();
      }
      
      private function addSkillEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _viewer.skillItems.length)
         {
            _viewer.skillItems[_loc1_].newAddEventListener(SkillConst.SKILL_LEARN,onSendMessage);
            _viewer.skillItems[_loc1_].newAddEventListener(SkillConst.SKILL_UPGRADE,onSendMessage);
            _loc1_++;
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:RequestVO = null;
         var _loc3_:Object = param1.data;
         var _loc2_:Object = {"pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum};
         if(param1.type == SkillConst.SKILL_LEARN)
         {
            _loc2_.skillId = _loc3_.skillId;
            _loc2_.passive = _loc3_.passive;
            _loc4_ = new RequestVO("scene.playerHandler.learnSkill",_loc2_,backLearn);
            _loc4_.passiveLevel = _loc3_.curlevel;
            facade.sendNotification("cmdRequestServer",_loc4_);
         }
         else if(param1.type == SkillConst.SKILL_UPGRADE)
         {
            _loc2_.skillId = _loc3_.skillId;
            _loc2_.passive = _loc3_.passive;
            _loc4_ = new RequestVO("scene.playerHandler.upgradeSkill",_loc2_,backUpgrade);
            _loc4_.passiveLevel = _loc3_.curlevel;
            facade.sendNotification("cmdRequestServer",_loc4_);
         }
      }
      
      private function backLearn(param1:Object) : void
      {
         trace("技能学习成功操作",param1);
         updateSpirit(param1.totalSpirit);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = param1.pNum;
         _loc2_.fightSkillVo = new FightSkillVo();
         _loc2_.fightSkillVo.buildFromObject(param1["skill"]);
         _loc2_.key = SkillConst.PASSIVITY;
         facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         _viewer.upgradeSkillById(param1["skill"].skillId);
         CreateComponent.createAutoWarnBar(_viewer.updateStr);
         NewGuidManager.getIns().next();
      }
      
      private function backUpgrade(param1:Object) : void
      {
         var _loc3_:int = 0;
         trace("技能升级成功操作",param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = param1.pNum;
         _loc2_.fightSkillVo = new FightSkillVo();
         _loc2_.fightSkillVo.skillId = int(param1["skillId"]);
         _loc2_.key = SkillConst.PASSIVITY;
         facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         updateSpirit(param1.totalSpirit);
         _viewer.upgradeSkillById(int(param1["skillId"]));
         CreateComponent.createAutoWarnBar(_viewer.updateStr);
         if(param1.itemIds)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.itemIds.length)
            {
               _loc2_ = new UpdateVo();
               _loc2_.itemId = param1.itemIds[_loc3_];
               _loc2_.num = param1.nums[_loc3_];
               _loc2_.type = 2;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
               _loc3_++;
            }
         }
         _viewer.update();
      }
      
      private function updateSpirit(param1:Number) : void
      {
         UserModelManager.getIns().totalSpirit = param1;
         facade.sendNotification("REFRESH_SPIRIT");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PASSIVE_SKILL","CLOSE_VIEW","CHANGE_ROLE_HEAD","CMD_ADD_PROP","REFRESH_SPIRIT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PASSIVE_SKILL":
               container.addChild(_viewer);
               _viewer.refreshLevels();
               break;
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "CHANGE_ROLE_HEAD":
               _viewer.updateRoleSkill();
               addSkillEvent();
               break;
            case "REFRESH_SPIRIT":
            case "CMD_ADD_PROP":
               if(_viewer.parent)
               {
                  _viewer.updateData();
               }
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _viewer.skillItems.length)
         {
            _viewer.skillItems[_loc1_].newRemoveEventListener(SkillConst.SKILL_LEARN,onSendMessage);
            _viewer.skillItems[_loc1_].newRemoveEventListener(SkillConst.SKILL_UPGRADE,onSendMessage);
            _loc1_++;
         }
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

