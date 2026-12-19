package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3161 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff2_1:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _effect3_1:SkillEntity;
      
      private var _effect3_2:SkillEntity;
      
      private var _eff4:Boolean;
      
      public function E3161()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_actionState == 72 && _eff2_1 == null && _nowAnimation && _nowAnimation.currentFrame > 20)
         {
            addeff2_1();
         }
         if(_effect3_1 && _effect3_1.deleted == false)
         {
            this.bodyPosition.x = _effect3_1.bodyPosition.x;
         }
         else if(_effect3_1 && _effect3_1.deleted)
         {
            _effect3_2 = addSKillEntity("effect3_2",_skillConfigVo3,this.position.clone(),false,this.userVo.campId,1,2,2,1);
            BattleMap.Ins.swapManLayerChild();
            _effect3_1 = null;
            GameFrame.juggler.delayCall(toIdle,330);
         }
         super.advanceTime(param1);
      }
      
      override protected function idle() : void
      {
         if(_eff4)
         {
            return;
         }
         super.idle();
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         var _loc3_:Vector2D = null;
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            isReadyCanAI = false;
            _loc3_ = this.position.clone();
            toAttack(74);
            _eff4 = true;
            this.display.alpha = 1;
            GameFrame.juggler.delayCall(show,627);
         }
      }
      
      private function show() : void
      {
         _eff4 = false;
         isReadyCanAI = true;
      }
      
      override public function toAttack(param1:int) : void
      {
         if(_eff4)
         {
            return;
         }
         super.toAttack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo.clone();
            _skillConfigVo3.shootTime = 0;
         }
         super.skill3();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect3_1")
         {
            param7 = 40;
            param3.y -= 60;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect3_1")
         {
            _loc14_.body.shapes.at(0).filter.collisionGroup = 128;
            _loc14_.body.shapes.at(0).filter.collisionMask = 1024;
            _effect3_1 = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         _eff2_1 = null;
      }
      
      private function addeff2_1() : void
      {
         var _loc2_:Vector2D = null;
         if(deleted || isDie)
         {
            return;
         }
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
         }
         else
         {
            _loc2_ = new Vector2D();
         }
         _loc2_.y = this.position.y;
         _eff2_1 = addSKillEntity("effect2_1",_skillConfigVo2,_loc2_,false,this.userVo.campId,1,2,2,1000);
         BattleMap.Ins.swapManLayerChild();
      }
   }
}

