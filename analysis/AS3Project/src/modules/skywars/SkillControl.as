package modules.skywars
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   
   public class SkillControl implements IAnimatable
   {
      
      private var _shootTime:Number;
      
      private var _effLink:String;
      
      private var _acName:String;
      
      private var _skill:SkillConfigVO;
      
      private var _shootTotalTime:Number = -100;
      
      private var _stayTime:int;
      
      private var _oldp:Vector2D;
      
      private var _isCollided:Boolean;
      
      protected var _nowFrame:int = 0;
      
      protected var _followAcState:String;
      
      protected var _startFrame:int;
      
      protected var _parent:SWSKillEntity;
      
      protected var _parentState:String;
      
      protected var _enabled:Boolean;
      
      private var pos:Vector2D;
      
      protected var manres:*;
      
      protected var rigidbody:RigidBody;
      
      protected var _direction:Vector2D;
      
      private var loopMode:int;
      
      public function SkillControl(param1:SWSKillEntity, param2:String, param3:SkillConfigVO, param4:*, param5:Vector2D, param6:Vector2D, param7:int, param8:RigidBody)
      {
         super();
         this.manres = param4;
         this.pos = param5;
         this._parent = param1;
         this._skill = param3;
         this._effLink = param2;
         this._direction = param6;
         this.loopMode = param7;
         this._shootTime = GameFrame.time;
         this.rigidbody = param8;
      }
      
      public function get shootTime() : Number
      {
         return _shootTime;
      }
      
      public function set shootTime(param1:Number) : void
      {
         _shootTime = param1;
      }
      
      public function get skillConfigVo() : SkillConfigVO
      {
         return _skill;
      }
      
      public function advanceTime(param1:Number) : void
      {
         doInAdvance(param1);
      }
      
      public function doInAdvance(param1:Number) : void
      {
         if(loopMode == 1)
         {
            if(GameFrame.time - _shootTime >= skillConfigVo.shootTime)
            {
               Destroy1();
            }
         }
      }
      
      protected function Destroy1() : void
      {
         this._parent.destroy();
      }
      
      public function Oncollide() : void
      {
         if(this.skillConfigVo.shootTime > 0 && this.skillConfigVo.shootThrough == 0)
         {
            if(this.skillConfigVo.shootDisDelay > 0)
            {
               GameFrame.juggler.delayCall(Destroy1,this.skillConfigVo.shootDisDelay);
            }
            else
            {
               Destroy1();
            }
         }
      }
   }
}

