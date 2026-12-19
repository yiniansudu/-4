package viewers.entitys.man.pets
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class P2001020 extends PetEntity
   {
      
      private var _effect1_1:SkillEntity;
      
      private var _effect1_2:SkillEntity;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      public function P2001020()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         super.skill1();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         if(_effect1_1)
         {
            this.bodyPosition.x = _effect1_1.position.x;
            this.bodyPosition.y = _effect1_1.position.y - 50;
            updateDisplay();
            if(_effect1_1.hited)
            {
               _loc2_ = _skillConfigVo1.clone();
               _loc2_.shootTime = -1;
               _effect1_2 = addSKillEntity("effect1_2",_loc2_,this.position,false,this.userVo.campId);
               _effect1_1 = null;
            }
            if(_effect1_1 && _effect1_1.deleted)
            {
               _effect1_1 = null;
               toIdle();
            }
         }
         if(_effect1_2 && _effect1_2.deleted)
         {
            _effect1_2 = null;
            toIdle();
         }
         super.advanceTime(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect1_1")
         {
            param3 = param3.clone();
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect1_1")
         {
            _effect1_1 = _loc14_;
            _effect1_1.body.shapes.at(0).filter.collisionGroup = 128;
         }
         return _loc14_;
      }
   }
}

