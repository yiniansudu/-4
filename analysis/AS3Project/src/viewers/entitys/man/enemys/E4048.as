package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.managers.BuffModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4048 extends MonsterEntity
   {
      
      private var isEffect3:Boolean;
      
      private var damgeRatios:Array;
      
      private var summonIds:Array;
      
      private var summonPos:Array;
      
      private var _allSons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _dieNum:int;
      
      private var _sonDeadCountDown:int = -1;
      
      private var summonDeadCountDownMax:int = 5000;
      
      private var reAppearCoutDownMax:int = 500;
      
      private var bossDeadCoutMax:int = 5;
      
      private var _reAppearTime:int;
      
      private var tempSons:Vector.<MonsterEntity>;
      
      public function E4048()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         E4049;
         E4050;
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.summonIds = this.userVo.configVo.param2.dead_down.summonIds;
               this.summonPos = this.userVo.configVo.param2.dead_down.pos;
               this.summonDeadCountDownMax = this.userVo.configVo.param2.summonDeadCountDownMax;
               this.reAppearCoutDownMax = this.userVo.configVo.param2.reAppearCoutDownMax;
               this.bossDeadCoutMax = this.userVo.configVo.param2.bossDeadCoutMax;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!this.summonIds)
         {
            summonIds = [];
         }
         if(this.summonDeadCountDownMax < 1)
         {
            summonDeadCountDownMax = 5000;
         }
         if(this.reAppearCoutDownMax < 1)
         {
            reAppearCoutDownMax = 500;
         }
         if(this.bossDeadCoutMax < 1)
         {
            bossDeadCoutMax = 5;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc3_:int = 0;
         super.advanceTime(param1);
         if(this.isEffect3 && this.currentActionState != 73)
         {
            this.isEffect3 = false;
            isReadyCanAI = true;
            isCloseAI = false;
         }
         if(_allSons.length > 0)
         {
            _loc2_ = true;
            _loc4_ = 0;
            while(_loc4_ < _allSons.length)
            {
               if(_allSons[_loc4_].isDie && _sonDeadCountDown == -1)
               {
                  _sonDeadCountDown = this.summonDeadCountDownMax;
               }
               if(!_allSons[_loc4_].isDie)
               {
                  _loc2_ = false;
               }
               _loc4_++;
            }
            if(this._sonDeadCountDown > 0)
            {
               this._sonDeadCountDown -= param1;
               if(_loc2_)
               {
                  this._sonDeadCountDown -= summonDeadCountDownMax;
               }
               if(this._sonDeadCountDown <= 0)
               {
                  this._sonDeadCountDown = 0;
                  _loc4_ = 0;
                  while(_loc4_ < _allSons.length)
                  {
                     if(_loc2_)
                     {
                        _allSons[_loc4_].toDie();
                     }
                     else
                     {
                        _allSons[_loc4_].goToDie();
                        _allSons[_loc4_].armature.animation.gotoAndPlay("dead_up");
                     }
                     _loc4_++;
                  }
                  if(!_loc2_)
                  {
                     this._reAppearTime = this.reAppearCoutDownMax;
                     this.tempSons = _allSons.concat();
                  }
                  else
                  {
                     this.toDie();
                  }
                  _allSons.length = 0;
               }
            }
         }
         if(_reAppearTime > 0)
         {
            _reAppearTime -= param1;
            if(_reAppearTime <= 0)
            {
               _reAppearTime = 0;
               if(this.tempSons)
               {
                  _loc3_ = 0;
                  while(_loc3_ < this.tempSons.length)
                  {
                     this.tempSons[_loc3_].goToDie();
                     this.tempSons[_loc3_].destory();
                     _loc3_++;
                  }
                  this.tempSons = null;
               }
               this.reAppear();
            }
         }
      }
      
      private function reAppear() : void
      {
         isReadyCanAI = true;
         isCloseAI = false;
         this.userVo.enabled = true;
         isHide = false;
         _isDie = false;
         isUnbeatable = false;
         this.display.visible = true;
         var _loc1_:int = int(RoleConfigVO(this.manConfigVo).hpMax);
         SimpleTextLog.getIns().log2("hp1=",_loc1_);
         _loc1_ *= Math.pow(2,-this._dieNum);
         SimpleTextLog.getIns().log2("hp2=",_loc1_);
         this.userVo.updateHP(_loc1_,false);
         toAttack(74);
         ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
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
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            isCloseAI = true;
            this.isEffect3 = true;
            toAttack(73);
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc6_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc3_:Point = null;
         var _loc5_:Vector2D = null;
         var _loc2_:int = 0;
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toSummonSon")
         {
            _allSons.length = 0;
            _sonDeadCountDown = -1;
            _loc6_ = 0;
            while(_loc6_ < this.summonIds.length)
            {
               _loc4_ = new SkillConfigVO();
               _loc4_.summonMonster = this.summonIds[_loc6_];
               _loc4_.summonBuff = [];
               _loc4_.summonCoord = new Point();
               _loc3_ = new Point(this.screenRange.x,this.screenRange.y);
               _loc5_ = new Vector2D(_loc3_.x,_loc3_.y);
               _loc5_.x = _loc5_.x + this.summonPos[_loc6_][0];
               _loc5_.y += this.summonPos[_loc6_][1];
               _loc2_ = 1;
               if(_loc6_ == 1)
               {
                  _loc2_ = -1;
               }
               this.CreateSonMonster(_loc4_,_loc5_,_loc2_);
               _loc6_++;
            }
         }
         if(param1.frameLabel == "toHide")
         {
            this.display.visible = false;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _allSons.push(param1);
         var _loc2_:int = int(RoleConfigVO(MonsterEntity(param1).manConfigVo).hpMax);
         SimpleTextLog.getIns().log2("hp1=",_loc2_);
         _loc2_ *= Math.pow(2,-this._dieNum + 1);
         SimpleTextLog.getIns().log2("hp2=",_loc2_);
         MonsterEntity(param1).userVo.setHP(_loc2_);
      }
      
      override public function setToDie() : void
      {
         var _loc1_:int = 0;
         if(isUnbeatable && isHide)
         {
            return;
         }
         _dieNum = _dieNum + 1;
         if(_dieNum < this.bossDeadCoutMax)
         {
            removeMove();
            keyboard.reset();
            keyControl.reset();
            maxVelocity.setxy(0,0);
            this.updateBodyVelocityNow(new Vec2(0,0));
            BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
            isEffect3 = false;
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
            ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
            isUnbeatable = true;
            _armature.animation.gotoAndPlay("dead_down");
         }
         else
         {
            super.setToDie();
         }
      }
      
      private function removeMove() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.skillControls.length)
         {
            this.skillControls[_loc1_].flagDel();
            _loc1_++;
         }
         this.toClearShoot();
      }
   }
}

