package viewers.entitys.prefabs
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   
   public class WHurtEntity extends WBattleItem
   {
      
      private var atkRandPos:Array;
      
      private var _lastAttTime:int = -100000;
      
      public function WHurtEntity()
      {
         super();
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(properties.properties.hasOwnProperty("aniLoop"))
         {
            if(properties.properties.aniLoop == "0" || properties.properties.aniLoop == 0)
            {
               if(properties.properties.hasOwnProperty("useAtkCd"))
               {
                  if(properties.properties.useAtkCd == 1)
                  {
                     this.toIdle();
                     GameFrame.juggler.delayCall(attack,skillConfigVo.cd);
                  }
               }
               return;
            }
            if(properties.properties.aniLoop == "2" || properties.properties.aniLoop == 2)
            {
               this.toIdle();
               return;
            }
         }
         _actionState = 0;
         attack();
      }
      
      override public function attack(param1:int = 41) : void
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc3_:String = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Vec2 = null;
         if((_deleted || isDie) && _body && _body.space)
         {
            _body.velocity.setxy(0,0);
            _body.space.bodies.remove(_body);
            _body = null;
         }
         if(deleted || isDie)
         {
            return;
         }
         if(properties && properties.properties.hasOwnProperty("screenV") && BattleModelManager.getIns().nowScreen > properties.properties.screenV)
         {
            return;
         }
         param1 = 41;
         super.attack(param1);
         try
         {
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2("eeeeeeeeeeee",error);
         }
         if(this.properties.properties.hasOwnProperty("groupType"))
         {
            if(this.properties.properties.groupType != "ground")
            {
               _material.dynamicFriction = 0;
               _material.staticFriction = 0;
            }
         }
         else
         {
            _material.dynamicFriction = 0;
            _material.staticFriction = 0;
         }
         if(properties.properties.hasOwnProperty("atkRandPos"))
         {
            if(!this.atkRandPos)
            {
               this.atkRandPos = [];
               _loc4_ = properties.properties.atkRandPos;
               _loc5_ = _loc4_.split("|");
               _loc8_ = 0;
               while(_loc8_ < _loc5_.length)
               {
                  _loc3_ = _loc5_[_loc8_];
                  _loc6_ = _loc3_.split(",");
                  this.atkRandPos.push(_loc6_);
                  _loc8_++;
               }
            }
            _loc7_ = BattleModelManager.getIns().getRandom() * this.atkRandPos.length;
            if(this.body)
            {
               _loc2_ = new Vec2(this.atkRandPos[_loc7_][0],this.atkRandPos[_loc7_][1]);
               SimpleTextLog.getIns().log2("hurtentity,randpos=" + _loc2_);
               this.position = new Vector2D(_loc2_.x,_loc2_.y);
               this.body.position = _loc2_;
            }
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
         if(isDie || deleted)
         {
            return;
         }
         if(properties.properties.hasOwnProperty("waitCd"))
         {
            if(GameFrame.time - _lastAttTime < skillConfigVo.cd)
            {
               return;
            }
         }
         attack();
         if(properties.properties.hasOwnProperty("deletedAtTriggerAfter") && properties.properties.deletedAtTriggerAfter == 0)
         {
            delete properties.properties.triggerIDArr;
         }
         if(properties.properties.hasOwnProperty("waitCd"))
         {
            _lastAttTime = GameFrame.time;
         }
      }
   }
}

