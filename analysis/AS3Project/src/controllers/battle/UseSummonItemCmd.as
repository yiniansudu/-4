package controllers.battle
{
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import models.managers.BattleModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   
   public class UseSummonItemCmd extends SimpleCommand
   {
      
      private var user:Object;
      
      private var cb:Object;
      
      private var __data:Object;
      
      public function UseSummonItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:RequestVO = null;
         var _loc4_:Object = param1.getBody();
         this.__data = _loc4_;
         this.user = _loc4_.user;
         this.cb = _loc4_.cb;
         var _loc2_:Boolean = true;
         var _loc3_:PropVo = ItemVoManager.getIns().getPropVoById(_loc4_.itemId);
         if(_loc3_.propType == 27)
         {
            if(_loc3_.id == 127200001 || _loc3_.id == 127200002 || _loc3_.id == 127200003)
            {
               if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isNianShou() == false)
               {
                  CreateComponent.createAutoWarnBar("只限年兽副本使用");
                  return;
               }
            }
            _loc5_ = _loc3_.attributeT1.split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               if(hasMan(_loc5_[_loc7_]) > -1)
               {
                  _loc2_ = false;
                  break;
               }
               _loc7_++;
            }
         }
         if(_loc2_)
         {
            _loc6_ = new RequestVO("scene.playerHandler.useItem1",{
               "itemId":_loc4_.itemId,
               "pNum":_loc4_.pNum
            },onUseComplete);
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc6_);
         }
         else
         {
            CreateComponent.createAutoWarnBar(ManModelManager.getIns().getManById(_loc5_[_loc7_],"monster").name + "已出战");
         }
      }
      
      private function onUseComplete(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc8_:PropVo = null;
         var _loc3_:int = 0;
         var _loc5_:UserVO = null;
         var _loc6_:PlayerEntity = null;
         var _loc9_:Array = null;
         var _loc12_:int = 0;
         var _loc10_:MonsterConfigVO = null;
         var _loc7_:UserVO = null;
         var _loc11_:Vector2D = null;
         var _loc2_:Array = null;
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            _loc4_ = int(param1.itemId);
            _loc8_ = ItemVoManager.getIns().getPropVoById(_loc4_);
            UserModelManager.getIns().getCurretPlayerInfo().removeBagItemById(_loc4_,1);
            facade.sendNotification("REFRESH_BAG",param1);
            if(_loc8_.propType == 27)
            {
               _loc3_ = int(param1.pNum);
               _loc5_ = UserModelManager.getIns().playerUserVo1;
               if(_loc3_ == 2)
               {
                  _loc5_ = UserModelManager.getIns().playerUserVo2;
               }
               refreshBottom(_loc5_.getCurrentUVO());
               _loc6_ = BattleModelManager.getIns().getPlayerByEntityId(_loc5_.entitieId) as PlayerEntity;
               _loc9_ = _loc8_.attributeT1.split(";");
               _loc12_ = 0;
               while(_loc12_ < _loc9_.length)
               {
                  _loc10_ = ManModelManager.getIns().getManById(_loc9_[_loc12_],"monster") as MonsterConfigVO;
                  _loc10_.clone();
                  _loc7_ = UserVO.buildFrom(_loc10_);
                  _loc7_.type = _loc10_.getType();
                  _loc7_.charID = _loc10_.id;
                  _loc7_.configVo = _loc10_;
                  _loc7_.campId = _loc5_.campId;
                  _loc11_ = _loc6_.position.clone();
                  _loc11_.y = _loc11_.y - 30;
                  facade.sendNotification("addMonster",{
                     "userVo":_loc7_,
                     "pos":_loc11_,
                     "birthId":-1,
                     "parent":_loc6_,
                     "scaleX":_loc6_.direction
                  });
                  CreateComponent.createAutoWarnBar("成功召唤" + ManModelManager.getIns().getManById(_loc10_.id,"monster").name);
                  _loc12_++;
               }
            }
            else if(BattleModelManager.getIns().levelInfo)
            {
               _loc2_ = BattleModelManager.getIns().levelInfo.canCarryItemIds;
               if(_loc2_)
               {
                  if(this.user.mode == 3)
                  {
                     ApplicationFacade.getInstance().sendNotification("nfSkillMode",{
                        "user":this.user,
                        "check":1
                     });
                     ApplicationFacade.getInstance().sendNotification("nfItemTypeMode",{
                        "user":this.user,
                        "check":1
                     });
                  }
               }
               this.user = null;
               cb && cb({
                  "itemId":_loc4_,
                  "data":this.__data
               });
               EventManager.emit("onUseItemById",{"itemId":_loc4_});
               this.__data = null;
            }
            if(param1 && param1.hasOwnProperty("buffs"))
            {
               BuffSceneManager.getIns().updateBattle(param1);
            }
         }
      }
      
      private function refreshBottom(param1:UserVO) : void
      {
         if(param1.mode == 3)
         {
            ApplicationFacade.getInstance().sendNotification("nfSkillMode",{
               "user":param1,
               "check":1
            });
            ApplicationFacade.getInstance().sendNotification("nfItemMode",{
               "user":param1,
               "check":1
            });
         }
      }
      
      private function hasMan(param1:int) : int
      {
         var _loc2_:Entity = BattleModelManager.getIns().getPlayerByEntityChar(param1);
         if(_loc2_)
         {
            return 1;
         }
         return -1;
      }
   }
}

