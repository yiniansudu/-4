package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BuffModelManager;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import utils.Physics;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3277_4;
   
   public class E3345 extends MonsterEntity
   {
      
      private static const _sonPosX:Array = [100,200,300,400,500,600,700,800,900];
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff2:Array;
      
      private var _effect3_1:SkillEntity;
      
      private var _eff5:Boolean;
      
      private var _totalTime:int = -1;
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var _effect5_1:SkillEntity;
      
      private var _sonPosXTemp:Array = [];
      
      private var _dieNum:int = 0;
      
      private var _dieTotal:int = 0;
      
      private var _effect5:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E3345()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(_effect3_1 && _effect3_1.deleted)
         {
            if(this.body)
            {
               this.bodyPosition.setxy(_effect3_1.position.x,_effect3_1.position.y - 70);
               if(!(this._effect5_1 || this._effect5))
               {
                  this.display.visible = true;
               }
            }
            _effect3_1 = null;
            if(!(this._effect5_1 || this._effect5))
            {
               toIdle();
            }
         }
         if(_effect5 && _effect5.deleted == false)
         {
            if(_effect5.nowAnimation && _effect5.nowAnimation.currentFrame >= 35)
            {
               addeff5();
            }
         }
         else if(_effect5 && _effect5.deleted)
         {
            _effect5 = null;
         }
         if(_effect5_1 && _effect5_1.deleted)
         {
            this.isReadyCanAI = true;
            this.display.visible = true;
            _effect5_1 = null;
         }
         checkSons();
         if(_sons.length > 0)
         {
            _totalTime -= param1;
            if(_totalTime <= 0)
            {
               _loc2_ = _manConfigVo.skills["effect5"].clone();
               _loc2_.summonMonster = -1;
               _effect5_1 = addSKillEntity("effect5_1",_loc2_,this.position.clone(),false,0);
               removeSons();
               _totalTime = -1;
            }
         }
         if(_dieTotal >= 9 && _totalTime > 0)
         {
            _dieNum = 4;
            this.userVo.isCanNotSubtractHp = false;
            goToDieNoKillBySelf();
         }
         super.advanceTime(param1);
         if(_nowAnimation && _actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 25)
            {
               addeff21(0);
            }
            if(_nowAnimation.currentFrame >= 33)
            {
               addeff21(1);
            }
            if(_nowAnimation.currentFrame >= 42)
            {
               addeff21(2);
            }
            if(_nowAnimation.currentFrame >= 51)
            {
               addeff21(3);
            }
            if(_nowAnimation.currentFrame >= 61)
            {
               addeff21(4);
            }
            if(_nowAnimation.currentFrame >= 71)
            {
               addeff21(5);
            }
            if(_nowAnimation.currentFrame >= 82)
            {
               addeff21(6);
            }
            if(_nowAnimation.currentFrame >= 90)
            {
               addeff21(7);
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Body = null;
         var _loc17_:BodyUserData = null;
         var _loc16_:Material = null;
         if(param1 == "effect3_1")
         {
            param7 = 100;
            param8 = 110;
            param3.y -= 30;
            this.display.visible = false;
            param10 = Skill3277_4;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect3_1")
         {
            _effect3_1 = _loc14_;
            _loc15_ = Physics.Ins.createCircle(new Rectangle(_loc14_.position.x,_loc14_.position.y,50,50));
            _loc15_.gravMass = 0;
            _loc17_ = new BodyUserData();
            _loc17_.entity = null;
            _loc17_.group = "monster";
            _loc15_.userData.data = _loc17_;
            _loc15_.velocity = new Vec2(param2.shootSpeedX,param2.shootSpeedY);
            _loc16_ = new Material(1,0,0,1,0);
            _loc15_.shapes.at(0).material = _loc16_;
            _loc15_.shapes.at(0).filter.collisionGroup = 1;
            _loc15_.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
            Skill3277_4(_loc14_).add(_loc15_);
         }
         return _loc14_;
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         _eff2 = [0,0,0,0,0,0,0,0];
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo.clone();
         }
         var _loc5_:SkillConfigVO = _skillConfigVo;
         var _loc4_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc1_:Vector2D = this.position.clone();
         if(_loc4_)
         {
            _loc1_ = _loc4_.position.clone();
         }
         var _loc3_:Vector2D = _loc1_.subtract(new Vector2D(this.position.x + _skillConfigVo3.x * this.direction,this.position.y + _skillConfigVo3.y));
         var _loc2_:Number = _skillConfigVo3.shootSpeedX;
         _loc5_.shootSpeedX = Math.cos(_loc3_.angle) * _loc2_;
         _loc5_.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
      }
      
      private function addeff21(param1:int) : void
      {
         if(_eff2[param1] == 1)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo2.clone();
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc5_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(param1 == 0)
         {
            _loc4_.x = 70;
            _loc4_.y = -98;
         }
         else if(param1 == 1)
         {
            _loc4_.x = 83;
            _loc4_.y = -106;
         }
         else if(param1 == 2)
         {
            _loc4_.x = 58;
            _loc4_.y = -127;
         }
         else if(param1 == 3)
         {
            _loc4_.x = 42;
            _loc4_.y = -84;
         }
         else if(param1 == 4)
         {
            _loc4_.x = 96;
            _loc4_.y = -116;
         }
         else if(param1 == 5)
         {
            _loc4_.x = 64;
            _loc4_.y = -127;
         }
         else if(param1 == 6)
         {
            _loc4_.x = 98;
            _loc4_.y = -70;
         }
         else if(param1 == 7)
         {
            _loc4_.x = 92;
            _loc4_.y = -96;
         }
         if(_loc3_)
         {
            _loc5_ = _loc3_.position.clone();
         }
         var _loc2_:Vector2D = this.position.subtract(_loc5_);
         _loc4_.shootSpeedX = Math.abs(_loc2_.x) / (_loc4_.shootTime / 1000) / 3;
         _eff2[param1] = [1];
         addSKillEntity(_loc4_.assetLink[0],_loc4_,this.position,true,this.userVo.campId);
      }
      
      override protected function skill4() : void
      {
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      private function checkSons() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _sons.length)
         {
            if(_sons[_loc1_].isDie || _sons[_loc1_].deleted)
            {
               _sons.splice(_loc1_,1);
               _dieTotal = _dieTotal + 1;
               break;
            }
            _loc1_++;
         }
      }
      
      private function removeSons() : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = int(_sons.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            PlayerEntity(_sons[_loc5_]).goToDie();
            _loc5_++;
         }
         _sons.length = 0;
         var _loc1_:Number = _loc4_ / 9;
         var _loc3_:int = _loc1_ * this.userVo.hpMax;
         var _loc2_:int = _loc3_ - this.userVo.hp;
         this.userVo.isCanNotSubtractHp = false;
         this.userVo.updateHP(_loc2_,false);
         isUnbeatable = false;
         isHide = false;
      }
      
      private function addeff5() : void
      {
         if(_eff5)
         {
            return;
         }
         _eff5 = true;
         this.isReadyCanAI = false;
         _totalTime = 20000;
         _sonPosXTemp = _sonPosX.concat();
         _dieTotal = 0;
         if(!_skillConfigVo5)
         {
            _skillConfigVo5 = _manConfigVo.skills["effect5"];
         }
         checkZhaoHuan(_skillConfigVo5);
      }
      
      override public function canCollide() : Boolean
      {
         if(this.display && this.display.visible == false)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(_eff5 == true)
         {
            super.checkZhaoHuan(param1);
            super.checkZhaoHuan(param1);
            super.checkZhaoHuan(param1);
            super.checkZhaoHuan(param1);
            super.checkZhaoHuan(param1);
            super.checkZhaoHuan(param1);
            super.checkZhaoHuan(param1);
            super.checkZhaoHuan(param1);
         }
         super.checkZhaoHuan(param1);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         param1.x = _sonPosXTemp.shift();
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _sons.push(param1);
         param1.setDirection(Math.random() > 0.5 ? 1 : -1);
      }
      
      override public function setToDie() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc3_:Vector2D = null;
         if(_effect5 && _effect5.deleted == false)
         {
            return;
         }
         if(isUnbeatable && isHide && _sons.length > 0)
         {
            return;
         }
         _dieNum = _dieNum + 1;
         if(_dieNum < 4)
         {
            BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
            _eff5 = false;
            this.userVo.isDie = false;
            _loc1_ = 1;
            this.userVo.updateHP(_loc1_,false);
            this.userVo.isCanNotSubtractHp = true;
            clearStiff();
            toIdle();
            this.setVelocity(0,0);
            this.display.visible = false;
            this.isReadyCanAI = false;
            isHide = true;
            _loc2_ = _manConfigVo.skills["effect5"].clone();
            _loc2_.summonMonster = -1;
            _loc3_ = this.position.clone();
            if(_effect3_1)
            {
               _loc3_ = _effect3_1.position.clone();
               _effect3_1.destory();
            }
            _effect5 = addSKillEntity("effect5",_loc2_,_loc3_,false,0);
            ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
            isUnbeatable = true;
            if(_effect5_1)
            {
               _effect5_1.destory();
            }
            _effect5_1 = null;
         }
         else
         {
            super.setToDie();
         }
      }
   }
}

