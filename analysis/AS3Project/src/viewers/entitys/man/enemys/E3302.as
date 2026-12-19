package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3302 extends MonsterEntity
   {
      
      private var _eff22:Boolean;
      
      private var _eff21:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _effect4_1:SkillEntity;
      
      private var _effect4_1Frame:int;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _effect4_2:SkillEntity;
      
      public function E3302()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff21 = _eff22 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 16 && nowAnimation.currentFrame < 25)
            {
               addeff21();
            }
            else if(nowAnimation && nowAnimation.currentFrame >= 53)
            {
               addeff22();
            }
         }
         if(_effect4_1 && _effect4_1.deleted == false)
         {
            this.bodyPosition.x = _effect4_1.bodyPosition.x;
            _effect4_1Frame = _effect4_1Frame + 1;
            if(_effect4_1Frame >= 7)
            {
               _effect4_1Frame = 0;
               addSKillEntity("effect4_3",_skillConfigVo4,this.position.clone(),false,this.userVo.campId);
            }
         }
         else if(_effect4_1 && _effect4_1.deleted)
         {
            _effect4_2 = addSKillEntity("effect4_2",_skillConfigVo4,this.position.clone(),false,this.userVo.campId,1,2,2,1);
            BattleMap.Ins.swapManLayerChild();
            _effect4_1 = null;
            GameFrame.juggler.delayCall(toIdle,528);
         }
         super.advanceTime(param1);
      }
      
      private function addeff22() : void
      {
         if(_eff22)
         {
            return;
         }
         _eff22 = true;
         addeff20();
      }
      
      private function addeff21() : void
      {
         if(_eff21)
         {
            return;
         }
         _eff21 = true;
         addeff20();
      }
      
      private function addeff20() : void
      {
         var _loc5_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Array = [-33,-14,0];
         var _loc6_:Vector2D = this.position.clone();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _skillConfigVo2.clone();
            _loc1_ = _loc3_[_loc5_] / 180 * 3.141592653589793;
            _loc2_ = _loc4_.shootSpeedX;
            _loc4_.shootSpeedX = Math.cos(_loc1_) * _loc2_;
            _loc4_.shootSpeedY = Math.sin(_loc1_) * _loc2_;
            addSKillEntity("effect2_1",_loc4_,_loc6_,true,this.userVo.campId);
            _loc5_++;
         }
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
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         var _loc1_:SkillConfigVO = null;
         if(!_skillConfigVo4)
         {
            _loc1_ = _skillConfigVo;
            _skillConfigVo4 = skillConfigVo.clone();
            _skillConfigVo4.shootTime = 0;
         }
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect4_1")
         {
            param7 = 40;
            param3.y -= 60;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect4_1")
         {
            _loc14_.body.shapes.at(0).filter.collisionGroup = 128;
            _loc14_.body.shapes.at(0).filter.collisionMask = 1024;
            _effect4_1 = _loc14_;
            _effect4_1Frame = 0;
         }
         return _loc14_;
      }
   }
}

