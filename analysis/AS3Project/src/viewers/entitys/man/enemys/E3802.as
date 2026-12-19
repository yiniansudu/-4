package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3802 extends MonsterEntity
   {
      
      private static const queue:Array = [{
         "ac":41,
         "showBones":["qin1"],
         "hideBones":["qin2","qin3"]
      },{
         "ac":71,
         "hideBone":["qin1","qin2","qin3"]
      },{
         "ac":41,
         "showBones":["qin2"],
         "hideBones":["qin1","qin3"]
      },{
         "ac":72,
         "hideBone":["qin1","qin2","qin3"]
      },{
         "ac":41,
         "showBones":["qin3"],
         "hideBones":["qin1","qin2"]
      },{
         "ac":73,
         "hideBone":["qin1","qin2","qin3"]
      },{
         "ac":41,
         "showBones":[],
         "hideBones":[]
      },{
         "ac":75,
         "hideBone":["qin1","qin2","qin3"]
      },{
         "ac":41,
         "showBones":[],
         "hideBones":[]
      },{
         "ac":74,
         "hideBone":["qin1","qin2","qin3"]
      }];
      
      private var attackQueue:Array;
      
      private var time:int = 0;
      
      private var composeBuffs:Array;
      
      private var isEdit:Boolean;
      
      private var _idleCheckFrame:int;
      
      private var isRemoveCurrAc:Boolean;
      
      private var _skillConfigVo4Pos:Object;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var sons:Array = [];
      
      private var sonsCfg:Array;
      
      private var buff_reduce_hpTotal:Number;
      
      private var isChangeReduce:Boolean;
      
      private var buff_reduce_hpPer:Number;
      
      private var sonsIds:Array;
      
      public function E3802()
      {
         super();
      }
      
      override public function setIsEdit(param1:Boolean) : void
      {
         this.isEdit = true;
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:int = 0;
         super.onCreateAfter();
         GameFrame.juggler.delayCall(addBuff1,33);
         this.attackQueue = E3802.queue.concat();
         this.addEventListener("stopSeek",onStopSeek);
         this.toSeek(ActionState.getName(this.attackQueue[0].ac));
         this.composeBuffs = [[2015201,9900401,9900501]];
         this.sonsIds = [];
         if(this.userVo.configVo.param2)
         {
            if(this.userVo.configVo.param2.composeBuffs)
            {
               this.composeBuffs = this.userVo.configVo.param2.composeBuffs;
            }
            _skillConfigVo4Pos = {};
            this.sonsCfg = this.userVo.configVo.param2.skill4.sons;
            _loc1_ = 0;
            while(_loc1_ < this.sonsCfg.length)
            {
               this.sonsIds.push(this.sonsCfg[_loc1_].mid);
               _skillConfigVo4Pos[this.sonsCfg[_loc1_].mid] = [this.sonsCfg[_loc1_].pos[0],this.sonsCfg[_loc1_].pos[1]];
               _loc1_++;
            }
            _skillConfigVo4Pos;
         }
      }
      
      private function addBuff1() : void
      {
         var _loc1_:int = 48000101;
         BuffModelManager.getIns().createBuff([_loc1_],null,1,this.userVo);
         this.userVo.buff_reduce_hpPer = 1;
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param1.config.type == 48)
         {
            if(this.userVo)
            {
               buff_reduce_hpTotal = param1.config.attributeV1 * this.userVo.allhpMax;
               buff_reduce_hpPer = param1.config.attributeV2;
               SimpleTextLog.getIns().log2("thisbuff_reduce_hpTotal",buff_reduce_hpTotal,"buff_reduce_hpPer=" + buff_reduce_hpPer);
            }
         }
      }
      
      protected function updateManDir(param1:int) : void
      {
         var _loc2_:int = 1;
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc3_)
         {
            _loc3_ = this.getPlayer();
         }
         if(_loc3_)
         {
            if(_loc3_.position.x < this.position.x)
            {
               _loc2_ = -1;
            }
            ManEntity(this).updateDirection(_loc2_);
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc3_:Bone = null;
         this.isRemoveCurrAc = false;
         if(this.getChengMoCanNotRelease(param1) || getCanNotAttack())
         {
            this._idleCheckFrame = 10;
            return;
         }
         super.toAttack(param1);
         var _loc2_:Array = this.attackQueue[0].showBones || [];
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = this._armature.getBone(_loc2_[_loc4_]);
            if(_loc3_)
            {
               _loc3_.visible = true;
            }
            _loc4_++;
         }
         _loc2_ = this.attackQueue[0].hideBones || [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = this._armature.getBone(_loc2_[_loc4_]);
            if(_loc3_)
            {
               _loc3_.visible = false;
            }
            _loc4_++;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:MonsterEntity = null;
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         super.advanceTime(param1);
         if(this.buff_reduce_hpTotal <= -this.userVo.buff_reduce_hpTotal && !isChangeReduce)
         {
            isChangeReduce = true;
            this.userVo.buff_reduce_hpPer = buff_reduce_hpPer;
         }
         if(this.chengMoCount + this.yunXianCount >= 3)
         {
            _loc2_ = 27001301;
            BuffModelManager.getIns().createBuff([_loc2_],null,1,this.userVo);
            this.chengMoCount = this.yunXianCount = 0;
         }
         if(_idleCheckFrame > 0)
         {
            _idleCheckFrame = _idleCheckFrame - 1;
            if(_idleCheckFrame <= 0)
            {
               this.toSeek(ActionState.getName(this.attackQueue[0].ac));
            }
         }
         if(_AI)
         {
            _AI.advanceTime(param1);
         }
         this.time += param1;
         if(this.time >= 1000)
         {
            this.time -= 1000;
            this.checkBuff();
         }
         _loc7_ = 0;
         while(_loc7_ < this.sons.length)
         {
            _loc3_ = this.sons[_loc7_];
            _loc5_ = _loc3_.man;
            _loc3_.curTime += param1;
            if(_loc3_.curTime >= 2000)
            {
               _loc3_.curTime -= 2000;
               _loc3_.time -= 2000;
               BuffModelManager.getIns().createBuff(_loc3_.buff1Ids,[],1,this.userVo);
               if(_loc3_.time <= 0)
               {
                  _loc5_.goToDie();
               }
            }
            _loc7_++;
         }
         _loc7_ = this.sons.length - 1;
         while(_loc7_ >= 0)
         {
            _loc3_ = this.sons[_loc7_];
            _loc5_ = _loc3_.man;
            if(_loc5_.isDie || _loc5_.deleted)
            {
               this.sons.splice(_loc7_,1);
               if(this.sons.length == 0)
               {
                  _loc4_ = _loc3_.removeBuffIds;
               }
            }
            _loc7_--;
         }
         if(_loc4_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,_loc4_[_loc6_]);
               _loc6_++;
            }
         }
      }
      
      private function checkBuff() : void
      {
         var _loc9_:int = 0;
         var _loc1_:Entity = null;
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(this.isEdit)
         {
            return;
         }
         var _loc4_:Array = BattleModelManager.getIns().getManNoCamp(this.userVo.campId);
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc9_];
            if(_loc1_ && _loc1_.userVo)
            {
               _loc5_ = 0;
               while(_loc5_ < this.composeBuffs.length)
               {
                  _loc2_ = this.composeBuffs[_loc5_];
                  _loc3_ = _loc2_.concat();
                  _loc3_.shift();
                  _loc8_ = int(_loc3_.length);
                  _loc6_ = 0;
                  while(_loc6_ < _loc3_.length)
                  {
                     if(BuffModelManager.getIns().getManBuffById(_loc1_.userVo.entitieId,_loc3_[_loc6_]))
                     {
                        _loc8_--;
                        SimpleTextLog.getIns().log2("has=" + _loc8_,_loc3_[_loc6_]);
                     }
                     _loc6_++;
                  }
                  if(_loc8_ == 0)
                  {
                     _loc7_ = 0;
                     while(_loc7_ < _loc3_.length)
                     {
                        BuffModelManager.getIns().delByconfigId(_loc1_.userVo.entitieId,_loc3_[_loc7_]);
                        _loc7_++;
                     }
                     BuffModelManager.getIns().createBuff([_loc2_[0]],[],1,_loc1_.userVo);
                  }
                  _loc5_++;
               }
            }
            _loc9_++;
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc3_:int = 0;
         var _loc1_:String = null;
         var _loc2_:Bone = null;
         if(this.isEdit)
         {
            super.onAnimationPlayComplete();
         }
         else if(_actionState == this.attackQueue[0].ac)
         {
            if(this.attackQueue.hieBone)
            {
               _loc3_ = 0;
               while(_loc3_ < this.attackQueue.hieBone.length)
               {
                  _loc1_ = this.attackQueue.hieBone[_loc3_];
                  _loc2_ = this._armature.getBone(_loc1_);
                  if(_loc2_)
                  {
                     _loc2_.visible = false;
                  }
                  _loc3_++;
               }
            }
            if(_actionState == 72 || _actionState == 75)
            {
               this.toNext(true);
            }
            else
            {
               this.toNext(false);
            }
         }
      }
      
      private function toNext(param1:Boolean = false) : void
      {
         this.attackQueue.shift();
         if(this.attackQueue.length == 0)
         {
            this.attackQueue = E3802.queue.concat();
            this.away();
            return;
         }
         if(param1)
         {
            this.away();
            return;
         }
         this.toSeek(ActionState.getName(this.attackQueue[0].ac));
      }
      
      protected function onStopSeek(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         if(this.isEdit)
         {
            return;
         }
         if(this.isRemoveCurrAc)
         {
            this.isRemoveCurrAc = false;
            this.attackQueue.shift();
            if(this.attackQueue.length == 0)
            {
               this.attackQueue = E3802.queue.concat();
            }
         }
         if(this.attackQueue[0].ac == 74)
         {
            _loc2_ = this.userVo.hp / this.userVo.hpMax;
            if(_loc2_ >= 0.8)
            {
               this.attackQueue.shift();
            }
         }
         if(this.attackQueue.length == 0)
         {
            this.attackQueue = E3802.queue.concat();
            this.away();
            return;
         }
         this.updateManDir(this.attackQueue[0].ac);
         this.toAttack(this.attackQueue[0].ac);
      }
      
      private function toSeek(param1:String) : void
      {
         var _loc2_:Array = null;
         if(this.isEdit)
         {
            return;
         }
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc3_)
         {
            _loc3_ = this.getPlayer();
         }
         if(_loc3_)
         {
            _loc2_ = this.getSkillScope(param1);
            if(_loc2_)
            {
            }
            gotoSeek(_loc3_,_loc2_,0,3000,null);
         }
         if(!_loc3_)
         {
            this.toIdle();
            this._idleCheckFrame = 10;
         }
      }
      
      private function away() : void
      {
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc1_)
         {
            _loc1_ = this.getPlayer();
         }
         this.removeEventListener("stopAway",onStopAway);
         if(_loc1_)
         {
            this.gotoAway(_loc1_,[3000],null);
            this.addEventListener("stopAway",onStopAway);
         }
      }
      
      protected function onStopAway(param1:Event) : void
      {
         this.toSeek(ActionState.getName(this.attackQueue[0].ac));
      }
      
      override protected function hurt() : void
      {
         if(currentActionState == 41 || currentActionState == 71 || currentActionState == 72 || currentActionState == 73 || currentActionState == 74 || currentActionState == 75)
         {
            this.isRemoveCurrAc = true;
         }
         super.hurt();
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
         this._idleCheckFrame = 10;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         this.ZhaoHuan2(this._skillConfigVo4);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         this._skillConfigVo4 = param1;
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         param1.setXY(_skillConfigVo4Pos[param2.summonMonster][0],_skillConfigVo4Pos[param2.summonMonster][1]);
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      protected function ZhaoHuan2(param1:SkillConfigVO) : void
      {
         param1 = param1.clone();
         param1.summonMonster = this.sonsIds[0];
         this.checkZhaoHuan2(param1);
         param1 = param1.clone();
         param1.summonMonster = this.sonsIds[1];
         this.checkZhaoHuan2(param1);
         param1 = param1.clone();
         param1.summonMonster = this.sonsIds[2];
         this.checkZhaoHuan2(param1);
      }
      
      protected function checkZhaoHuan2(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         super.addSon(param1);
         _loc5_ = 0;
         while(_loc5_ < sonsCfg.length)
         {
            if(param1.userVo.configVo.id == sonsCfg[_loc5_].mid)
            {
               _loc2_ = sonsCfg[_loc5_].summonTime * 1000;
               _loc3_ = sonsCfg[_loc5_].buff1Ids;
               _loc4_ = sonsCfg[_loc5_].removeBuffIds;
               break;
            }
            _loc5_++;
         }
         sons.push({
            "man":param1,
            "time":_loc2_,
            "curTime":0,
            "buff1Ids":_loc3_,
            "removeBuffIds":_loc4_
         });
      }
      
      override public function destory() : void
      {
         var _loc2_:* = null;
         var _loc4_:int = 0;
         var _loc1_:Object = null;
         var _loc3_:MonsterEntity = null;
         _loc4_ = 0;
         while(_loc4_ < this.sons.length)
         {
            _loc1_ = this.sons[_loc4_];
            _loc3_ = _loc1_.man;
            _loc3_.goToDie();
            _loc4_++;
         }
         this.sons.length = 0;
         super.destory();
      }
   }
}

