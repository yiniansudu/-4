package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E500101 extends MonsterEntity
   {
      
      private var _flySkill:SkillEntity;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      public function E500101()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         param1 = 71;
         super.toAttack(param1);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.display.getChildAt(0).visible = false;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_flySkill && _flySkill.deleted == false)
         {
            this.bodyPosition.setxy(_flySkill.bodyPosition.x,_flySkill.bodyPosition.y);
         }
         if(_flySkill && _flySkill.deleted)
         {
            goToDie();
            _flySkill = null;
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         toAttack(71);
         if(_nowAnimation)
         {
            _nowAnimation.SetSmoothing(true);
         }
      }
      
      override protected function onBeginSkil() : void
      {
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = _skillConfigVo.clone();
         }
         var _loc2_:SkillConfigVO = _skillConfigVo;
         _loc2_.shootSpeedX = Math.random() * 110 + _skillConfigVo1.shootSpeedX;
         _loc2_.shootSpeedY = _skillConfigVo1.shootSpeedY - Math.random() * 90;
         var _loc1_:Boolean = false;
         if(_loc1_)
         {
            _loc2_.shootFrame = 0;
            _loc2_.shootSpeedX = Math.random() * 20 + 50;
            _loc2_.shootSpeedY = -200 - Math.random() * 20;
            _loc2_.shootThrough = 1;
            _loc2_.shootTime = 2000;
            _loc2_.gravity = 1;
            _loc2_.arrow = 1;
         }
         _loc2_.assetLink = ["effect1"];
         if(this.direction == -1)
         {
            _loc2_.assetLink = ["effect2"];
         }
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      private function addeff1() : void
      {
      }
      
      override protected function onDie() : void
      {
         super.onDie();
         if(_flySkill)
         {
            _flySkill.destory();
         }
         _flySkill = null;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         _flySkill = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         return _flySkill;
      }
      
      override public function canDeadByEdge() : Boolean
      {
         return false;
      }
   }
}

