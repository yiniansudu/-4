package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.ai.AITree;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3788 extends MonsterEntity
   {
      
      private var currTime:Number = 0;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var currCd:Number = 0;
      
      private var hpPer:Array = [0.25,0.5,0.75];
      
      private var escapePos:Vector2D = new Vector2D();
      
      private var posArr:Array = [];
      
      private var escapeTime:int;
      
      private var currEscapeTime:int;
      
      private var posInd:int;
      
      private var _aiTree:AITree;
      
      private var aiId:int;
      
      private var exclude:Array;
      
      private var curRnd:int;
      
      private var total:int;
      
      public function E3788()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         var _loc3_:int = 0;
         super.onCreateAfter();
         currCd = -100000;
         var _loc2_:PlayerEntity = this.getPlayer2();
         var _loc1_:PlayerEntity = this.getPlayer1();
         if(_loc2_)
         {
            this.addHatred(_loc2_.userVo.entitieId,1);
         }
         if(_loc1_)
         {
            this.addHatred(_loc1_.userVo.entitieId,1);
         }
         if(this.userVo.configVo.param2)
         {
            this.posArr = [];
            _loc3_ = 0;
            while(_loc3_ < this.userVo.configVo.param2.pos.length)
            {
               this.posArr.push(new Vec2(this.userVo.configVo.param2.pos[_loc3_],this.userVo.configVo.param2.pos[_loc3_ + 1]));
               _loc3_ += 2;
            }
            escapePos.setXY(this.userVo.configVo.param2.escapePos[0],this.userVo.configVo.param2.escapePos[1]);
            escapeTime = this.userVo.configVo.param2.escapeTime;
            aiId = this.userVo.configVo.param2.aiId;
            this.exclude = this.userVo.configVo.param2.exclude || [];
         }
         else
         {
            this.posArr = [new Vec2(1080,1312),new Vec2(1032,832),new Vec2(232,768),new Vec2(232,1280)];
            escapePos.setXY(100,100);
            escapeTime = 10000;
            aiId = 30002;
            exclude = [];
         }
         this.posInd = 5;
         _aiTree = BehaviorManager.getIns().createAIByAIid(aiId,this);
      }
      
      override public function toClearShoot() : void
      {
         super.toClearShoot();
         if(this.body)
         {
            this.body.shapes.at(0).filter.collisionMask = 0x0100 | 0x0400 | 0x0800 | 0x2000 | 0x040000 | 0x080000;
            this.body.shapes.at(1).filter.collisionMask = 0x0100 | 0x0400 | 0x0800 | 0x2000 | 0x040000 | 0x080000;
         }
         this.isReadyCanAI = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vector.<Entity> = undefined;
         var _loc4_:Vec2 = null;
         var _loc3_:Vector2D = null;
         if(total > 0)
         {
            total = total - 1;
            if(total < 0)
            {
               this.standInGround();
            }
         }
         if(this.currEscapeTime > 0)
         {
            this.currEscapeTime -= param1;
            if(this.currEscapeTime > 0)
            {
               return;
            }
            this.body.position = this.posArr[0].copy();
            this.isReadyCanAI = true;
         }
         this.currTime += param1;
         if(this.currTime >= 1000)
         {
            if(this.userVo.hp / this.userVo.hpMax <= this.hpPer[this.hpPer.length - 1])
            {
               this.hpPer.pop();
               this.toAttack(73);
               this.isReadyCanAI = false;
               this.currEscapeTime = this.escapeTime;
               return;
            }
            this.currTime -= 1000;
            if(!this._skillConfigVo1)
            {
               _skillConfigVo1 = this.getSkillConfigVo(71);
            }
            _loc2_ = BattleModelManager.getIns().getManInAttackRangeView(this,"effect1");
            if(_loc2_.length > 0 && GameFrame.time - this.currCd >= _skillConfigVo1.cd)
            {
               this.currCd = GameFrame.time;
               this.random();
               this.posInd = this.curRnd;
               _loc4_ = this.posArr[this.posInd];
               _loc3_ = new Vector2D(_loc4_.x,_loc4_.y).subtract(this.position);
               if(_loc3_.y > 0)
               {
                  this.toAttack(72);
               }
               else
               {
                  this.toAttack(71);
               }
               this.isReadyCanAI = false;
               if(this.body)
               {
                  this.body.shapes.at(0).filter.collisionMask = 0x0100 | 0x0400 | 0x0800 | 0x040000 | 0x080000;
                  this.body.shapes.at(1).filter.collisionMask = 0x0100 | 0x0400 | 0x0800 | 0x040000 | 0x080000;
               }
            }
         }
         super.advanceTime(param1);
      }
      
      private function random() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = null;
         var _loc2_:int = Math.random() * this.posArr.length;
         while(_loc2_ == this.posInd)
         {
            _loc2_ = Math.random() * this.posArr.length;
         }
         _loc3_ = 0;
         while(_loc3_ < this.exclude.length)
         {
            _loc1_ = this.exclude[_loc3_];
            if(_loc1_.indexOf(_loc2_) > -1 && _loc1_.indexOf(this.posInd) > -1)
            {
               this.random();
               return;
            }
            _loc3_++;
         }
         this.curRnd = _loc2_;
      }
      
      override protected function beforeBuidSkill(param1:Object) : void
      {
         var _loc5_:Vec2 = null;
         var _loc3_:Vector2D = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(param1.type == "jump")
         {
            _loc5_ = this.posArr[this.posInd];
            SimpleTextLog.getIns().log2("pos===",_loc5_);
            SimpleTextLog.getIns().log2("this.posInd===",this.posInd);
            _loc3_ = new Vector2D(_loc5_.x,_loc5_.y).subtract(this.position);
            if(_loc3_.x < 0)
            {
               this.updateDirection(-1);
            }
            else
            {
               this.updateDirection(1);
            }
            _loc4_ = 11;
            _loc2_ = Math.abs(_loc3_.y);
            while(_loc2_ >= 0)
            {
               _loc4_ += 11;
               _loc2_ -= _loc4_ / 11;
               this.total++;
            }
            if(_loc3_.y < 0)
            {
               _loc4_ *= -1;
            }
            param1.shootSpeedY = _loc4_;
            param1.shootTime = this.total * 33;
            if(_loc3_.y > 0)
            {
               param1.jumpDown = true;
            }
            param1.targetFixedPos = [_loc5_.x,_loc5_.y];
         }
         super.beforeBuidSkill(param1);
      }
      
      protected function standInGround() : void
      {
         if(this.body)
         {
            this.body.shapes.at(0).filter.collisionMask = 0x0100 | 0x0400 | 0x0800 | 0x2000 | 0x040000 | 0x080000;
            this.body.shapes.at(1).filter.collisionMask = 0x0100 | 0x0400 | 0x0800 | 0x2000 | 0x040000 | 0x080000;
         }
      }
   }
}

