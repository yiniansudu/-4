package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.E3222_Attack;
   
   public class E3338 extends MonsterEntity
   {
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var _canZ:Boolean;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _hided:Boolean;
      
      private var _nowInSon:Entity;
      
      private var _sonPos:Vector2D = new Vector2D();
      
      private var _changeNum:int = 0;
      
      private var _poss:Vector.<Vector2D> = new Vector.<Vector2D>();
      
      private var _eff2:Boolean;
      
      public function E3338()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function canCollide() : Boolean
      {
         if(_hided)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Entity = null;
         var _loc3_:Array = null;
         _loc4_ = 0;
         while(_loc4_ < _sons.length)
         {
            _loc2_ = _sons[_loc4_];
            if(_loc2_ && _loc2_.isDie && this._nowInSon)
            {
               if(_loc2_.Id == this._nowInSon.Id)
               {
                  showMan();
               }
               _sons.splice(_loc4_,1);
               break;
            }
            _loc4_++;
         }
         super.advanceTime(param1);
         if(currentActionState == 74)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 20 && _canZ == false)
            {
               _canZ = true;
               checkZhaoHuan(_skillConfigVo4);
            }
            else if(nowAnimation && nowAnimation.currentFrame >= 35 && _hided == false)
            {
               _hided = true;
               _loc3_ = MathUtil.randNum(0,_sons.length - 1);
               if(_loc3_.length > 0)
               {
                  _nowInSon = _sons[_loc3_[0]];
                  this.bodyPosition.setxy(_nowInSon.position.x,_nowInSon.position.y - 60);
                  this.isUnbeatable = true;
                  _changeNum = 0;
                  GameFrame.juggler.delayCall(startChange,825);
               }
               else
               {
                  showMan();
               }
            }
         }
         else if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame > 40)
            {
               addEff2_3();
            }
         }
      }
      
      private function addEff2_3() : void
      {
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc8_:SkillConfigVO = skillConfigVo.clone();
         _loc8_.level = 0;
         var _loc6_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc6_)
         {
            _eff2 = false;
            return;
         }
         var _loc9_:Vector2D = _loc6_.position.clone();
         _loc9_.y = _loc9_.y - 60;
         var _loc7_:Vector2D = this.position.clone();
         _loc7_.x = _loc7_.x + this.direction * 116;
         _loc7_.y += -366;
         var _loc5_:Vector2D = _loc7_.subtract(_loc9_);
         var _loc3_:Number = 660;
         _loc8_.shootTime = _loc3_;
         var _loc4_:Number = _loc5_.length / (_loc3_ / 1000) / 3;
         var _loc2_:Vector2D = _loc5_.normalize();
         _loc8_.shootSpeedX = _loc2_.x * _loc4_;
         _loc8_.shootSpeedY = _loc2_.y * _loc4_;
         _loc8_.arrow = 1;
         var _loc1_:SkillEntity = addSKillEntity("effect2_3",_loc8_,_loc9_,true,0);
         _loc1_.updateDirection(1);
         _loc9_ = _loc9_.clone();
         _loc9_.y = _loc9_.y + 60;
         _loc8_ = _loc8_.clone();
         _loc8_.x = 0;
         _loc8_.y = 0;
         _loc8_.shootSpeedX = 0;
         _loc8_.shootSpeedY = 0;
         _loc8_.shootTime = 1000;
         addSKillEntity("effect2_4",_loc8_,_loc9_,false,0);
      }
      
      private function showMan() : void
      {
         var _loc1_:int = 0;
         this._hided = false;
         _canZ = false;
         this.bodyPosition.setxy(_nowInSon.position.x,_nowInSon.position.y - 60);
         this.isUnbeatable = false;
         this.toIdle();
         _loc1_ = 0;
         while(_loc1_ < _sons.length)
         {
            RoleEntity(_sons[_loc1_]).goToDie();
            _loc1_++;
         }
         _sons.length = 0;
         BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,8005801);
         BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,8006501);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:PlayerEntity = null;
         var _loc14_:Vector2D = null;
         if(currentActionState == 71)
         {
            return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,E3222_Attack,param11);
         }
         _loc15_ = this.userVo.getHatredEntity();
         _loc14_ = this.position.clone();
         if(_loc15_)
         {
            _loc14_.x = _loc15_.position.x;
            _loc14_.y = _loc15_.position.y;
         }
         if(param1 == "effect3_1")
         {
            param3.x = _loc14_.x;
            param3.y = _loc14_.y;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc11_:SkillConfigVO = null;
         var _loc9_:PlayerEntity = null;
         var _loc12_:Vector2D = null;
         var _loc10_:Vector2D = null;
         var _loc8_:Vector2D = null;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:Vector2D = null;
         var _loc4_:SkillEntity = null;
         super.attacked(param1,param2,param3);
         if(param3 && param3.id == 111)
         {
            _loc11_ = param3.clone();
            _loc11_.level = 0;
            _loc9_ = param1;
            _loc12_ = _loc9_.position.clone();
            _loc12_.y = _loc12_.y - 60;
            _loc10_ = this.position.clone();
            _loc10_.x = _loc10_.x + this.direction * 116;
            _loc10_.y += -104;
            _loc8_ = _loc10_.subtract(_loc12_);
            _loc7_ = 100;
            _loc6_ = _loc8_.length / 100 * 3 * 1000;
            _loc11_.shootTime = _loc6_;
            _loc5_ = _loc8_.normalize();
            _loc11_.shootSpeedX = _loc5_.x * _loc7_;
            _loc11_.shootSpeedY = _loc5_.y * _loc7_;
            _loc4_ = addSKillEntity("effect2_3",_loc11_,_loc12_,true,0);
            _loc4_.updateDirection(1);
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         param1.setLayerIndex(this.layerIndex - 10);
         _sons.push(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc1_:int = 0;
         if(currentActionState == 74)
         {
            _loc1_ = 0;
            while(_loc1_ < _sons.length)
            {
               RoleEntity(_sons[_loc1_]).goToDie();
               _loc1_++;
            }
            showMan();
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(_canZ == false)
         {
            return;
         }
         _poss.length = 0;
         var _loc2_:int = this.screenRange.x + this.screenRange.width / 2 - 300;
         _sonPos = new Vector2D(_loc2_,this.position.y);
         super.checkZhaoHuan(param1);
         super.checkZhaoHuan(param1);
         super.checkZhaoHuan(param1);
      }
      
      override protected function skill2() : void
      {
         _eff2 = false;
         super.skill2();
      }
      
      override protected function skill4() : void
      {
         _canZ = false;
         _sons.length = 0;
         super.skill4();
         isUnbeatable = true;
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         param1.x = _sonPos.x;
         _poss.push(param1);
         _sonPos.x += 300;
      }
      
      private function startChange() : void
      {
         if(_changeNum > 6 || _sons.length < 1 || isDie || deleted)
         {
            return;
         }
         var _loc4_:Array = MathUtil.randNum(0,_sons.length - 1);
         if(_loc4_.length < 2)
         {
            return;
         }
         var _loc3_:Vector2D = _poss[_loc4_[0]].clone();
         var _loc1_:Vector2D = _poss[_loc4_[1]].clone();
         var _loc5_:int = 200;
         var _loc2_:Vector2D = _loc3_.subtract(_loc1_);
         if(_loc2_.length > 400)
         {
            _loc5_ = 400;
         }
         _loc5_ = _loc2_.length / 0.5 / 3;
         RoleEntity(_sons[_loc4_[0]]).userVo.walkSpeed = _loc5_;
         RoleEntity(_sons[_loc4_[1]]).userVo.walkSpeed = _loc5_;
         RoleEntity(_sons[_loc4_[0]]).updateWalkSpeed(_loc5_);
         RoleEntity(_sons[_loc4_[1]]).updateWalkSpeed(_loc5_);
         RoleEntity(_sons[_loc4_[0]]).walkTo2(_loc1_.x,_loc1_.y);
         RoleEntity(_sons[_loc4_[1]]).walkTo2(_loc3_.x,_loc3_.y);
         _changeNum = _changeNum + 1;
         GameFrame.juggler.delayCall(startChange,1000);
      }
      
      override public function toDie() : void
      {
         var _loc1_:int = 0;
         if(_sons)
         {
            _loc1_ = 0;
            while(_loc1_ < _sons.length)
            {
               PlayerEntity(_sons[_loc1_]).goToDie();
               _loc1_++;
            }
            _sons.length = 0;
         }
         super.toDie();
      }
   }
}

