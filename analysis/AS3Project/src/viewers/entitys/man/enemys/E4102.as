package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.skills.SkillParam;
   import models.vo.BuffVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.container.BattleMap;
   import viewers.container.BattleMapMediator;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4102 extends MonsterEntity
   {
      
      private var skill2SummonPos:Array;
      
      private var skill2Time:int;
      
      private var _attackedMans:Object = {};
      
      private var fs:Object = {};
      
      private var summon_effect4_2Cd:int = 0;
      
      private var effect4_2Cd:int;
      
      private var effect4_2s:Array = [];
      
      private var effect4_2LifeTime:Number = 0;
      
      private var effect4_2Max:Number = 0;
      
      private var isSkill5:Boolean;
      
      private var effect4_2AddBuffIds:Array = [];
      
      private var effect4_2sMoveFrame:int;
      
      private var olds:Array = [];
      
      private var skill3Param:String;
      
      private var skill2SumonLifeTime:int;
      
      private var skill2SumonDeadBuffIds:Array;
      
      private var skill2SumonInheritRito:Number;
      
      private var isSkill4:Boolean;
      
      public function E4102()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               SimpleTextLog.getIns().log2("this.userVo.configVo.param=",this.userVo.configVo.param);
               this.effect4_2AddBuffIds = this.userVo.configVo.param2.effect4_2AddBuffIds;
               this.effect4_2Max = this.userVo.configVo.param2.effect4_2Max;
               this.effect4_2LifeTime = this.userVo.configVo.param2.effect4_2LifeTime;
               this.effect4_2Cd = this.userVo.configVo.param2.effect4_2Cd;
               this.skill2Time = this.userVo.configVo.param2.skill2.sumonTime;
               this.skill2SummonPos = this.userVo.configVo.param2.skill2.sumonPos;
               this.skill2SumonInheritRito = this.userVo.configVo.param2.skill2.sumonInheritRito;
               this.skill2SumonDeadBuffIds = this.userVo.configVo.param2.skill2.sumonDeadBuffIds;
               this.skill2SumonLifeTime = this.userVo.configVo.param2.skill2.sumonLifeTime;
            }
         }
         catch(error:Error)
         {
            effect4_2AddBuffIds = [];
            this.skill2Time = 500;
            this.skill2SummonPos = [100,0];
            this.effect4_2Cd = 300;
            this.effect4_2LifeTime = 10000;
            this.effect4_2Max = 10;
         }
         if(isNaN(skill2SumonInheritRito))
         {
            this.skill2SumonInheritRito = 1;
            this.skill2SumonDeadBuffIds = [];
            this.skill2SumonLifeTime = 10000;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:PlayerEntity = null;
         var _loc6_:Array = null;
         var _loc5_:PlayerEntity = null;
         var _loc2_:PlayerEntity = null;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         super.advanceTime(param1);
         for each(var _loc7_:Object in this._attackedMans)
         {
            _loc4_ = _loc7_.man;
            if(_loc7_.time > 0)
            {
               _loc7_.time -= param1;
               if(_loc7_.time <= 0)
               {
                  createRoleFs(_loc4_);
               }
            }
         }
         for(var _loc9_ in this.fs)
         {
            _loc6_ = this.fs[_loc9_];
            _loc5_ = _loc6_[0];
            _loc2_ = _loc6_[1];
            _loc3_ = int(_loc6_[2]);
            if(_loc5_.isDie || _loc5_.deleted)
            {
               _loc2_.userVo.shareUvo = null;
               _loc2_.goToDie();
               delete this.fs[_loc9_];
            }
            if(_loc2_.isDie || _loc2_.deleted)
            {
               if(!_loc2_.isKillBySelf)
               {
                  BuffModelManager.getIns().createBuff(this.skill2SumonDeadBuffIds,null,1,_loc5_.userVo);
               }
               delete this._attackedMans[_loc5_.entitieId];
               delete this.fs[_loc9_];
            }
            _loc3_ -= param1;
            _loc6_[2] = _loc3_;
            if(_loc3_ <= 0)
            {
               _loc2_.userVo.shareUvo = null;
               _loc2_.goToDie();
            }
         }
         _loc10_ = effect4_2s.length - 1;
         while(_loc10_ >= 0)
         {
            this.effect4_2s[_loc10_][0].advanceTime(param1 / 1000);
            if(this.effect4_2s[_loc10_][2])
            {
               this.effect4_2s[_loc10_][0].display.x += this.effect4_2s[_loc10_][2].x;
               this.effect4_2s[_loc10_][0].display.y += this.effect4_2s[_loc10_][2].y;
            }
            else
            {
               this.effect4_2s[_loc10_][1] -= param1;
               if(this.effect4_2s[_loc10_][1] <= 0)
               {
                  olds.push(this.effect4_2s[_loc10_][0]);
                  this.effect4_2s[_loc10_][0].display.parent.removeChild(this.effect4_2s[_loc10_][0].display);
                  effect4_2s.splice(_loc10_,1);
               }
            }
            _loc10_--;
         }
         if(effect4_2sMoveFrame > 0)
         {
            effect4_2sMoveFrame = effect4_2sMoveFrame - 1;
            if(effect4_2sMoveFrame <= 0)
            {
               _loc8_ = 0;
               while(_loc8_ < effect4_2s.length)
               {
                  try
                  {
                     this.effect4_2s[_loc8_][0].display.parent.removeChild(this.effect4_2s[_loc8_][0].display);
                  }
                  catch(error:Error)
                  {
                  }
                  olds.push(this.effect4_2s[_loc8_][0]);
                  BuffModelManager.getIns().createBuff(this.effect4_2AddBuffIds,null,1,this.userVo);
                  _loc8_++;
               }
               effect4_2s.length = 0;
            }
         }
         if(isSkill4 && currentActionState != 74)
         {
            toResumeAI();
            this.isCloseAI = false;
            isSkill4 = false;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc2_:Array = null;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         if(skillConfigVo && currentActionState == 73)
         {
            if(!skill3Param)
            {
               skill3Param = skillConfigVo.param;
               skillConfigVo.param = null;
            }
            _loc2_ = MathUtil.randNum(0,3);
            _loc1_ = JSON.parse(skill3Param) as Array;
            _loc3_ = _loc2_.shift();
            _loc1_[_loc3_] = _loc1_[_loc3_ + 4];
            _loc1_.length = 4;
            skillConfigVo.param = JSON.stringify(_loc1_);
         }
         super.onBeginSkil();
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         if(currentActionState == 72 && param1.userVo.ps != 3)
         {
            if(!fs[param1.entitieId] && param1.userVo.type == "role")
            {
               this._attackedMans[param1.entitieId] = {
                  "man":param1,
                  "time":this.skill2Time
               };
            }
         }
         if(GameFrame.time - summon_effect4_2Cd >= effect4_2Cd)
         {
            add_effect4_2();
            summon_effect4_2Cd = GameFrame.time;
         }
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         if(currentActionState == 75 && GameFrame.time - summon_effect4_2Cd >= effect4_2Cd)
         {
            add_effect4_2();
            summon_effect4_2Cd = GameFrame.time;
         }
         armature;
      }
      
      override protected function skill4() : void
      {
         var _loc3_:int = 0;
         var _loc1_:DisplayObject = null;
         var _loc2_:Vector2D = null;
         super.skill4();
         _loc3_ = effect4_2s.length - 1;
         while(_loc3_ >= 0)
         {
            _loc1_ = this.effect4_2s[_loc3_][0].display;
            _loc2_ = Vector2D.weak(_loc1_.x,_loc1_.y);
            _loc2_ = this.position.clone().subtract(_loc2_);
            _loc2_ = _loc2_.divide(10);
            effect4_2s[_loc3_][2] = _loc2_;
            _loc3_--;
         }
         effect4_2sMoveFrame = 10;
      }
      
      private function add_effect4_2() : void
      {
         var _loc1_:Armature = null;
         if(this.effect4_2s.length >= this.effect4_2Max)
         {
            return;
         }
         if(olds.length > 0)
         {
            _loc1_ = olds.shift();
         }
         else
         {
            _loc1_ = this.getSkillArmatureAlone("effect4_2");
         }
         if(_loc1_)
         {
            _loc1_.display.x = this.screenRange.x + BattleModelManager.getIns().getRandom() * this.screenRange.width;
            _loc1_.display.y = this.screenRange.y + BattleModelManager.getIns().getRandom() * this.screenRange.height;
            _loc1_.animation.gotoAndPlay("effect4_2");
            BattleMap.Ins.addChild2(_loc1_.display as DisplayObject);
            this.effect4_2s.push([_loc1_,this.effect4_2LifeTime]);
         }
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param1.id == this.protectSkillConfigVo.id)
         {
            toPauseAI();
            isCloseAI = true;
            toAttack(74);
            isSkill4 = true;
         }
      }
      
      private function createRoleFs(param1:PlayerEntity) : void
      {
         var _loc2_:BattleMap = null;
         var _loc4_:BattleMapMediator = ApplicationFacade.getInstance().retrieveMediator("BattleMapMediator") as BattleMapMediator;
         if(!_loc4_)
         {
            return;
         }
         _loc2_ = _loc4_.getViewComponent() as BattleMap;
         var _loc6_:Vector2D = this.position.clone();
         _loc6_.x = _loc6_.x + this.direction * this.skill2SummonPos[0];
         _loc6_.y += this.skill2SummonPos[1];
         var _loc3_:UserVO = cloneRole(param1.userVo,0,1);
         _loc3_.shareUvo = param1.userVo;
         _loc3_.x = _loc6_.x;
         _loc3_.y = _loc6_.y;
         var _loc5_:RoleEntity = _loc2_.CreatePlayerMonsterByUerVO(_loc3_,false);
         this.fs[param1.entitieId] = [param1,_loc5_,this.skill2SumonLifeTime];
         this.addHatred(_loc5_.userVo.entitieId,2147483647);
      }
      
      private function cloneRole(param1:UserVO, param2:int, param3:int, param4:int = 1) : UserVO
      {
         var _loc6_:Object = {
            "colorTransfor":0.5,
            "colorMatrix":[0.2617200016975403,0.12187999486923218,0.01640000008046627,0,58.09999465942383,0.06172000244259834,0.3218800127506256,0.01640000008046627,0,58.099998474121094,0.06172000244259834,0.12187999486923218,0.21640001237392426,0,58.099998474121094,0,0,0,1,0]
         };
         var _loc8_:Object = param1.cloneToObject();
         _loc8_.showFashion = param1.showFashion;
         delete _loc8_.children;
         var _loc7_:UserVO = new UserVO();
         _loc8_.hp = param1.hpMax * this.skill2SumonInheritRito;
         _loc8_.hpMax = param1.hpMax * this.skill2SumonInheritRito;
         _loc7_.buildFromObject(_loc8_);
         _loc7_.parent = null;
         _loc7_.children = null;
         _loc7_.children2 = null;
         _loc7_.type = "role";
         _loc7_.entitieId = UserVO.EID;
         _loc7_.phyDef *= this.skill2SumonInheritRito;
         _loc7_.buff_dmg_rate_on_hurtMan = new Vector.<BuffVO>();
         var _loc5_:RoleConfigVO = ManModelManager.getIns().getManById(_loc7_.charID,"role");
         _loc5_ = _loc5_.clone();
         _loc5_.aiId = 0;
         _loc5_.param = JSON.stringify(_loc6_);
         _loc5_.fightConfig = _loc5_.fightConfig.clone();
         _loc7_.configVo = _loc5_;
         if(UserModelManager.hasOpenProfession(_loc7_.charID))
         {
            _loc5_.fightConfig = _loc5_.fightConfig.clone();
         }
         _loc7_.name = param1.name;
         _loc7_.ps = 3;
         _loc7_.campId = param1.campId;
         _loc7_.currentHorser = null;
         _loc7_.currentPet = null;
         _loc7_.x = param2;
         _loc7_.y = param3;
         return _loc7_;
      }
      
      override public function destory() : void
      {
         var _loc4_:Array = null;
         var _loc2_:PlayerEntity = null;
         var _loc1_:PlayerEntity = null;
         var _loc5_:int = 0;
         var _loc3_:Armature = null;
         super.destory();
         for(var _loc6_ in this.fs)
         {
            _loc4_ = this.fs[_loc6_];
            _loc2_ = _loc4_[0];
            _loc1_ = _loc4_[1];
            _loc1_.goToDie();
            delete this.fs[_loc6_];
         }
         _loc5_ = 0;
         while(_loc5_ < effect4_2s.length)
         {
            try
            {
               this.effect4_2s[_loc5_][0].display.parent.removeChild(this.effect4_2s[_loc5_][0].display);
            }
            catch(error:Error)
            {
            }
            olds.push(this.effect4_2s[_loc5_][0]);
            _loc5_++;
         }
         effect4_2s.length = 0;
         while(olds.length > 0)
         {
            _loc3_ = olds.shift();
            _loc3_.dispose();
         }
      }
      
      override public function addSKillEntityOnSkillBulleAfter(param1:SkillEntity, param2:SkillParam) : void
      {
         super.addSKillEntityOnSkillBulleAfter(param1,param2);
         if(param2 && param2.assetLink[0])
         {
            if(param2.assetLink[0] == "effect2_3")
            {
               param1.advanceTime(33);
            }
         }
      }
   }
}

