package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4136 extends MonsterEntity
   {
      
      private var skill4_monsterIds:Array;
      
      private var skill4_attackChance:int;
      
      private var skill4_limitAttack:Object;
      
      private var skill4_noFindAddBuffs:Array;
      
      private var skill4_monsterBirths:Array;
      
      private var sons4:Array = [];
      
      private var sons4RightMonsterId:int;
      
      private var attackNum:int;
      
      private var _son1:PlayerEntity;
      
      private var _son1_pos:Vec2 = new Vec2();
      
      private var skill4_hideAddBuffs:Array = [];
      
      private var skill4_showRemoveBuffs:Array = [];
      
      private var _rightPos:Vec2;
      
      private var isSkill4:Boolean;
      
      public function E4136()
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
               this.skill4_monsterIds = this.userVo.configVo.param2.skill4.monsterIds;
               this.skill4_attackChance = this.userVo.configVo.param2.skill4.attackChance;
               this.skill4_limitAttack = this.userVo.configVo.param2.skill4.limitAttack;
               this.skill4_noFindAddBuffs = this.userVo.configVo.param2.skill4.noFindAddBuffs;
               this.skill4_monsterBirths = this.userVo.configVo.param2.skill4.monsterBirths;
               this.skill4_hideAddBuffs = this.userVo.configVo.param2.skill4.hideAddBuffs;
               this.skill4_showRemoveBuffs = this.userVo.configVo.param2.skill4.showRemoveBuffs;
            }
         }
         catch(error:Error)
         {
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc2_:MonsterEntity = null;
         super.advanceTime(param1);
         if(this.sons4.length > 0)
         {
            _loc3_ = false;
            _loc4_ = false;
            _loc5_ = 0;
            while(_loc5_ < this.sons4.length)
            {
               _loc2_ = this.sons4[_loc5_].man;
               if(_loc2_ && _loc2_.userVo && _loc2_.isDie)
               {
                  if(_loc2_.manConfigVo.id == this.sons4RightMonsterId)
                  {
                     _loc3_ = true;
                  }
                  else
                  {
                     this.sons4[_loc5_].man = null;
                     _loc4_ = true;
                  }
                  this.attackNum++;
               }
               _loc5_++;
            }
            if(_loc3_ && attackNum < this.skill4_attackChance + 1)
            {
               this.removeSons4();
               this.show(_rightPos);
               this.toIdle();
               this.toAttack(42);
            }
            else if(attackNum >= this.skill4_attackChance)
            {
               this.removeSons4();
               this.show(_rightPos);
               this.toIdle();
               this.toAttack(44);
               BuffModelManager.getIns().createBuff(this.skill4_noFindAddBuffs,[],1,this.userVo);
            }
         }
         if(isSkill4 && currentActionState != 74)
         {
            toResumeAI();
            this.isCloseAI = false;
            isSkill4 = false;
         }
      }
      
      private function removeSons4() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MonsterEntity = null;
         _loc2_ = 0;
         while(_loc2_ < this.sons4.length)
         {
            if(this.sons4[_loc2_])
            {
               _loc1_ = this.sons4[_loc2_].man;
               if(_loc1_)
               {
                  _loc1_.destory();
               }
            }
            _loc2_++;
         }
         this.sons4.length = 0;
      }
      
      private function show(param1:Vec2) : void
      {
         var _loc3_:int = 0;
         if(this.isDie)
         {
            return;
         }
         this.isReadyCanAI = true;
         this.active = true;
         this.Enabled = true;
         this._isHide = false;
         if(param1 && this.body)
         {
            this.body.position = param1;
         }
         var _loc2_:Array = this.skill4_showRemoveBuffs;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toHide")
         {
         }
         if(param1.frameLabel == "toSummonMonster")
         {
            this.attackNum = 0;
            this.addeffect4son();
            this.toHide();
            BuffModelManager.getIns().createBuff(this.skill4_hideAddBuffs,[],1,this.userVo);
         }
      }
      
      private function toHide() : void
      {
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         this.toIdle();
         this.display.visible = false;
         this._isHide = true;
         this.Enabled = false;
         this.isReadyCanAI = false;
      }
      
      private function addeffect4son() : void
      {
         var _loc5_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         this.removeSons4();
         var _loc3_:int = BattleModelManager.getIns().getRandom() * this.skill4_monsterIds.length;
         this.sons4RightMonsterId = this.skill4_monsterIds[_loc3_];
         SimpleTextLog.getIns().log2("sons4RightMonsterId=",sons4RightMonsterId);
         var _loc1_:Number = 0;
         _loc5_ = 0;
         while(_loc5_ < this.skill4_monsterIds.length)
         {
            _loc2_ = new SkillConfigVO();
            _loc2_.summonMonster = this.skill4_monsterIds[_loc5_];
            _loc2_.summonBuff = [];
            _loc2_.summonCoord = new Point();
            _loc4_ = new Vector2D(this.skill4_monsterBirths[_loc5_][0],this.skill4_monsterBirths[_loc5_][1]);
            this.createSonMonster(_loc2_,_loc4_,1);
            _loc5_++;
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = null;
         var _loc4_:* = null;
         super.addSon(param1);
         param1.isHide = true;
         if(skill4_monsterIds.indexOf(param1.userVo.configVo.id) > -1)
         {
            sons4.push({"man":param1});
            if(param1.userVo.configVo.id == this.sons4RightMonsterId)
            {
               _rightPos = Vec2.weak(param1.position.x,param1.position.y);
               param1.playAni(41,false);
            }
            else
            {
               param1.playAni(71,false);
            }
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
      
      override public function destory() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MonsterEntity = null;
         super.destory();
         _loc2_ = 0;
         while(_loc2_ < this.sons4.length)
         {
            if(this.sons4[_loc2_])
            {
               _loc1_ = this.sons4[_loc2_].man;
               if(_loc1_)
               {
                  _loc1_.destory();
               }
            }
            _loc2_++;
         }
         this.sons4.length = 0;
         if(_son1)
         {
            _son1.goToDie();
            _son1 = null;
         }
      }
   }
}

