package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3041 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _effect2_1BodyPos:Vec2;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3041()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = _skillConfigVo;
         }
         _effect2_1 = null;
         _effect2_2 = null;
         var _loc1_:Vector2D = this.position.clone();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 25)
            {
               addeffect2_1();
               if(_effect2_1)
               {
                  if(_effect2_1.deleted)
                  {
                     addeffect2_2();
                  }
                  else
                  {
                     _effect2_1BodyPos = _effect2_1.bodyPosition.copy();
                  }
               }
               if(_effect2_2 && _effect2_2.deleted)
               {
                  toIdle();
                  _effect2_2 = null;
               }
            }
         }
      }
      
      private function addeffect2_2() : void
      {
         if(_effect2_2)
         {
            return;
         }
         this.position = _effect2_1.position;
         _effect2_1BodyPos.y -= 50;
         this._body.position.set(_effect2_1BodyPos);
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillConfigVO = _skillConfigVo.subs[0];
         _effect2_2 = addSKillEntity("effect2_2",_loc1_,_loc2_,false,this.userVo.campId,1,2,2);
      }
      
      private function addeffect2_1() : void
      {
         if(_effect2_1)
         {
            return;
         }
         var _loc4_:Vector2D = this.position.clone();
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc2_)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
         }
         if(_loc2_)
         {
            _loc4_ = _loc2_.position.clone();
         }
         var _loc1_:Vector2D = _loc4_.subtract(this.position);
         var _loc3_:SkillConfigVO = _skillConfigVo2;
         _loc3_.shootSpeedX = Math.abs(_loc1_.x) / (_loc3_.shootTime / 1000) / 3;
         _loc3_.shootSpeedY = 0;
         _loc4_ = this.position.clone();
         _effect2_1 = addSKillEntity("effect2_1",_loc3_,_loc4_,true,this.userVo.campId,1,2,2);
         _effect2_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
   }
}

