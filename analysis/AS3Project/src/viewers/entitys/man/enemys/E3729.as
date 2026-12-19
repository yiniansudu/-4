package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.UserModelManager;
   import models.vo.BuffVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3729_2;
   import viewers.entitys.man.enemys.skills.SkillArrowGroundStay;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3729 extends MonsterEntity
   {
      
      private var _inRanges:Array = [];
      
      private var skillConfigVo2:SkillConfigVO;
      
      private var skillConfigVo3:SkillConfigVO;
      
      private var ef_hurtStandBone:Bone;
      
      private var _delay:DelayedCall;
      
      private var yueya:Bone;
      
      private var skillConfigVo5:SkillConfigVO;
      
      private var _noInRanges:Array = [];
      
      private var buffid2:int = 5016901;
      
      private var buff_reduce_hpTotal:Number;
      
      private var isChangeReduce:Boolean;
      
      private var buff_reduce_hpPer:Number;
      
      public var normalCharIds:Array = [3729,3736,3836];
      
      public function E3729()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         GameFrame.juggler.delayCall(addBuff1,33);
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
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:* = null;
         var _loc10_:int = 0;
         var _loc5_:SkillEntity = null;
         var _loc12_:Rectangle = null;
         var _loc14_:Vector.<ICollide> = undefined;
         var _loc7_:int = 0;
         var _loc15_:RoleEntity = null;
         var _loc8_:int = 0;
         var _loc4_:UserVO = null;
         _loc8_ = 0;
         var _loc13_:BuffVO = null;
         var _loc16_:int = 0;
         _loc14_ = undefined;
         _loc7_ = 0;
         _loc15_ = null;
         var _loc11_:Number = NaN;
         super.advanceTime(param1);
         _loc11_ = 8016901;
         var _loc3_:BuffVO = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,8016901);
         if(_loc3_)
         {
            if(yueya && yueya.visible == false)
            {
               yueya.visible = true;
            }
            this.display.alpha = 0.8;
         }
         else if(yueya && yueya.visible)
         {
            yueya.visible = false;
            this.display.alpha = 1;
         }
         var _loc9_:Boolean = false;
         var _loc6_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2Att();
         _noInRanges.length = 0;
         _inRanges.length = 0;
         _loc10_ = 0;
         while(_loc10_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc10_] as SkillEntity;
            if(_loc5_ && _loc5_.effName == "effect2_1" && _loc5_.userVo == this.userVo)
            {
               _loc9_ = true;
               _loc12_ = new Rectangle(_loc5_.position.x - 97,_loc5_.position.y - 90,194,120);
               _loc14_ = BattleModelManager.getIns().getCamp1();
               _loc7_ = 0;
               while(_loc7_ < _loc14_.length)
               {
                  _loc15_ = _loc14_[_loc7_] as RoleEntity;
                  if(_loc15_)
                  {
                     if(_loc12_.contains(_loc15_.position.x,_loc15_.position.y))
                     {
                        if(this._inRanges.indexOf(_loc15_) == -1)
                        {
                           this._inRanges.push(_loc15_);
                        }
                     }
                     else if(this._noInRanges.indexOf(_loc15_) == -1)
                     {
                        this._noInRanges.push(_loc15_);
                     }
                  }
                  _loc7_++;
               }
            }
            _loc10_++;
         }
         if(_loc9_)
         {
            _loc8_ = _inRanges.length - 1;
            while(_loc8_ >= 0)
            {
               if(_inRanges[_loc8_].isDie || _inRanges[_loc8_].deleted)
               {
                  _inRanges.splice(_loc8_,1);
               }
               _loc8_--;
            }
            _loc8_ = 0;
            while(_loc8_ < _inRanges.length)
            {
               _loc4_ = _inRanges[_loc8_].userVo;
               _loc13_ = BuffModelManager.getIns().getManBuffById(_loc4_.entitieId,buffid2);
               if(!_loc13_)
               {
                  BuffModelManager.getIns().createBuff([buffid2],null,1,_loc4_);
               }
               _loc8_++;
            }
            _loc16_ = 0;
            while(_loc16_ < _noInRanges.length)
            {
               if(_inRanges.indexOf(_noInRanges[_loc16_]) < 0)
               {
                  _loc4_ = _noInRanges[_loc16_].userVo;
                  BuffModelManager.getIns().delByconfigId(_loc4_.entitieId,buffid2);
               }
               _loc16_++;
            }
         }
         else
         {
            _loc14_ = BattleModelManager.getIns().getCamp1();
            _loc7_ = 0;
            while(_loc7_ < _loc14_.length)
            {
               _loc15_ = _loc14_[_loc7_] as RoleEntity;
               if(_loc15_)
               {
                  BuffModelManager.getIns().delByconfigId(_loc15_.userVo.entitieId,buffid2);
               }
               _loc7_++;
            }
         }
         if(this.buff_reduce_hpTotal <= -this.userVo.buff_reduce_hpTotal && !isChangeReduce)
         {
            isChangeReduce = true;
            this.userVo.buff_reduce_hpPer = buff_reduce_hpPer;
         }
         if(this.chengMoCount + this.yunXianCount >= 3)
         {
            _loc11_ = 27001301;
            BuffModelManager.getIns().createBuff([_loc11_],null,1,this.userVo);
            this.chengMoCount = this.yunXianCount = 0;
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Bone = null;
         super.onNormalTextureReady();
         if(this._armature)
         {
            _loc1_ = this._armature.getBone("ef_hurtStand");
            if(_loc1_)
            {
               _loc1_.visible = false;
               ef_hurtStandBone = _loc1_;
            }
            yueya = this._armature.getBone("yueya");
            if(yueya)
            {
               yueya.visible = false;
            }
         }
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
         if(currentActionState == 41)
         {
            GameFrame.juggler.delayCall(addatt1,2904);
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!skillConfigVo2)
         {
            skillConfigVo2 = skillConfigVo;
         }
         if(this.normalCharIds.indexOf(this.manConfigVo.id) > -1)
         {
            GameFrame.juggler.delayCall(addeff2,1287,new Vector2D(-90,-330).add(this.position));
            GameFrame.juggler.delayCall(addeff2,1419,new Vector2D(90,-330).add(this.position));
            GameFrame.juggler.delayCall(addeff2,1551,new Vector2D(190,-175).add(this.position));
            GameFrame.juggler.delayCall(addeff2,1683,new Vector2D(-190,-175).add(this.position));
         }
         else
         {
            GameFrame.juggler.delayCall(addeff2,1287,new Vector2D(-90,-330).add(this.position));
            GameFrame.juggler.delayCall(addeff2,1419,new Vector2D(90,-330).add(this.position));
            GameFrame.juggler.delayCall(addeff2,1551,new Vector2D(190,-175).add(this.position));
            GameFrame.juggler.delayCall(addeff2,1683,new Vector2D(100,-17).add(this.position));
            GameFrame.juggler.delayCall(addeff2,1815,new Vector2D(-100,-17).add(this.position));
            GameFrame.juggler.delayCall(addeff2,1947,new Vector2D(-190,-175).add(this.position));
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!this.skillConfigVo3)
         {
            skillConfigVo3 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeff3,1155);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         if(!this.skillConfigVo5)
         {
            skillConfigVo5 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeff5,1716,new Vector2D(600,520));
         GameFrame.juggler.delayCall(addeff5,1914,new Vector2D(770,515));
         GameFrame.juggler.delayCall(addeff5,1914,new Vector2D(430,515));
         GameFrame.juggler.delayCall(addeff5,2112,new Vector2D(260,510));
         GameFrame.juggler.delayCall(addeff5,2112,new Vector2D(940,510));
         GameFrame.juggler.delayCall(addeff5,2310,new Vector2D(90,505));
         GameFrame.juggler.delayCall(addeff5,2310,new Vector2D(1110,505));
      }
      
      private function addatt1() : void
      {
         if(currentActionState != 41 || isDie || deleted)
         {
            return;
         }
         var _loc5_:SkillConfigVO = this.skillConfigVo.clone();
         var _loc6_:Vector2D = this.position.clone();
         var _loc2_:Vector2D = this.devLocal_getTargetPos();
         _loc5_.x = -157;
         _loc5_.y = -274;
         _loc5_.shootThrough = 1;
         _loc5_.assetLink = ["attack1_1"];
         var _loc4_:Vector2D = _loc2_.subtract(new Vector2D(_loc6_.x + _loc5_.x * this.direction,_loc6_.y + _loc5_.y));
         _loc5_.shootSpeedX = Math.abs(_loc4_.length / (_loc5_.shootTime / 1000));
         var _loc3_:Number = _loc5_.shootSpeedX;
         _loc5_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
         _loc5_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
         _loc5_.buffId = [4002501];
         var _loc1_:SkillEntity = this.addSKillEntity(_loc5_.assetLink[0],_loc5_,_loc6_,true,this.userVo.campId,1,2,2,this.layerIndex + 1,SkillArrowGroundStay,1);
         _loc1_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc1_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100 | 0x0400;
      }
      
      private function addeff2(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc5_:Vector2D = this.devLocal_getTargetPos();
         var _loc4_:Vector2D = _loc5_.subtract(param1);
         var _loc6_:SkillConfigVO = this.skillConfigVo2.clone();
         var _loc3_:Number = _loc6_.shootSpeedX;
         _loc6_.shootSpeedX = Math.cos(_loc4_.angle) * _loc3_;
         _loc6_.shootSpeedY = Math.sin(_loc4_.angle) * _loc3_;
         _loc6_.arrow = 0;
         var _loc2_:SkillEntity = addSKillEntity(_loc6_.assetLink[0],_loc6_,param1,true,this.userVo.campId,1,2,2,this.layerIndex + 1,Skill3729_2,1);
         _loc2_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc2_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      private function addeff3() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc4_:Vector2D = this.devLocal_getTargetPos();
         _loc4_.y = this.position.y - 320;
         var _loc1_:Vector2D = _loc4_.clone();
         _loc1_.y = -40;
         var _loc5_:SkillConfigVO = this.skillConfigVo3.clone();
         _loc5_.assetLink = ["effect3_1","effect3_2"];
         _loc5_.shootTime = 495;
         var _loc3_:Number = Math.abs(_loc4_.y - _loc1_.y) / (_loc5_.shootTime / 1000 * 3);
         _loc5_.shootSpeedX = 0;
         _loc5_.shootSpeedY = _loc3_;
         _loc5_.arrow = 0;
         var _loc2_:SkillEntity = addSKillEntity(_loc5_.assetLink[0],_loc5_,_loc1_,true,this.userVo.campId,1,2,2,this.layerIndex + 1,null,1);
      }
      
      private function addeff5(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:SkillEntity = addSKillEntity(skillConfigVo5.assetLink[0],skillConfigVo5,param1,true,this.userVo.campId,1,2,2,this.layerIndex + 1,null,1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         super.addHurtEffect(param1);
         if(ef_hurtStandBone)
         {
            ef_hurtStandBone.visible = true;
            if(_delay)
            {
               GameFrame.juggler.remove(_delay);
            }
            this._delay = GameFrame.juggler.delayCall(hideef_hurtStandBone,99);
         }
      }
      
      private function hideef_hurtStandBone() : void
      {
         if(ef_hurtStandBone)
         {
            ef_hurtStandBone.visible = false;
         }
      }
      
      private function devLocal_getTargetPos() : Vector2D
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = this.position.clone();
         _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         if(!_loc2_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
         }
         if(!_loc2_)
         {
            _loc2_ = this.userVo.getHatredEntity();
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc1_.length > 0 && !_loc2_)
         {
            _loc2_ = _loc1_[0];
         }
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(RoleConfigVO(_loc2_.manConfigVo).targetCenter)
            {
               _loc3_.x += _loc2_.direction * RoleConfigVO(_loc2_.manConfigVo).targetCenter.x;
               _loc3_.y -= RoleConfigVO(_loc2_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc2_.manConfigVo).targetCenter.y == 0)
               {
                  _loc3_.y -= 20;
               }
            }
            else
            {
               _loc3_.y -= 20;
            }
            if(this.body)
            {
               _loc3_.y -= 10;
            }
         }
         return _loc3_;
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      override protected function hide(param1:Number) : void
      {
         if(this.normalCharIds.indexOf(this.manConfigVo.id) > -1)
         {
            return;
         }
         super.hide(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 100 && this.normalCharIds.indexOf(this.manConfigVo.id) > -1)
         {
            this.destory();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function getMustCalProtectPoint() : Boolean
      {
         return true;
      }
      
      override protected function onsendEntityDeadCmd() : void
      {
         var _loc1_:int = 1200;
         if(this.normalCharIds.indexOf(this.manConfigVo.id) > -1)
         {
            _loc1_ = 2900;
            GameFrame.juggler.delayCall(sendEntityDeadCmd,_loc1_);
         }
         else
         {
            sendEntityDeadCmd();
         }
      }
   }
}

