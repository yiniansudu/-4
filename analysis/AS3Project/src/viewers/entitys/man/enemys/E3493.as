package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3493 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E3493()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_effect2_1)
         {
            if(_effect2_1.deleted)
            {
               addeff2_2();
               _effect2_1 = null;
            }
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         GameFrame.juggler.delayCall(addeff1,1155);
      }
      
      private function addeff1() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector2D = null;
         if(isDie || deleted || currentActionState != 71)
         {
            return;
         }
         var _loc1_:Array = MathUtil.randNum(1,11);
         _loc3_ = 0;
         while(_loc3_ < 9)
         {
            _loc2_ = this.position.clone();
            _loc2_.x = _loc1_[_loc3_] * 100;
            addSKillEntity(skillConfigVo.assetLink[0],skillConfigVo,_loc2_,false,this.userVo.campId);
            _loc3_++;
         }
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
      }
      
      private function addeff2_2() : void
      {
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += this.direction * 35;
         _loc3_.y -= 135;
         var _loc2_:Vector2D = _loc3_.subtract(_effect2_1.position);
         var _loc4_:SkillConfigVO = _skillConfigVo2.clone();
         _loc4_.shootFrame = 0;
         _loc4_.gravity = 0;
         _loc4_.x = _loc4_.y = 0;
         _loc4_.shootSpeedX = Math.abs(_loc2_.length) / (_loc4_.shootTime / 1000) / 3;
         _loc4_.shootSpeedY = Math.sin(_loc2_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedX = Math.cos(_loc2_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootThrough = 1;
         var _loc5_:Vector2D = _effect2_1.position.clone();
         var _loc1_:SkillEntity = addSKillEntity("effect2_1",_loc4_,_loc5_,true,this.userVo.campId,1,2,2,-1,null,_loc2_.x > 0 ? 1 : -1);
         _loc1_.updateDirection(1);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeff3,891);
      }
      
      private function addeff3() : void
      {
         var _loc10_:Vector2D = null;
         var _loc9_:int = 0;
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:SkillConfigVO = null;
         var _loc4_:Rectangle = new Rectangle(75,100,1050,250);
         _loc10_ = new Vector2D(Math.random() * _loc4_.width + _loc4_.x,_loc4_.y + Math.random() * _loc4_.height);
         var _loc3_:int = _loc4_.width / 80;
         var _loc7_:int = _loc4_.height / 80;
         var _loc2_:Array = MathUtil.randNum(1,_loc3_);
         var _loc1_:Array = MathUtil.randNum(1,_loc7_);
         _loc9_ = 0;
         while(_loc9_ < 3)
         {
            _loc8_ = _loc2_[_loc9_] * 80 + _loc4_.x;
            _loc6_ = _loc1_[_loc9_] * 80 + _loc4_.y;
            _loc10_ = new Vector2D(_loc8_,_loc6_);
            _loc5_ = _skillConfigVo3.clone();
            addSKillEntity("effect3_" + (_loc9_ + 1),_loc5_,_loc10_,true,this.userVo.campId);
            _loc9_++;
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc2_:int = 0;
         if(param1 && currentActionState == 74)
         {
            _loc2_ = Math.random() * 2;
            _loc2_ = int([3494,3495][_loc2_]);
            param1.summonMonster = _loc2_;
         }
         super.checkZhaoHuan(param1);
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:PlayerEntity = null;
         var _loc15_:Vector2D = null;
         var _loc16_:Vector2D = null;
         if(param1 == "effect2_1" && param2.shootFrame > 0)
         {
            param2 = param2.clone();
            _loc17_ = this.userVo.getHatredEntity();
            _loc15_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(!_loc17_)
            {
               _loc17_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
               if(!_loc17_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
               {
                  _loc17_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
               }
            }
            if(_loc17_)
            {
               _loc15_.x = _loc17_.position.x;
               _loc15_.y = _loc17_.position.y - 40;
            }
            _loc16_ = _loc15_.subtract(new Vector2D(this.position.x + this.direction * param2.x,this.position.y + param2.y));
            param2.shootSpeedX = Math.abs(_loc16_.length) / (param2.shootTime / 1000) / 3;
            param2.shootSpeedY = Math.sin(_loc16_.angle) * param2.shootSpeedX;
            param2.shootSpeedX = Math.cos(_loc16_.angle) * param2.shootSpeedX;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect2_1" && param2.shootFrame > 0)
         {
            _effect2_1 = _loc14_;
            _loc14_.updateDirection(1);
         }
         return _loc14_;
      }
      
      override public function setToDie() : void
      {
         if(!isKillBySelf)
         {
            this.userVo.InCanNotSubtractHp = 100000;
            this.userVo.isDie = false;
            this.userVo.isCanNotSubtractHp = true;
            this.userVo.updateHP(1,false);
            ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
         }
         else
         {
            this.userVo.InCanNotSubtractHp = 0;
            this.userVo.isDie = false;
            this.userVo.isCanNotSubtractHp = false;
            this.userVo.updateHP(-this.userVo.hpMax,false);
            super.setToDie();
         }
      }
   }
}

