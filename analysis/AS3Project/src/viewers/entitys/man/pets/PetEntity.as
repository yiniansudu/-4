package viewers.entitys.man.pets
{
   import com.game.engine.character.ActionState;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.GameData;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffConfigVO;
   import models.vo.ManConfigVO;
   import models.vo.PetUserVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.utils.CreateComponent;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class PetEntity extends MonsterEntity
   {
      
      private var _waitTime:Number = 0;
      
      private var _aiState:uint = 0;
      
      private var _aiCD:int = 0;
      
      private var _walkBackTime:int = 0;
      
      private var _petArrow:MovieClip;
      
      public function PetEntity()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         if(this.userVo.isMePk)
         {
            showArrow();
         }
      }
      
      private function showArrow() : void
      {
         var _loc1_:Class = AssetManager.getIns().getClass("mission","petArrow");
         _petArrow = new _loc1_();
         Sprite(_display.getChildAt(1)).addChild(_petArrow);
         _petArrow.y = -_nowAnimation.height - 10;
         _petArrow.mouseChildren = _petArrow.mouseEnabled = false;
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         super.setUserVo(param1,param2);
      }
      
      override protected function onDie() : void
      {
         super.onDie();
         if(_petArrow)
         {
            _petArrow.visible = false;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:BuffConfigVO = null;
         var _loc3_:Vector2D = null;
         var _loc2_:Vector2D = null;
         super.advanceTime(param1);
         if(_aiCD > 0)
         {
            _aiCD -= param1;
         }
         if(_aiCD < 0)
         {
            _aiCD = 0;
         }
         if(userVo && userVo.type == "pet")
         {
            _loc4_ = PetUserVO(userVo).getCanReleaseBuffSkill(param1);
            if(_loc4_)
            {
               BuffModelManager.getIns().createBuff([_loc4_.id],null,1,userVo,null,null,-1,_loc4_);
            }
         }
         if(this.userVo && userVo.type == "pet" && this.userVo.isDie == false && _parent && _aiState != 301 && (this.currentActionState == 1 || this.currentActionState == 2) && _parent.currentActionState == 1)
         {
            _loc3_ = this.position.subtract(_parent.position);
            if(Math.abs(_loc3_.x) > 500 || Math.abs(_loc3_.y) > 200)
            {
               _waitTime += param1;
               if(_waitTime >= 3000)
               {
                  if(_parent.body)
                  {
                     this.bodyPosition.x = _parent.bodyPosition.x;
                     this.bodyPosition.y = _parent.bodyPosition.y;
                     _waitTime = 0;
                  }
               }
            }
            else
            {
               _waitTime = 0;
            }
         }
         if(_aiState == 301)
         {
            _walkBackTime -= param1;
            _loc2_ = this.position.subtract(_parent.position);
            if(_loc2_.length < 110 || _walkBackTime < 0)
            {
               ChangeBehav(0);
            }
         }
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
      }
      
      override public function toAttack(param1:int) : void
      {
         if(isDie)
         {
            return;
         }
         var _loc2_:SkillConfigVO = _manConfigVo.skills[ActionState.getName(param1)];
         if(_loc2_.level > 0 || false && GameData.uid == 100)
         {
            super.toAttack(param1);
         }
         else if(_AI)
         {
            _AI.destroy();
            _AI = null;
         }
      }
      
      override public function attack(param1:int = 41) : void
      {
         if(this.manConfigVo && this.manConfigVo.skills && !this.manConfigVo.skills[ActionState.getName(param1)])
         {
            this.onAnimationPlayComplete();
            return;
         }
         super.attack(param1);
      }
      
      override public function getType() : String
      {
         return "pet";
      }
      
      public function ChangeBehav(param1:uint) : void
      {
         if(param1 == 301 && _aiCD > 0)
         {
            CreateComponent.createAutoWarnBar("宠物回防指令冷却中(剩余" + Math.ceil(_aiCD / 1000) + "秒)");
            return;
         }
         _aiState = param1;
         removeAI();
         BehaviorManager.getIns().removeAIByEntity(userVo.entitieId);
         if(param1 == 301)
         {
            _aiCD = 10000;
            _walkBackTime = 5000;
            BehaviorManager.getIns().createAIByAIid(70004,this);
         }
         else
         {
            BehaviorManager.getIns().createAIByAIid(this.manConfigVo.aiId,this);
         }
      }
      
      public function getBuffToRole() : Array
      {
         return [];
      }
   }
}

