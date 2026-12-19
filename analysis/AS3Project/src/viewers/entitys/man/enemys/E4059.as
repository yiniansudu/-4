package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import models.managers.BuffModelManager;
   import models.skills.SkillBullet;
   import models.skills.SkillParam;
   import models.skills.SkillSummon;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4059 extends MonsterEntity
   {
      
      private var oldState:int;
      
      private var _wait:Boolean;
      
      private var otherBoss:E4060;
      
      private var summonCfg:Object;
      
      private var ef_hurtStandBones:Vector.<Bone> = new Vector.<Bone>();
      
      private var _delay:DelayedCall;
      
      private var attack1Cfg:Object;
      
      private var currAttack1PosIndex:int = -1;
      
      private var att1pos:Object = {};
      
      private var att1sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var hasSummonBoss2:Boolean;
      
      private var effect2Cfg:Object;
      
      public function E4059()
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
               this.summonCfg = this.userVo.configVo.param2.summonSkill;
               this.attack1Cfg = this.userVo.configVo.param2.attack1;
               this.effect2Cfg = this.userVo.configVo.param2.effect2;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!summonCfg)
         {
            summonCfg = {
               "type":"summon",
               "x":100,
               "y":525,
               "posArr":0,
               "locateTarget":0,
               "summonOffsetDir":1,
               "shootFrame":33,
               "mids":["4060","1"]
            };
         }
         if(!this.attack1Cfg)
         {
            this.attack1Cfg.mid = 4061;
            this.attack1Cfg = {"pos":[{
               "x":-255,
               "y":58
            },{
               "x":-255,
               "y":58
            },{
               "x":-255,
               "y":58
            }]};
         }
         if(!effect2Cfg)
         {
            effect2Cfg = {
               "arrow":1,
               "alone":0,
               "nextSkillId":0,
               "shootFrame":0,
               "dir":1,
               "shootTime":2000,
               "gravMassScale":0,
               "destroyDelay":0,
               "stayGround":0,
               "assetLink":["effect2_3"],
               "layerIndex":90,
               "shootThrough":1,
               "syncAcState":0,
               "collideWallBomb":0,
               "type":"bullet",
               "shootSpeedX":0,
               "x":0,
               "y":0,
               "shootSpeedY":0
            };
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         super.onNormalTextureReady();
         if(this._armature)
         {
            _loc1_ = ["ef_hurtStand","ef_hurtStand1","ef_hurtStand2","ef_hurtStand3"];
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = this._armature.getBone(_loc1_[_loc3_]);
               if(_loc2_)
               {
                  _loc2_.visible = false;
                  ef_hurtStandBones.push(_loc2_);
               }
               _loc3_++;
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         super.advanceTime(param1);
         var _loc3_:Number = this.userVo.hp / this.userVo.allhpMax;
         if(_loc3_ <= 0.33 && !_wait && !hasSummonBoss2)
         {
            this.isUnbeatable = true;
            _wait = true;
            this.oldState = this.currentActionState;
            isReadyCanAI = false;
         }
         if(_wait)
         {
            if(!getIsAttacking())
            {
               tohide();
               if(!hasSummonBoss2)
               {
                  hasSummonBoss2 = true;
                  summonCfg.summonMonsterInherit = 1;
                  new SkillSummon(this,new SkillParam(summonCfg),new SkillConfigVO());
               }
            }
         }
         _loc4_ = 0;
         while(_loc4_ < this.att1sons.length)
         {
            if(this.att1sons[_loc4_].isDie)
            {
               _loc2_ = int(this.att1pos[this.att1sons[_loc4_].Id]);
               this.attack1Cfg.pos[_loc2_].has = false;
               delete this.att1pos[this.att1sons[_loc4_].Id];
               this.att1sons.splice(_loc4_,1);
               break;
            }
            _loc4_++;
         }
      }
      
      public function tohide() : void
      {
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         toIdle();
         isReadyCanAI = false;
         isCloseAI = true;
         this.display.visible = false;
         this.Enabled = false;
         isHide = true;
         this._wait = false;
         this.notYutuSkill4 = true;
         ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this.userVo);
         this.userVo.setHP(this.userVo.allhpMax * 0.33);
         this.userVo.isCanNotSubtractHp = true;
      }
      
      public function toshow() : void
      {
         isReadyCanAI = true;
         isCloseAI = false;
         this.userVo.enabled = true;
         this.userVo.isCanNotSubtractHp = false;
         isHide = false;
         _isDie = false;
         isUnbeatable = false;
         this.display.visible = true;
         this.Enabled = true;
         this.notYutuSkill4 = false;
         _wait = false;
         ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
      }
      
      override public function CreateSonMonster(param1:SkillConfigVO, param2:Vector2D, param3:int) : void
      {
         trace("this.att1sons.length=" + this.att1sons.length);
         if(param1 && param1.summonMonster == this.attack1Cfg.mid && this.att1sons.length >= this.attack1Cfg.pos.length)
         {
            trace("22222222222222222222");
            return;
         }
         super.CreateSonMonster(param1,param2,param3);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         if(param2.summonMonster == this.attack1Cfg.mid)
         {
            _loc6_ = MathUtil.randNum(0,this.attack1Cfg.pos.length - 1);
            _loc5_ = -1;
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               _loc4_ = int(_loc6_[_loc7_]);
               if(!this.attack1Cfg.pos[_loc4_].has)
               {
                  _loc5_ = _loc4_;
                  this.attack1Cfg.pos[_loc4_].has = true;
                  break;
               }
               _loc7_++;
            }
            if(_loc5_ != -1)
            {
               param1.x = this.position.x + this.attack1Cfg.pos[_loc5_].x;
               param1.y = this.position.y + this.attack1Cfg.pos[_loc5_].y;
            }
            this.currAttack1PosIndex = _loc5_;
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 && param1.userVo && param1.userVo.charID == this.summonCfg.mids[0])
         {
            this.otherBoss = param1 as E4060;
         }
         else if(param1 && param1.userVo && param1.userVo.charID == this.attack1Cfg.mid)
         {
            param1.setLayerIndex(this.layerIndex + 1);
            try
            {
               BattleMap.Ins.swapManLayerChild();
            }
            catch(error:Error)
            {
            }
            this.att1pos[param1.Id] = currAttack1PosIndex;
            this.att1sons.push(param1);
         }
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         super.addHurtEffect(param1);
         if(_delay)
         {
            GameFrame.juggler.remove(_delay);
         }
         _loc3_ = 0;
         while(_loc3_ < ef_hurtStandBones.length)
         {
            _loc2_ = ef_hurtStandBones[_loc3_];
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
         this._delay = GameFrame.juggler.delayCall(hideef_hurtStandBone,99);
      }
      
      private function hideef_hurtStandBone() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Bone = null;
         _loc2_ = 0;
         while(_loc2_ < ef_hurtStandBones.length)
         {
            _loc1_ = ef_hurtStandBones[_loc2_];
            if(_loc1_)
            {
               _loc1_.visible = false;
            }
            _loc2_++;
         }
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc5_:SkillConfigVO = null;
         var _loc4_:SkillBullet = null;
         super.attacked2(param1,param2,param3);
         if(param3 && param3.assetLink[0] == "effect2_1" && param1 && param1 is E4061)
         {
            _loc5_ = getSkillConfigVo(72).clone();
            _loc5_.param = JSON.stringify([this.effect2Cfg]);
            releaseSkc(_loc5_,true,param1.position.clone());
            _loc4_ = this.skillControls[0] as SkillBullet;
            if(_loc4_)
            {
               E4061(param1).burn(effect2Cfg.shootTime,_loc4_.skillEntity);
            }
         }
         else if(param3 && param3.assetLink[0] == "effect1_2" && param1 && param1 is E4061)
         {
            E4061(param1).ice();
         }
         else if(param3 && param3.assetLink[0] == "effect3_1" && param1 && param1 is E4061)
         {
            E4061(param1).lifeTime = 1;
         }
      }
      
      override public function setToDie() : void
      {
         var _loc1_:int = 0;
         if(isHide)
         {
            return;
         }
         if(!this.hasSummonBoss2)
         {
            keyboard.reset();
            keyControl.reset();
            maxVelocity.setxy(0,0);
            this.updateBodyVelocityNow(new Vec2(0,0));
            BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
            this.userVo.isDie = false;
            _loc1_ = 1;
            this.userVo.updateHP(_loc1_,false);
            this.userVo.enabled = false;
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            this.setVelocity(0,0);
            this.isReadyCanAI = false;
            isHide = true;
            isCloseAI = true;
            _isDie = true;
            isUnbeatable = true;
         }
         else
         {
            super.setToDie();
            if(this.otherBoss)
            {
               this.otherBoss.toshow();
               this.otherBoss = null;
            }
         }
      }
   }
}

