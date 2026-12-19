package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   
   public class E3542 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _effect3_1:SkillEntity;
      
      private var _effect3_2:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _son:E3543;
      
      private var _effect3_11:SkillEntity;
      
      public function E3542()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         _effect3_2 = null;
         _effect3_1 = null;
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         var _loc2_:Vector2D = null;
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo.clone();
         }
         super.skill2();
         var _loc1_:Vector2D = this.position.clone();
         _loc2_ = _loc1_.clone();
         _loc2_.x += this.direction * 65;
         _loc2_.y += -42;
         GameFrame.juggler.delayCall(addeff2_2,1617,_loc2_);
         _loc2_ = _loc1_.clone();
         _loc2_.x += this.direction * 39;
         _loc2_.y += -76;
         GameFrame.juggler.delayCall(addeff2_2,1914,_loc2_);
         _loc2_ = _loc1_.clone();
         _loc2_.x += 0;
         _loc2_.y += -84;
         GameFrame.juggler.delayCall(addeff2_2,2244,_loc2_);
      }
      
      private function addeff2_2(param1:Vector2D) : void
      {
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = null;
         if(isDie || deleted)
         {
            return;
         }
         var _loc5_:SkillConfigVO = _skillConfigVo2.clone();
         var _loc4_:PlayerEntity = getHatredEntity();
         if(_loc4_)
         {
            _loc2_ = _loc4_.position.clone();
            _loc2_.y -= 20;
            _loc2_.x += this.direction * 20;
            _loc3_ = param1.subtract(_loc2_);
            _loc5_.shootSpeedX = Math.abs(_loc3_.x) / (_loc5_.shootTime / 1000) / 3;
         }
         addSKillEntity(_loc5_.assetLink[0],_loc5_,param1,true,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         _effect3_1 = null;
         _effect3_11 = null;
         _effect3_2 = null;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo.clone();
         }
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         if(_son)
         {
            _son.toAttack(75);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState == 73)
         {
            this._buff_ba_ti = true;
            if(nowAnimation && nowAnimation.currentFrame >= 17)
            {
               addEff3_1();
            }
         }
         if(_effect3_1)
         {
            if(_effect3_1.body.velocity.y > 0)
            {
               addEff3_11();
               _effect3_1.destory();
               _effect3_1 = null;
            }
         }
         if(_effect3_11)
         {
            if(_effect3_11.deleted)
            {
               addEff3_2();
               _effect3_11 = null;
            }
         }
         if(_effect3_2 && _effect3_2.deleted)
         {
            if(this.body)
            {
               this.bodyPosition.setxy(_effect3_2.position.x,_effect3_2.position.y - 60);
            }
            _effect3_2 = null;
            _effect3_1 = null;
            _effect3_11 = null;
            this.display.visible = true;
            toIdle();
         }
         super.advanceTime(param1);
      }
      
      private function addEff3_11() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_effect3_11)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo3.clone();
         _loc1_.shootTime = 10000;
         _loc1_.shootSpeedX = 0;
         _loc1_.shootSpeedY = 400;
         _loc1_.gravity = 1;
         var _loc2_:Vector2D = _effect3_1.position.clone();
         _effect3_11 = addSKillEntity("effect3_1",_loc1_,_loc2_,true,this.userVo.campId);
         _effect3_11.body.shapes.at(0).filter.collisionGroup = 128;
         _effect3_11.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400 | 0x0100;
      }
      
      private function addEff3_2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_effect3_2)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo3.subs[0].clone();
         _loc1_.shootTime = -1;
         _loc1_.shootSpeedX = 0;
         _loc1_.shootSpeedY = 0;
         var _loc2_:Vector2D = _effect3_11.position.clone();
         _effect3_2 = addSKillEntity("effect3_2",_loc1_,_loc2_,false,this.userVo.campId);
         BattleMap.Ins.OnBossSkill3();
      }
      
      private function addEff3_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_effect3_1 || _effect3_11 || _effect3_2)
         {
            return;
         }
         this.display.visible = false;
         var _loc4_:SkillConfigVO = _skillConfigVo3.clone();
         var _loc3_:Vector2D = this.position.clone();
         var _loc2_:PlayerEntity = this.getPlayer();
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
         }
         var _loc1_:Vector2D = _loc3_.subtract(new Vector2D(this.position.x,this.position.y));
         _loc4_.shootSpeedX = Math.abs(Math.cos(_loc1_.angle) * _skillConfigVo3.shootSpeedX);
         _loc4_.shootSpeedX = Math.abs(_loc1_.x) / 3;
         _loc4_.shootTime = 10000;
         _effect3_1 = addSKillEntity("effect3_1",_loc4_,new Vector2D(this.position.x,this.position.y - 60),true,this.userVo.campId);
         _effect3_1.body.shapes.at(0).filter.collisionGroup = 128;
         _effect3_1.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         _effect3_1.body.shapes.at(0).filter.fluidMask = 0;
         _effect3_1.body.shapes.at(0).fluidEnabled = false;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = null;
         if(param1 == "effect3_1")
         {
            param7 = 40;
            param8 = 60;
         }
         if(param1 == "effect3_1" && param2.shootSpeedY > 0)
         {
            param7 = 40;
            param8 = 110;
            _loc14_ = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,SkillArrowGround,param11,param12);
         }
         else
         {
            _loc14_ = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         }
         if(_loc14_)
         {
            _loc14_.body.shapes.at(0).fluidEnabled = false;
            _loc14_.body.shapes.at(0).filter.fluidMask = 0;
         }
         return _loc14_;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 73)
         {
            _buff_ba_ti = false;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         param1.x = this.screenRange.x + this.screenRange.width / 2;
         param1.y = 1200;
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override public function addSon(param1:Entity) : void
      {
         if(_son)
         {
            _son.goToDie();
            _son = null;
         }
         if(param1 is E3543)
         {
            _son = param1 as E3543;
         }
         super.addSon(param1);
      }
   }
}

