package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SummerRoleEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.others.SummerGameTrigger;
   
   public class E4134 extends MonsterEntity
   {
      
      private var target:PlayerEntity;
      
      private var speed:Number;
      
      private var maxSpeed:Number;
      
      private var _cd:int;
      
      private var _stop:Boolean;
      
      private var skillProbability:Array;
      
      private var _flyOut:Vector2D;
      
      private var skill1Effect:Object;
      
      private var skill2Effect:Object;
      
      private var skill3Effect:Object;
      
      public function E4134()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         param1.shapes.at(0).filter.collisionMask = 0;
         param1.shapes.at(1).filter.collisionMask = 0;
         super.setPhysicsBody(param1);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.speed = this.userVo.configVo.param2.speed;
               this.skillProbability = this.userVo.configVo.param2.skillProbability;
               this.skill1Effect = this.userVo.configVo.param2.skill1Effect;
               this.skill2Effect = this.userVo.configVo.param2.skill2Effect;
               this.skill3Effect = this.userVo.configVo.param2.skill3Effect;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(isNaN(this.speed))
         {
            this.speed = 100;
         }
         if(!skillProbability)
         {
            skillProbability = [110,20,30];
         }
         if(!skill1Effect)
         {
            skill1Effect = {
               "effectType":2,
               "effectValue":-0.4,
               "effectTime":10000,
               "hurtStandTime":1000
            };
         }
         if(!skill2Effect)
         {
            skill2Effect = {
               "effectType":2,
               "effectValue":-0.4,
               "effectTime":10000,
               "hurtStandTime":1000
            };
         }
         this.maxSpeed = this.speed;
         target = getPlayer();
         target;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_cd > 0)
         {
            _cd -= param1;
            if(_cd <= 0)
            {
               randAttack();
            }
         }
         if(target && !_stop)
         {
            this.seekTarget(param1,target.position);
            this.display.scaleX = this.display.scaleY = target.display.scaleX;
            if(this.bodyPosition.x + param1 / 1000 * speed >= this.target.bodyPosition.x)
            {
               _stop = true;
               _cd = 500;
            }
         }
         if(_flyOut)
         {
            this.seekTarget(param1,_flyOut);
            if(this.position.y <= 0)
            {
               this.destory();
               this._flyOut = null;
            }
         }
      }
      
      private function randAttack() : void
      {
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:int = ManModelManager.getIns().getManById(this.manConfigVo.id,null).resourcesId;
         var _loc6_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc4_);
         var _loc8_:String = _loc6_.getManBattleURLS()[0];
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(_loc8_);
         ManResourceManager.getIns().buildResourceByManByscale(this.manConfigVo.id,_loc2_,true,1,false,false,this.display.scaleX);
         var _loc1_:int = 0;
         _loc9_ = 0;
         while(_loc9_ < skillProbability.length)
         {
            _loc1_ += skillProbability[_loc9_];
            _loc9_++;
         }
         var _loc5_:Number = _loc1_ * BattleModelManager.getIns().getRandom();
         SimpleTextLog.getIns().log2("cskillProbability",_loc5_);
         _loc7_ = 0;
         while(_loc7_ < skillProbability.length)
         {
            _loc3_ = Number(skillProbability[_loc7_]);
            if(_loc3_ > _loc5_)
            {
               toAttack(71 + _loc7_);
               break;
            }
            _loc5_ -= _loc3_;
            _loc7_++;
         }
      }
      
      private function seekTarget(param1:Number, param2:Vector2D) : void
      {
         var _loc4_:Vector2D = param2.subtract(this.position);
         var _loc5_:Number = _loc4_.length;
         _loc4_.normalize();
         var _loc3_:Number = this.bodyPosition.y - target.bodyPosition.y;
         if(_loc5_ < maxSpeed)
         {
            _loc4_ = _loc4_.multiply(_loc5_);
         }
         else
         {
            _loc4_ = _loc4_.multiply(maxSpeed);
         }
         this.bodyPosition.x += _loc4_.x * param1 / 1000;
         this.bodyPosition.y += _loc4_.y * param1 / 1000;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
         destory();
         this.display.visible = false;
      }
      
      private function toFlyOut() : void
      {
         _flyOut = new Vector2D(this.position.x + 400,-200);
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         var _loc4_:SummerGameTrigger = Prefab.getObjByName("gameControl");
         if(manConfigVo.skills["effect1"].id == param3.id)
         {
            if(_loc4_)
            {
               _loc4_.OnHitItem(param1 as SummerRoleEntity,skill1Effect);
            }
         }
         else if(manConfigVo.skills["effect2"].id == param3.id)
         {
            if(_loc4_)
            {
               _loc4_.OnHitItem(param1 as SummerRoleEntity,skill2Effect);
            }
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         if(param1.frameLabel == "dropFeather")
         {
            toDropItem();
         }
      }
      
      private function toDropItem() : void
      {
         if(skill3Effect.drop)
         {
            return;
         }
         if(!skill3Effect.offset)
         {
            skill3Effect.offset = [0,0];
            skill3Effect.SummerSurfingItemID = 1;
         }
         var _loc1_:SummerGameTrigger = Prefab.getObjByName("gameControl");
         if(_loc1_)
         {
            skill3Effect.x = this.bodyPosition.x + skill3Effect.offset[0];
            skill3Effect.y = this.bodyPosition.y + skill3Effect.offset[1];
            _loc1_.OnDropItem(skill3Effect);
            skill3Effect.drop = true;
         }
      }
   }
}

