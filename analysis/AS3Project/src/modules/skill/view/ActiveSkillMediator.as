package modules.skill.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.players.FightSkillVo;
   import models.vo.players.UpdateVo;
   import modules.skill.model.SkillUpgradeModel;
   import modules.skill.utils.SkillConst;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ActiveSkillMediator extends Mediator
   {
      
      private var _viewer:ActiveSkillView;
      
      private var type:int = 1;
      
      private var container:Sprite;
      
      public function ActiveSkillMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new ActiveSkillView();
         _viewer.getXiaFaBtn("btn_ajsz",1).addEventListener("click",onSendMessage);
         _viewer.getXiaFaBtn("btn_cz",1).addEventListener("click",onSendMessage);
         _viewer.getXiaFaBtn("btn_ajsz",2).addEventListener("click",onSendMessage);
         _viewer.getXiaFaBtn("btn_cz",2).addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("change",onChange);
         addSkillEvent();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         addSkillEvent();
      }
      
      private function addSkillEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _viewer.skillItems.length)
         {
            _viewer.skillItems[_loc1_].newAddEventListener(SkillConst.SKILL_LEARN,onSendMessage2);
            _viewer.skillItems[_loc1_].newAddEventListener(SkillConst.SKILL_UPGRADE,onSendMessage2);
            _viewer.skillItems[_loc1_].newAddEventListener(SkillConst.SKILL_AWAKEN,onSendMessage2);
            _loc1_++;
         }
      }
      
      private function onSendMessage2(param1:MoonEvent) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:Object = {"pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum};
         if(param1.type == SkillConst.SKILL_LEARN)
         {
            _loc2_.skillId = int(param1.data.skillId);
            _loc3_ = new RequestVO("scene.playerHandler.learnSkill",_loc2_,backLearn);
            facade.sendNotification("cmdRequestServer",_loc3_);
            facade.sendNotification("OPEN_EFFECT",{
               "label":"s" + param1.data.index,
               "effect":_viewer.getMovieClip("effect_mc")
            });
         }
         else if(param1.type == SkillConst.SKILL_UPGRADE)
         {
            _loc2_.skillId = param1.data.skillId;
            _loc2_.curlevel = param1.data.curlevel;
            _loc3_ = new RequestVO("scene.playerHandler.upgradeSkill",_loc2_,backUpgrade);
            facade.sendNotification("cmdRequestServer",_loc3_);
            facade.sendNotification("OPEN_EFFECT",{
               "label":"s" + param1.data.index,
               "effect":_viewer.getMovieClip("effect_mc")
            });
         }
         else if(param1.type == SkillConst.SKILL_AWAKEN)
         {
            _loc2_.skillId = int(param1.data.skillId);
            _loc2_.awakeningId = param1.data.awakeningId;
            facade.sendNotification("OPEN_AWAKEN",_loc2_);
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
         if(SkillUpgradeModel.getIns().getSkillConfigVOByID(param1["skill"].skillId).heartType == 1)
         {
            _loc2_.key = SkillConst.SKILL1;
         }
         else
         {
            _loc2_.key = SkillConst.SKILL2;
         }
         _loc2_.num = 1;
         facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         _viewer.LearnSkillById(param1["skill"].skillId,param1["skill"].level);
      }
      
      private function backUpgrade(param1:Object) : void
      {
         trace("技能升级成功操作",param1);
         updateSpirit(param1.totalSpirit);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = param1.pNum;
         _loc2_.fightSkillVo = new FightSkillVo();
         _loc2_.fightSkillVo.skillId = int(param1["skillId"]);
         if(SkillUpgradeModel.getIns().getSkillConfigVOByID(param1["skillId"]).heartType == 1)
         {
            _loc2_.key = SkillConst.SKILL1;
         }
         else
         {
            _loc2_.key = SkillConst.SKILL2;
         }
         _loc2_.num = 1;
         facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         _viewer.upgradeSkillById(int(param1["skillId"]));
      }
      
      private function updateSpirit(param1:Number) : void
      {
         UserModelManager.getIns().totalSpirit = param1;
         facade.sendNotification("REFRESH_SPIRIT");
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc3_:RequestProxy = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc4_:String = _loc2_.parent.name;
         type = int(_loc4_.split("_")[2]);
         if(_loc2_.name == "btn_ajsz")
         {
            facade.sendNotification("OPEN_SKILL_KEY_SET",type);
         }
         else if(_loc2_.name == "btn_cz")
         {
            if(type == 1)
            {
               if(_viewer.professionType == 2)
               {
                  CreateComponent.createAutoWarnBar("请切换到心法一再使用孟婆药剂");
                  return;
               }
            }
            else if(type == 2)
            {
               if(_viewer.professionType == 1)
               {
                  CreateComponent.createAutoWarnBar("请切换到心法二再使用孟婆药剂");
                  return;
               }
            }
            if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(108100001))
            {
               createWarnBar();
            }
            else
            {
               _loc3_ = new RequestProxy();
               _loc3_.fastBuyItem({
                  "itemId":108100001,
                  "backFun":createWarnBar,
                  "totalNum":1
               });
            }
         }
      }
      
      private function createWarnBar() : void
      {
         var _loc1_:WarnBar = CreateComponent.createWarnBar("",52);
         _loc1_.newAddEventListener("sure",onWarnbar);
         _loc1_.dataObj = type;
      }
      
      private function onWarnbar(param1:MoonEvent) : void
      {
         var _loc4_:WarnBar = param1.currentTarget as WarnBar;
         var _loc2_:int = int(_loc4_.dataObj);
         _loc4_.newRemoveEventListener("sure",onWarnbar);
         _loc4_.removeFromParent(true);
         _loc4_ = null;
         var _loc3_:RequestVO = new RequestVO("scene.playerHandler.forgetSkill",{
            "heartType":_loc2_,
            "pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum
         },backSetSkill);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function backSetSkill(param1:Object) : void
      {
         trace(param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = param1.pNum;
         _loc2_.data = param1;
         if(param1.heartType == 1)
         {
            _loc2_.key = SkillConst.SKILL1;
         }
         else
         {
            _loc2_.key = SkillConst.SKILL2;
         }
         facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
         _viewer.resetSkill();
         var _loc3_:UpdateVo = new UpdateVo();
         _loc3_.type = 2;
         _loc3_.itemId = 108100001;
         _loc3_.num = 1;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
         UserModelManager.getIns().totalSpirit = param1.totalSpirit;
         facade.sendNotification("REFRESH_SPIRIT");
         facade.sendNotification(Const.NF_UPDATE_KEY_SET);
         CreateComponent.createAutoWarnBar("恭喜你重置技能成功！");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACTIVE_SKILL","CLOSE_VIEW","CHANGE_ROLE_HEAD",SkillConst.UPDATE_AWAKEN_POINT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "OPEN_ACTIVE_SKILL":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "CHANGE_ROLE_HEAD":
               _viewer.updateRoleSkill();
               addSkillEvent();
               break;
            case SkillConst.UPDATE_AWAKEN_POINT:
               _loc2_ = param1.getBody();
               _viewer.updateAwakenSkill(_loc2_);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:int = 0;
         _viewer.newRemoveEventListener("change",onChange);
         _viewer.getXiaFaBtn("btn_ajsz",1).removeEventListener("click",onSendMessage);
         _viewer.getXiaFaBtn("btn_cz",1).removeEventListener("click",onSendMessage);
         _viewer.getXiaFaBtn("btn_ajsz",2).removeEventListener("click",onSendMessage);
         _viewer.getXiaFaBtn("btn_cz",2).removeEventListener("click",onSendMessage);
         _loc1_ = 0;
         while(_loc1_ < _viewer.skillItems.length)
         {
            _viewer.skillItems[_loc1_].newRemoveEventListener(SkillConst.SKILL_LEARN,onSendMessage2);
            _viewer.skillItems[_loc1_].newRemoveEventListener(SkillConst.SKILL_UPGRADE,onSendMessage2);
            _viewer.skillItems[_loc1_].newRemoveEventListener(SkillConst.SKILL_AWAKEN,onSendMessage2);
            _loc1_++;
         }
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

