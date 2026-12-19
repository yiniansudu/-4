package viewers.container
{
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.ai.AITree;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.UserModelManager;
   import models.vo.BuffVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.container.teamhorse.LookAtFengYin;
   import viewers.container.teamhorse.StartCountWait;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class TiaozhanjingxiangBattleMap extends BattleMap
   {
      
      private static const HPPer:Number = 15;
      
      private var birthNum:int = 0;
      
      private var cloned:Boolean;
      
      private var _delaySend:int;
      
      private var lookItem:LookAtFengYin;
      
      private var currBossUvo:UserVO;
      
      public function TiaozhanjingxiangBattleMap()
      {
         super();
         EventManager.on("onUserDead",this.onUserDead);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         BattleModelManager.getIns().pkUser2 = null;
         EventManager.off("onUserDead",this.onUserDead);
      }
      
      private function onUserDead(param1:UserVO) : void
      {
         ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",{"birthId":this.birthNum},"cmdEntityDead");
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(!cloned)
         {
            this.cloneMy(param1,param2.x,param2.y,param3,param5);
            cloned = true;
         }
         if(param1.charID == 3755)
         {
            BattleModelManager.getIns().pkUser2[this.birthNum].entitieId = param1.entitieId;
            param1 = BattleModelManager.getIns().pkUser2[this.birthNum];
            this.currBossUvo = param1;
            this.create(param1);
            this.birthNum++;
            return null;
         }
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5,param6);
         if(param1.charID == 3027 && param1.campId == 1)
         {
            BuffModelManager.getIns().createBuff(this._levInfo.paramObjc.buffIds || [],[],1,param1);
         }
         return _loc7_;
      }
      
      override public function onMonsterDead(param1:RoleConfigVO, param2:String, param3:UserVO, param4:ManEntity = null) : void
      {
         super.onMonsterDead(param1,param2,param3,param4);
      }
      
      private function create(param1:UserVO) : void
      {
         var _loc2_:RoleEntity = null;
         _loc2_ = createPlayerByUerVO(param1,false);
         _loc2_.setLayerIndex(91);
         var _loc3_:AITree = BehaviorManager.getIns().createAIByAIid(param1.configVo.aiId,_loc2_);
         _loc2_.setScreen(new Rectangle(0,0,screenWidth,_camera.stagePort.height));
         if(!_firstMonster)
         {
            _firstMonster = _loc2_;
         }
      }
      
      private function cloneMy(param1:UserVO, param2:int, param3:int, param4:int, param5:int = 1) : void
      {
         var _loc13_:int = 0;
         var _loc10_:UserVO = null;
         var _loc12_:Object = null;
         var _loc7_:Object = null;
         var _loc11_:UserVO = null;
         var _loc16_:RoleConfigVO = null;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc14_:int = 0;
         var _loc6_:String = null;
         var _loc17_:SkillConfigVO = null;
         BattleModelManager.getIns().pkUser2 = new Vector.<UserVO>();
         _loc13_ = 0;
         while(_loc13_ < 2)
         {
            _loc10_ = UserModelManager.getIns().getCurretPlayerInfo().getUserVoBypNum(1);
            _loc10_ = _loc10_.getRootUservo();
            _loc10_.entitieId = UserVO.EID;
            if(_loc10_.children)
            {
               _loc10_.children.entitieId = _loc10_.entitieId;
            }
            _loc12_ = _loc10_.cloneToObject();
            _loc7_ = _loc10_.children.cloneToObject();
            _loc12_.showFashion = _loc10_.showFashion;
            _loc7_.showFashion = _loc10_.children.showFashion;
            _loc12_.campId = 2;
            _loc7_.campId = 2;
            delete _loc12_.children;
            delete _loc12_.currentChildern;
            delete _loc7_.parent;
            _loc11_ = new UserVO();
            _loc11_.entitieId = _loc10_.entitieId + 1;
            _loc11_.children = new UserVO();
            _loc11_.children.entitieId = _loc11_.entitieId + 1;
            _loc11_.children.parent = _loc11_;
            _loc12_.hp *= 15;
            _loc12_.hpMax *= 15;
            _loc7_.hp *= 15;
            _loc7_.hpMax *= 15;
            _loc11_.buildFromObject(_loc12_);
            _loc11_.children.buildFromObject(_loc7_);
            _loc11_.buff_dmg_rate_on_hurtMan = new Vector.<BuffVO>();
            _loc11_.children.buff_dmg_rate_on_hurtMan = new Vector.<BuffVO>();
            _loc16_ = ManModelManager.getIns().getManById(_loc11_.charID,"role");
            _loc16_ = _loc16_.clone();
            _loc8_ = JSON.parse(param1.configVo.param);
            if(_loc16_.param)
            {
               _loc9_ = JSON.parse(_loc16_.param);
               if(_loc9_ && _loc8_)
               {
                  for(var _loc15_:String in _loc9_)
                  {
                     _loc8_[_loc15_] = _loc9_[_loc15_];
                  }
               }
            }
            _loc16_.param = JSON.stringify(_loc8_);
            _loc16_.fightConfig = _loc16_.fightConfig.clone();
            _loc11_.configVo = _loc16_;
            _loc14_ = _loc11_.charID + 5;
            _loc11_.children.charID = _loc14_;
            _loc16_ = ManModelManager.getIns().getManById(_loc14_,"role");
            _loc16_ = _loc16_.clone();
            _loc9_ = null;
            _loc8_ = JSON.parse(param1.configVo.param);
            if(_loc16_.param)
            {
               _loc9_ = JSON.parse(_loc16_.param);
               if(_loc9_ && _loc8_)
               {
                  for(_loc15_ in _loc9_)
                  {
                     _loc8_[_loc15_] = _loc9_[_loc15_];
                  }
               }
            }
            _loc16_.param = JSON.stringify(_loc8_);
            if(UserModelManager.hasOpenProfession(_loc11_.charID))
            {
               _loc16_.fightConfig = _loc16_.fightConfig.clone();
            }
            _loc11_.children.configVo = _loc16_;
            _loc11_.name = _loc11_.children.name = param1.name;
            _loc11_.entitieId = _loc11_.children.entitieId = param1.entitieId;
            _loc11_.scaleX = _loc11_.children.scaleX = param5;
            _loc11_.ps = _loc11_.children.ps = 3;
            _loc11_.campId = _loc11_.children.campId = 2;
            _loc11_.isPk = _loc11_.children.isPk = true;
            _loc11_.isTeamHorseMonster = _loc11_.isTeamHorseMonster = true;
            _loc11_.currentHorser = null;
            _loc11_.currentPet = null;
            _loc11_.children.currentHorser = null;
            _loc11_.children.currentPet = null;
            for(_loc6_ in _loc11_.configVo.skills)
            {
               _loc17_ = _loc11_.configVo.skills[_loc6_];
               _loc17_.level = 0;
               _loc17_.level = 10;
               if(_loc6_.indexOf("ttack") > -1)
               {
                  _loc17_.level = 1;
                  _loc17_.level2 = 11;
               }
               else if(_loc6_.indexOf("effect") > -1)
               {
                  _loc17_.level = _loc10_.configVo.skills[_loc6_].level;
                  _loc17_.level2 = _loc10_.configVo.skills[_loc6_].level + 10;
                  _loc17_.updateBuff();
                  _loc17_.awakeSKId = _loc10_.configVo.skills[_loc6_].awakeSKId;
                  _loc17_.awakeSkLev = _loc10_.configVo.skills[_loc6_].awakeSkLev;
               }
            }
            for(_loc6_ in _loc11_.children.configVo.skills)
            {
               _loc17_ = _loc11_.children.configVo.skills[_loc6_];
               _loc17_.level = 0;
               _loc17_.level2 = 10;
               if(_loc6_.indexOf("ttack") > -1)
               {
                  _loc17_.level = 1;
                  _loc17_.level2 = 11;
               }
               else if(_loc6_.indexOf("effect") > -1)
               {
                  _loc17_.level = _loc11_.configVo.skills[_loc6_].level;
                  _loc17_.level2 = _loc11_.configVo.skills[_loc6_].level + 10;
                  _loc17_.updateBuff();
                  _loc17_.awakeSKId = _loc10_.children.configVo.skills[_loc6_].awakeSKId;
                  _loc17_.awakeSkLev = _loc10_.children.configVo.skills[_loc6_].awakeSkLev;
               }
            }
            if(_loc13_ == 1)
            {
               _loc11_ = _loc11_.children;
            }
            _loc11_.boss = 1;
            _loc11_.x = param2;
            _loc11_.y = param3;
            BattleModelManager.getIns().pkUser2.push(_loc11_);
            _loc13_++;
         }
      }
      
      override protected function updateUservo(param1:Number) : void
      {
         super.updateUservo(param1);
         if(currBossUvo)
         {
            currBossUvo.advanceTime(param1);
            ApplicationFacade.getInstance().sendNotification("NF_PLAYER_HP_CHANGE",{
               "userVo":currBossUvo,
               "value":1
            });
         }
      }
      
      override protected function createEdgeWall2() : Body
      {
         return null;
      }
      
      override protected function createEdgeWall1() : Body
      {
         return null;
      }
      
      override public function getImmedSend() : Boolean
      {
         this._delaySend = 3000;
         this.lookItem = new LookAtFengYin();
         return false;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         if(this.lookItem)
         {
            this.lookItem.advanceTime(param1);
         }
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         new StartCountWait(this.tipsprite,this._levInfo.paramObjc.startCountDownUI);
      }
      
      override public function createPlayer1(param1:UserVO, param2:int, param3:Boolean) : void
      {
         super.createPlayer1(param1,param2,param3);
         BuffModelManager.getIns().createBuff(this._levInfo.paramObjc.buffIds || [],[],1,this._player1.userVo);
         var _loc4_:int = param1.charID;
         if(_loc4_ < 20000)
         {
            if(_loc4_ > 2005)
            {
               _loc4_ -= 5;
               ManResourceManager.getIns().buildResourceByRoleInBattle(param1.userId,_loc4_,param1.parent.equipments,param1.parent,false,false);
            }
            else
            {
               _loc4_ += 5;
               ManResourceManager.getIns().buildResourceByRoleInBattle(param1.userId,_loc4_,param1.children.equipments,param1.children,false,false);
            }
         }
         else
         {
            if(_loc4_ > 20005)
            {
               _loc4_ -= 5;
               ManResourceManager.getIns().buildResourceByRoleInBattle(param1.userId,_loc4_,param1.parent.equipments,param1.parent,false,false);
            }
            else
            {
               _loc4_ += 5;
               ManResourceManager.getIns().buildResourceByRoleInBattle(param1.userId,_loc4_,param1.children.equipments,param1.children,false,false);
            }
            if(param1.charID == 20001 || param1.charID == 20001 + 5)
            {
               param1.xingMoRatio = this._levInfo.paramObjc.buff51234Ratio || 1;
               BuffModelManager.getIns().createBuff(this._levInfo.paramObjc.buffYutuIds || [],[],1,this._player1.userVo);
            }
         }
      }
      
      override protected function needBuildResouce(param1:UserVO) : Boolean
      {
         var _loc2_:Dictionary = ManResourceManager.getIns().getResourceByRoleId(param1.userId,param1.charID);
         if(_loc2_)
         {
            return false;
         }
         return super.needBuildResouce(param1);
      }
   }
}

