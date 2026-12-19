package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import nape.phys.BodyType;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3571_3;
   
   public class E3571 extends MonsterEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E3571()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         if(currentActionState != 71)
         {
            if(currentActionState != 72)
            {
               if(currentActionState == 73)
               {
               }
            }
         }
         super.onBeginSkil();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         var _loc1_:PlayerEntity = this.getHatredEntity();
         GameFrame.juggler.delayCall(addEff31,480,_loc1_,1);
         GameFrame.juggler.delayCall(addEff31,480,_loc1_,2);
         GameFrame.juggler.delayCall(addEff31,480,_loc1_,3);
         GameFrame.juggler.delayCall(addEff31,480,_loc1_,4);
      }
      
      private function addEff31(param1:PlayerEntity, param2:int) : void
      {
         var _loc5_:Number = NaN;
         if(isDie || deleted)
         {
            return;
         }
         var _loc8_:SkillConfigVO = this._skillConfigVo3.clone();
         var _loc10_:Vector2D = this.position.clone();
         _loc10_.x = _loc10_.x + this.direction * 163;
         _loc10_.y += -136;
         var _loc6_:Number = _loc8_.shootSpeedX;
         var _loc9_:Vector2D = new Vector2D(this.screenRange.x + 100 + BattleModelManager.getIns().getRandom() * 740,100 + 300 * BattleModelManager.getIns().getRandom());
         if(param1)
         {
            _loc5_ = 180 + 60 * (param2 - 1);
            _loc9_.x = param1.position.x + 150 * Math.cos(_loc5_ / 180 * 3.141592653589793);
            _loc9_.y = param1.position.y + 200 * Math.sin(_loc5_ / 180 * 3.141592653589793);
         }
         var _loc7_:Vector2D = _loc9_.subtract(_loc10_);
         var _loc4_:Vector2D = _loc7_.clone();
         _loc4_ = _loc4_.normalize();
         _loc8_.shootSpeedY = _loc8_.shootSpeedX * Math.sin(_loc4_.angle);
         _loc8_.shootSpeedX *= Math.cos(_loc4_.angle);
         _loc8_.shootTime = _loc7_.length / _loc6_ * 1000 / 3;
         var _loc3_:SkillEntity = addSKillEntity("effect3_1",_loc8_,_loc10_,true,this.userVo.campId,1,2,2,-1,Skill3571_3,1);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect1_1")
         {
            _loc14_.body.type = BodyType.KINEMATIC;
         }
         return _loc14_;
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
      }
   }
}

