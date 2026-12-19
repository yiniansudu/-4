package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3202 extends MonsterEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _eff3:Boolean;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _eff41:SkillEntity;
      
      private var _eff42:SkillEntity;
      
      private var _eff5:Boolean;
      
      public function E3202()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill3() : void
      {
         _eff3 = false;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo.clone();
         }
         super.skill3();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 22)
            {
               addEff3();
            }
         }
         else if(currentActionState == 74)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 15)
            {
               addEff41();
            }
            if(_eff41 && _eff41.deleted)
            {
               addEff42();
            }
            else if(_eff41 && _eff41.deleted == false)
            {
               if(this._body)
               {
                  this._body.position.setxy(_eff41.position.x,_eff41.position.y - 50);
               }
            }
            if(_eff42 && _eff42.deleted)
            {
               _eff42 = null;
               _eff41 = null;
               toIdle();
            }
         }
         else if(currentActionState == 75)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 17)
            {
               addEff5();
            }
         }
      }
      
      private function addEff42() : void
      {
         if(_eff42)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo4.clone();
         _loc1_.shootTime = 0;
         _loc1_.shootSpeedX = 0;
         _eff42 = addSKillEntity("effect4_2",_loc1_,this.position.clone(),false,0);
      }
      
      private function addEff41() : void
      {
         if(_eff41)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo4.clone();
         _loc1_.shootSpeedX = 0;
         _loc1_.shootTime = 3000;
         _eff41 = addSKillEntity("effect41",_loc1_,this.position.clone(),true,0);
         _eff41.body.shapes.at(0).filter.collisionGroup = 128;
         startAddEff4_1();
      }
      
      private function addEff3() : void
      {
         var _loc6_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc2_:Vector2D = null;
         var _loc5_:Number = NaN;
         var _loc3_:SkillEntity = null;
         if(_eff3)
         {
            return;
         }
         _eff3 = true;
         var _loc1_:Array = [0,-173,-150,-118,-56,-27];
         var _loc7_:Array = [new Vector2D(76,-54),new Vector2D(-68,-54),new Vector2D(-90,-111),new Vector2D(-50,-167),new Vector2D(47,-167),new Vector2D(80,-111)];
         _loc6_ = 0;
         while(_loc6_ < _loc1_.length)
         {
            _loc4_ = _skillConfigVo3.clone();
            _loc2_ = new Vector2D(this.position.x + this.direction * _loc7_[_loc6_].x,this.position.y + _loc7_[_loc6_].y);
            _loc5_ = _loc1_[_loc6_] / 180 * 3.141592653589793;
            _loc4_.shootSpeedX = _skillConfigVo3.shootSpeedX * Math.cos(_loc5_);
            _loc4_.shootSpeedY = _skillConfigVo3.shootSpeedX * Math.sin(_loc5_);
            _loc3_ = addSKillEntity("effect3_1",_loc4_,_loc2_,true,this.userVo.campId);
            _loc6_++;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         if(currentActionState == 74)
         {
            if(!_skillConfigVo4)
            {
               _skillConfigVo4 = skillConfigVo;
            }
         }
         super.onBeginSkil();
      }
      
      override protected function skill4() : void
      {
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
      }
      
      private function startAddEff4_1() : void
      {
         var _loc4_:Vector2D = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < 12)
         {
            _loc1_.push(_loc2_ * 100);
            _loc2_++;
         }
         MathUtil.randArr(_loc1_);
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc4_ = new Vector2D(_loc1_.shift(),this.position.y);
            GameFrame.juggler.delayCall(addEff4,5 * _loc3_ * 33,_loc4_);
            _loc3_++;
         }
      }
      
      private function addEff4(param1:Vector2D) : void
      {
         var _loc2_:SkillConfigVO = _skillConfigVo4.clone();
         addSKillEntity("effect4_1",_loc2_,param1,false,this.userVo.campId);
      }
      
      override protected function skill5() : void
      {
         _eff5 = false;
         super.skill5();
      }
      
      private function addEff5() : void
      {
         var _loc5_:int = 0;
         var _loc3_:SkillConfigVO = null;
         var _loc2_:Vector2D = null;
         var _loc4_:Number = NaN;
         if(_eff5)
         {
            return;
         }
         _eff5 = true;
         var _loc1_:Array = [0,-180,0,-180,0,-180,0];
         var _loc6_:Array = [new Vector2D(0,-54),new Vector2D(0,-64),new Vector2D(0,-74),new Vector2D(0,-64),new Vector2D(0,-54),new Vector2D(0,-64),new Vector2D(0,-74)];
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc3_ = _skillConfigVo5.clone();
            _loc2_ = new Vector2D(this.position.x + this.direction * _loc6_[_loc5_].x,this.position.y + _loc6_[_loc5_].y);
            _loc4_ = _loc1_[_loc5_] / 180 * 3.141592653589793;
            _loc3_.shootSpeedX = _skillConfigVo5.shootSpeedX * Math.cos(_loc4_);
            _loc3_.shootSpeedY = _skillConfigVo5.shootSpeedX * Math.sin(_loc4_);
            GameFrame.juggler.delayCall(addEff5_1,_loc5_ * 15 * 33,_loc3_,_loc2_);
            _loc5_++;
         }
      }
      
      private function addEff5_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         var _loc3_:SkillEntity = addSKillEntity("effect5_1",param1,param2,true,this.userVo.campId);
      }
   }
}

