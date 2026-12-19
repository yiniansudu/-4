package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3156 extends MonsterEntity
   {
      
      private var _effect1_1:SkillEntity;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _effect1_1Frame:int = 0;
      
      private var _effect1_3:SkillEntity;
      
      public function E3156()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_effect1_1 && _effect1_1.deleted == false)
         {
            this.bodyPosition.x = _effect1_1.bodyPosition.x;
            _effect1_1Frame = _effect1_1Frame + 1;
            if(_effect1_1Frame >= 7)
            {
               _effect1_1Frame = 0;
               addSKillEntity("effect1_2",_skillConfigVo1,this.position.clone(),false,this.userVo.campId);
            }
         }
         else if(_effect1_1 && _effect1_1.deleted)
         {
            _effect1_3 = addSKillEntity("effect1_3",_skillConfigVo1,this.position.clone(),false,this.userVo.campId,1,2,2,1);
            BattleMap.Ins.swapManLayerChild();
            _effect1_1 = null;
            GameFrame.juggler.delayCall(toIdle,363);
         }
         super.advanceTime(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo.clone();
            _skillConfigVo1.shootTime = 0;
         }
         super.skill1();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect1_1")
         {
            param7 = 40;
            param3.y -= 60;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect1_1")
         {
            _loc14_.body.shapes.at(0).filter.collisionGroup = 128;
            _loc14_.body.shapes.at(0).filter.collisionMask = 1024;
            _effect1_1 = _loc14_;
            _effect1_1Frame = 0;
         }
         return _loc14_;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
   }
}

