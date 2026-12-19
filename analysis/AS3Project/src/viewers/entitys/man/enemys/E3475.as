package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3475 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _dieNum:int = 0;
      
      private var _sonPos:Number;
      
      private var _iceHp:int = 100000;
      
      public function E3475()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc3_:PlayerEntity = null;
         var _loc4_:Vector2D = null;
         var _loc2_:int = 0;
         if(param1 == 74)
         {
            _loc3_ = this.userVo.getHatredEntity();
            _loc4_ = this.position.clone();
            if(_loc3_)
            {
               _loc4_ = _loc3_.position.clone();
            }
            _loc2_ = 1;
            if(Math.random() >= 0.5)
            {
               _loc2_ = -1;
            }
            _sonPos = _loc4_.x + 100 * _loc2_;
            if(_sonPos < 200)
            {
               _sonPos = 200;
            }
            else if(_sonPos > screenRange.x + screenRange.width - 200)
            {
               _sonPos = screenRange.x + screenRange.width - 200;
            }
         }
         if(param1 != 75)
         {
            if(!_skillConfigVo5)
            {
               _skillConfigVo5 = manConfigVo.skills["effect5"];
            }
            BuffModelManager.getIns().removeBySkill(this.userVo.entitieId,_skillConfigVo5);
            this.userVo.isCanNotSubtractHp = false;
         }
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 75)
         {
            if(this.userVo.hp >= this.userVo.hpMax || this.userVo.InCanNotSubtractHp <= 0)
            {
               _actionState = 0;
               toAttack(41);
               this.isUnbeatable = true;
               this.userVo.isCanNotSubtractHp = false;
               return;
            }
         }
         super.advanceTime(param1);
         if(this.isUnbeatable && currentActionState != 41)
         {
            this.isUnbeatable = false;
            this.isReadyCanAI = true;
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         var _loc1_:Array = [{
            "x":183,
            "y":-58,
            "r":10
         },{
            "x":135,
            "y":45,
            "r":38
         }];
         GameFrame.juggler.delayCall(addeff2_1,330,_loc1_);
         var _loc2_:Array = [{
            "x":227,
            "y":-118,
            "r":10
         },{
            "x":174,
            "y":-25,
            "r":22
         },{
            "x":100,
            "y":84,
            "r":51
         }];
         GameFrame.juggler.delayCall(addeff2_1,825,_loc2_);
         var _loc3_:Array = [{
            "x":227,
            "y":-118,
            "r":10
         },{
            "x":195,
            "y":-48,
            "r":22
         },{
            "x":146,
            "y":34,
            "r":37
         },{
            "x":103,
            "y":124,
            "r":50
         }];
         GameFrame.juggler.delayCall(addeff2_1,1386,_loc3_);
      }
      
      private function addeff2_1(param1:Array) : void
      {
         var _loc7_:int = 0;
         var _loc5_:SkillConfigVO = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:Vector2D = null;
         var _loc2_:SkillEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 72)
         {
            return;
         }
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc5_ = _skillConfigVo2.clone();
            _loc3_ = _loc5_.shootSpeedX;
            _loc4_ = param1[_loc7_].r * 3.141592653589793 / 180;
            _loc5_.shootSpeedX = Math.cos(_loc4_) * _loc3_;
            _loc5_.shootSpeedX = Math.abs(_loc5_.shootSpeedX);
            _loc5_.shootSpeedY = Math.sin(_loc4_) * _loc3_;
            _loc6_ = this.position.clone();
            _loc6_.x = _loc6_.x + param1[_loc7_].x * this.direction;
            _loc6_.y += param1[_loc7_].y;
            _loc2_ = addSKillEntity("effect2_1",_loc5_,_loc6_,true,this.userVo.campId);
            _loc7_++;
         }
      }
      
      override protected function skill3() : void
      {
         var _loc6_:int = 0;
         var _loc5_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc1_:int = 0;
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = _skillConfigVo;
         }
         var _loc4_:Array = [500,600,700,800,900,1000,1100,1200,1300,1400];
         _loc4_ = [];
         var _loc3_:Number = this.screenRange.width / 10;
         var _loc8_:Number = _loc3_;
         _loc6_ = 0;
         while(_loc6_ < 10)
         {
            _loc4_.push(_loc8_);
            _loc8_ += _loc3_;
            _loc6_++;
         }
         var _loc2_:Array = MathUtil.randNum(0,9);
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc1_ = int(_loc2_[_loc7_]);
            _loc5_ = _skillConfigVo3.clone();
            GameFrame.juggler.delayCall(addeff3_1,_loc7_ * 30 * 33,_loc5_,new Vector2D(_loc4_[_loc1_],-100));
            _loc7_++;
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         GameFrame.juggler.delayCall(super.checkZhaoHuan,429,this.skillConfigVo);
      }
      
      private function addeff3_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(!param1.assetLink || param1.assetLink.length < 1)
         {
            throw new Error(param1.name + "assetLink=null");
         }
         addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId);
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         param1.x = _sonPos;
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState == 74)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      override public function setToDie() : void
      {
         if(currentActionState == 75)
         {
            toAttack(41);
            return;
         }
         if(currentActionState == 41)
         {
            return;
         }
         _dieNum = _dieNum + 1;
         if(_dieNum <= 2)
         {
            this.userVo.InCanNotSubtractHp = 100000;
            this.userVo.isDie = false;
            this.userVo.isCanNotSubtractHp = true;
            this.userVo.updateHP(1,false);
            clearStiff();
            this._buff_ba_ti = true;
            if(!manConfigVo.skills["effect5"])
            {
               manConfigVo.skills["effect5"] = this.dieSkillConfigVo;
            }
            toAttack(75);
            ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
            this.isReadyCanAI = false;
         }
         else
         {
            super.setToDie();
         }
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(param1 == 75)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 75)
         {
            return;
         }
         if(currentActionState == 41)
         {
            this.isReadyCanAI = true;
            this.isUnbeatable = false;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function toIdle() : void
      {
         if(currentActionState == 75 || currentActionState == 41)
         {
            return;
         }
         super.toIdle();
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
      }
   }
}

