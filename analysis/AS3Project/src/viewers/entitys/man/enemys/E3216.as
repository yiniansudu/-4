package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3216 extends MonsterEntity
   {
      
      private static const _sonPosX:Array = [100,200,300,400,500,600,700,800];
      
      private var _speed2:Number;
      
      private var _effect2_1:SkillEntity;
      
      private var _eff4:Boolean;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _totalTime:int = -1;
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      private var _effect4_1:SkillEntity;
      
      private var _sonPosXTemp:Array = [];
      
      private var _dieNum:int = 0;
      
      private var _dieTotal:int = 0;
      
      private var _effect4:SkillEntity;
      
      public function E3216()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc3_:PlayerEntity = null;
         var _loc4_:Vector2D = null;
         var _loc1_:Vector2D = null;
         var _loc2_:Vector2D = null;
         if(currentActionState == 72)
         {
            if(isNaN(_speed2))
            {
               _speed2 = skillConfigVo.shootSpeedX;
            }
            _loc3_ = this.userVo.getHatredEntity();
            _loc4_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc3_)
            {
               _loc4_ = _loc3_.position.clone();
            }
            _loc1_ = _loc4_.subtract(this.position);
            _loc2_ = _loc1_.normalize();
            skillConfigVo.shootSpeedX = Math.abs(Math.cos(_loc2_.angle) * _speed2);
            skillConfigVo.shootSpeedY = Math.sin(_loc2_.angle) * _speed2;
         }
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = _manConfigVo.skills["effect4"];
         }
         _eff4 = false;
         super.onBeginSkil();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(_effect2_1 && _effect2_1.deleted)
         {
            if(this.body)
            {
               this.bodyPosition.setxy(_effect2_1.position.x,_effect2_1.position.y - 70);
               this.display.visible = true;
            }
            _effect2_1 = null;
            toIdle();
         }
         if(_effect4 && _effect4.deleted == false)
         {
            if(_effect4.nowAnimation && _effect4.nowAnimation.currentFrame >= 48)
            {
               addeff4();
            }
         }
         else if(_effect4 && _effect4.deleted)
         {
            _effect4 = null;
         }
         if(_effect4_1 && _effect4_1.deleted)
         {
            isReadyCanAI = true;
            this.display.visible = true;
            _effect4_1 = null;
         }
         checkSons();
         if(_sons.length > 0)
         {
            _totalTime -= param1;
            if(_totalTime <= 0)
            {
               _loc2_ = _skillConfigVo4.clone();
               _loc2_.summonMonster = -1;
               _effect4_1 = addSKillEntity("effect4_1",_loc2_,this.position.clone(),false,0);
               removeSons();
               _totalTime = -1;
            }
         }
         if(_dieTotal >= 8 && _totalTime > 0)
         {
            _dieNum = 4;
            goToDieNoKillBySelf();
         }
         super.advanceTime(param1);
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
         var _loc1_:Number = _loc4_ / 8;
         var _loc3_:int = _loc1_ * this.userVo.hpMax;
         var _loc2_:int = _loc3_ - this.userVo.hp;
         this.userVo.updateHP(_loc2_,false);
         isUnbeatable = false;
      }
      
      private function addeff4() : void
      {
         if(_eff4)
         {
            return;
         }
         _eff4 = true;
         this.isReadyCanAI = false;
         _totalTime = 20000;
         _sonPosXTemp = _sonPosX.concat();
         _dieTotal = 0;
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = _manConfigVo.skills["effect4"];
         }
         checkZhaoHuan(_skillConfigVo4);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(_eff4 == true)
         {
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
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect2_1")
         {
            param7 = 100;
            param8 = 110;
            param3.y -= 30;
            this.display.visible = false;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect2_1")
         {
            _effect2_1 = _loc14_;
            _loc14_.body.shapes.at(0).filter.collisionGroup = 128;
            _loc14_.body.shapes.at(0).filter.collisionMask = 0x0400 | 0x0800;
         }
         return _loc14_;
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         _sons.push(param1);
         param1.setDirection(Math.random() > 0.5 ? 1 : -1);
      }
      
      override public function createMyBuff() : void
      {
         super.createMyBuff();
      }
      
      override public function setToDie() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SkillConfigVO = null;
         _dieNum = _dieNum + 1;
         if(_dieNum < 4)
         {
            this.userVo.isDie = false;
            _loc1_ = 1;
            this.userVo.updateHP(_loc1_,false);
            clearStiff();
            toIdle();
            this.isReadyCanAI = false;
            _loc2_ = _manConfigVo.skills["effect4"].clone();
            _loc2_.summonMonster = -1;
            _effect4 = addSKillEntity("effect4",_loc2_,this.position.clone(),false,0);
            this.display.visible = false;
            ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
            isUnbeatable = true;
         }
         else
         {
            super.setToDie();
         }
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         if(this.isReadyCanAI == false)
         {
            return;
         }
         super.addBuff(param1,param2);
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         try
         {
            super.delBuff(param1);
         }
         catch(error:Error)
         {
         }
      }
   }
}

