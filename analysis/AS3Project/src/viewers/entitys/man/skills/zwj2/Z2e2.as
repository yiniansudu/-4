package viewers.entitys.man.skills.zwj2
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import flash.display.Sprite;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class Z2e2 extends SkillEntity
   {
      
      private var _eff2:Boolean;
      
      private var _realSkillConfig:SkillConfigVO;
      
      private var _awake:int = 0;
      
      public function Z2e2(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      private function get isAwake1() : Boolean
      {
         return _awake == 1;
      }
      
      private function get isAwake2() : Boolean
      {
         return _awake == 2;
      }
      
      public function get eff2() : Boolean
      {
         return _eff2;
      }
      
      public function setRealSkill(param1:SkillConfigVO) : void
      {
         _realSkillConfig = param1;
      }
      
      public function setAwake(param1:int) : void
      {
         _awake = param1;
         if(isAwake1 && body)
         {
            body.shapes.at(0).filter.collisionGroup = 1;
            body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400 | 0x0100;
         }
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         if(!isAwake1)
         {
            change2();
         }
      }
      
      override protected function shootEnd() : void
      {
         if(isAwake1 && !_eff2)
         {
            change2();
            return;
         }
         super.shootEnd();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         if(isAwake1)
         {
            param1.shapes.at(0).filter.collisionGroup = 1;
            param1.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400 | 0x0100;
         }
      }
      
      private function change2() : void
      {
         var _loc1_:Vector.<Texture> = undefined;
         if(ManEntity(this._parent).isDie || ManEntity(this._parent).deleted)
         {
            return;
         }
         if(!_eff2)
         {
            if(_nowAnimation)
            {
               _nowAnimation.destroy();
               _nowAnimation = null;
            }
            _effName = "effect2_2";
            _loc1_ = _assetDict["ac"]["effect2_2"];
            _nowAnimation = new BitmapSprite(_loc1_,30);
            _nowAnimation.loop = true;
            Sprite(this._display.getChildAt(0)).addChild(_nowAnimation);
            if(GameFrame.juggler)
            {
               GameFrame.juggler.add(_nowAnimation);
            }
            _nowAnimation.scaleX = direction;
            _shootNowTime = 0;
            _shootTotalTime = _realSkillConfig.shootTime;
            if(isAwake1)
            {
               if(_body)
               {
                  _body.velocity.setxy(0,0);
                  _walk_acceleration = _walkX_accelerationMax = 0;
                  maxVelocity.setxy(0,0);
               }
            }
            _eff2 = true;
            if(!isAwake2)
            {
               ManEntity(this._parent).body.velocity.setxy(0,0);
               ManEntity(this._parent).keyboard.reset();
               ManEntity(this._parent).keyControl.reset();
               ManEntity(this._parent).body.gravMass = 0;
            }
            BuffModelManager.getIns().createBuff([19007401],null,1,ManEntity(this._parent).userVo);
         }
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         if(_eff2 && isAwake1)
         {
            param1.setxy(0,0);
         }
         super.updateBodyVelocity(param1);
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(_eff2)
         {
            return;
         }
         super.updateAnimation(param1);
      }
   }
}

