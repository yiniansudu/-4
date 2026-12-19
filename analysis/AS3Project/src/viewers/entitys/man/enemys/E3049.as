package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.ManModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3049 extends MonsterEntity
   {
      
      private var _attack1_1:SkillEntity;
      
      private var _summonMonster:int = 3029;
      
      public function E3049()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_attack1_1 && (_attack1_1.deleted || _attack1_1.isDie))
         {
            this.position = _attack1_1.position;
            this.body.position.setxy(_attack1_1.position.x,_attack1_1.position.y);
            _attack1_1 = null;
            toChange();
            return;
         }
         super.advanceTime(param1);
      }
      
      private function toChange() : void
      {
         if(isDie)
         {
            return;
         }
         removeAI();
         BehaviorManager.getIns().removeAIByEntity(this.userVo.entitieId);
         var _loc2_:MonsterConfigVO = ManModelManager.getIns().getManById(_summonMonster,"monster") as MonsterConfigVO;
         _loc2_.clone();
         var _loc1_:UserVO = this.userVo;
         _loc1_.type = _loc2_.getType();
         _loc1_.charID = _loc2_.id;
         _loc1_.configVo = _loc2_;
         _loc1_.campId = this.userVo.campId;
         var _loc3_:Vector2D = this.position.clone();
         ApplicationFacade.getInstance().sendNotification("addMonster",{
            "userVo":_loc1_,
            "pos":_loc3_,
            "birthId":this.birthId,
            "parent":this
         });
         BattleModelManager.getIns().removeEntityByUid(this.Id,true);
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         super.onUpdateAnimationAfter();
         if(_attack1_1)
         {
            if(_nowAnimation)
            {
               _nowAnimation.visible = false;
            }
         }
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc4_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         _loc4_ = new Vector2D(this.position.y + direction * 10,this.position.y);
         if(_loc3_)
         {
            _loc4_ = _loc3_.position.clone();
         }
         _loc4_.y -= 60;
         var _loc1_:Vector2D = this.position;
         _loc2_ = _loc4_.subtract(_loc1_);
         skillConfigVo.shootSpeedX = _loc2_.x / (skillConfigVo.shootTime / 1000) / 3;
         skillConfigVo.shootSpeedY = _loc2_.y / (skillConfigVo.shootTime / 1000) / 3;
         super.onBeginSkil();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = 10, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,80,100,param9);
         _loc14_.updateDirection(1);
         _loc14_.body.shapes.at(0).filter.collisionGroup = 128;
         _loc14_.body.shapes.at(0).filter.collisionMask = 0x0400 | 0x0800 | 0x2000;
         _loc14_.bodyPosition.setxy(this.bodyPosition.x,this.bodyPosition.y);
         _attack1_1 = _loc14_;
         return _loc14_;
      }
   }
}

