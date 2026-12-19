package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.container.RunCatchBattleMap;
   import viewers.entitys.Entity;
   
   public class Hurt2Entity extends BattleItemEntity
   {
      
      private var _hbTs:Vector.<Texture>;
      
      private var _destory7:int;
      
      public function Hurt2Entity()
      {
         _useMan = true;
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.position.x <= -50)
         {
            this.destory();
         }
         if(_destory7 > 0)
         {
            _destory7 -= param1;
            if(_destory7 <= 0)
            {
               this.destory();
            }
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         if(_body)
         {
            attack();
            GameFrame.juggler.add(this);
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         if(properties.properties.hasOwnProperty("density"))
         {
            _material.dynamicFriction = properties.properties.density;
            _material.density = properties.properties.density;
         }
         else
         {
            _material.dynamicFriction = 100;
            _material.density = 100;
         }
         var _loc2_:Array = String(properties.properties.force).split(",");
         var _loc3_:Vec2 = new Vec2(_loc2_[0],_loc2_[1]);
         param1.force = _loc3_;
         if(param1.force.x == -500000 || param1.force.x == 800000)
         {
            if(BattleMap.Ins && BattleMap.Ins is RunCatchBattleMap)
            {
               _destory7 = 5000;
            }
         }
         if(_assetDict)
         {
            attack();
            GameFrame.juggler.add(this);
         }
      }
      
      private function destory22() : void
      {
         BattleModelManager.getIns().removeEntityByUid(this.Id,true);
      }
      
      override public function draw() : void
      {
         super.draw();
         if(this.userVo.campId != 0)
         {
            this.userVo.atk = properties.properties.atk;
            this.userVo.type = ManType.SKILL;
            this.userVo.protectedData.build(this.userVo.cloneToObject());
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(properties.properties.hasOwnProperty("aniLoop"))
         {
            if(properties.properties.aniLoop == "0")
            {
               return;
            }
         }
         _actionState = 0;
         attack();
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
         if(_nowAnimation)
         {
            _nowAnimation.loop = true;
         }
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         if(!_skillConfigVo)
         {
            _skillConfigVo = SkillModelManager.getIns().getSkillConfigVOByID(properties.properties.skillId).clone();
         }
         return _skillConfigVo;
      }
      
      override public function trigger(param1:Entity) : void
      {
         attack();
         GameFrame.juggler.add(this);
         if(properties.properties.hasOwnProperty("deletedAtTriggerAfter") && properties.properties.deletedAtTriggerAfter == 0)
         {
            delete properties.properties.triggerIDArr;
         }
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
      }
      
      override public function updateDisplay() : void
      {
         _position.x = display.x = _body.position.x;
         _position.y = display.y = _body.position.y;
         display.rotation = _body.rotation * 180 / 3.141592653589793 % 360;
      }
   }
}

