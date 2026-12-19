package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import flash.display.Sprite;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3063 extends MonsterEntity
   {
      
      private var _speeded:Boolean;
      
      public function E3063()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.shapes.at(0).filter.collisionMask = 2048;
         param1.shapes.at(1).filter.collisionMask = 2048;
         param1.userData.data.collisionMask = 2048;
         toWalk();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(skillConfigVo)
         {
            skillConfigVo.nowCD -= param1;
         }
         if(currentActionState == 1)
         {
            toWalk();
         }
         super.advanceTime(param1);
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc1_:String = null;
         if(!_skillConfigVo)
         {
            _loc1_ = ActionState.getName(71);
            _skillConfigVo = manConfigVo.skills[_loc1_];
         }
         return _skillConfigVo;
      }
      
      override public function toAttack(param1:int) : void
      {
         if(skillConfigVo.nowCD <= 0)
         {
            createMyBuffBySkillConfigVo(skillConfigVo);
            skillConfigVo.nowCD = skillConfigVo.cd;
         }
      }
      
      override protected function buildIdle() : void
      {
         if(deleted)
         {
            return;
         }
         toWalk();
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param1.config.type == 21)
         {
            _speeded = true;
            toWalk();
         }
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.type == 21)
         {
            _speeded = false;
            toWalk();
         }
      }
      
      override public function toWalk() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         if(_body && this.isReadyCanAI)
         {
            _isAttack = false;
            setMaterial(0,0);
            if(_speeded)
            {
               run();
            }
            else
            {
               walk();
            }
            setVelocity(1000,0);
         }
      }
      
      override public function setToDie() : void
      {
         var _loc2_:BitmapSprite = null;
         if(_isDie)
         {
            return;
         }
         _isDie = true;
         setVelocity(0,0);
         setMaterial(100,100);
         die();
         var _loc1_:Vector.<Texture> = _assetDict["ac"]["dead1_1"];
         if(_loc1_)
         {
            _loc2_ = new BitmapSprite(_loc1_);
            GameFrame.juggler.add(_loc2_);
            Sprite(this._display.getChildAt(0)).addChild(_loc2_);
         }
         ApplicationFacade.getInstance().sendNotification("cmdStageClear");
         oldsetToDie();
      }
      
      protected function oldsetToDie() : void
      {
         super.setToDie();
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState != 100)
         {
            super.onAnimationPlayComplete();
         }
      }
      
      override public function toIdle() : void
      {
         if(_isDie)
         {
            return;
         }
         toWalk();
      }
   }
}

