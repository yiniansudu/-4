package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3184 extends MonsterEntity
   {
      
      private var _eff2:Boolean;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _effect3_2:BitmapSprite;
      
      private var _effect3_1:SkillEntity;
      
      private var _effect3_1BodyPos:Vec2;
      
      private var _readyZ:Boolean;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3184()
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
         _eff2 = false;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 72)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 32)
            {
               addEff21();
            }
         }
         else if(_actionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 20)
            {
               addeffect3_1();
               if(_effect3_1)
               {
                  if(_effect3_1.deleted)
                  {
                     addeffect3_2();
                  }
                  else
                  {
                     _effect3_1BodyPos = _effect3_1.bodyPosition.copy();
                  }
               }
               if(_effect3_2 && _effect3_2.isComplete)
               {
                  toIdle();
                  _effect3_2.destroy();
                  _effect3_2 = null;
               }
            }
         }
         else if(_actionState == 74)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 44 && _readyZ == false)
            {
               _readyZ = true;
               checkZhaoHuan(_skillConfigVo4);
            }
         }
      }
      
      private function addEff21() : void
      {
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc1_:SkillConfigVO = skillConfigVo.clone();
         addSKillEntity("effect2_1",_loc1_,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = _skillConfigVo;
         }
         _effect3_1 = null;
         _effect3_2 = null;
      }
      
      private function addeffect3_2() : void
      {
         if(_effect3_2)
         {
            return;
         }
         this.position = _effect3_1.position;
         _effect3_1BodyPos.y -= 50;
         this._body.position.set(_effect3_1BodyPos);
         var _loc3_:Vector2D = this.position.clone();
         var _loc1_:Vector.<Texture> = _assetDict["ac"]["effect3_2"];
         var _loc2_:BitmapSprite = new BitmapSprite(_loc1_);
         GameFrame.juggler.add(_loc2_);
         _loc2_.loop = false;
         Sprite(this._display.getChildAt(0)).addChild(_loc2_);
         _effect3_2 = _loc2_;
      }
      
      private function addeffect3_1() : void
      {
         if(_effect3_1)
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
         var _loc3_:SkillConfigVO = _skillConfigVo3;
         _loc3_.shootSpeedX = Math.abs(_loc1_.x) / (_loc3_.shootTime / 1000) / 3;
         _loc3_.shootSpeedY = 0;
         _loc4_ = this.position.clone();
         _effect3_1 = addSKillEntity("effect3_1",_loc3_,_loc4_,true,this.userVo.campId,1,2,2);
         _effect3_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
      
      override public function setToDie() : void
      {
         if(this.dieSkillConfigVo)
         {
            _actionState = 0;
            _isAttack = false;
            manConfigVo.skills["effect4"] = dieSkillConfigVo;
            toAttack(74);
            isReadyCanAI = false;
         }
         super.setToDie();
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(param1 == 74)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
      
      override public function toDie() : void
      {
         if(this.dieSkillConfigVo)
         {
            if(_AI)
            {
               _AI.destroy();
               _AI = null;
            }
            isReadyCanAI = false;
            clearShoot();
         }
         else
         {
            super.toDie();
         }
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(currentActionState != 74)
         {
            super.checkZhaoHuan(param1);
         }
         if(_readyZ == true)
         {
            super.checkZhaoHuan(param1);
            param1 = param1.clone();
            param1.summonCoord = new Point(param1.summonCoord.x * -1,param1.summonCoord.y);
            super.checkZhaoHuan(param1);
            sendEntityDeadCmd();
            destory();
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_readyZ)
         {
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         _skillConfigVo4 = skillConfigVo.clone();
      }
   }
}

