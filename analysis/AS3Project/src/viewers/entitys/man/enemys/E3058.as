package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3058 extends MonsterEntity
   {
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var url:String;
      
      private var _isR:Boolean;
      
      private var _e3012:E3012;
      
      private var _appearMc:MovieClip;
      
      private var mc_none:MovieClip;
      
      private var mc_dead:MovieClip;
      
      private var _targetPos:Vector2D;
      
      public function E3058()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         var _loc1_:int = _manConfigVo.resourcesId;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         url = _loc2_.getManNormalURL();
         appear();
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
      }
      
      private function appear() : void
      {
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_appear");
         _appearMc = new _loc1_();
         Sprite(this._display.getChildAt(0)).addChild(_appearMc);
         _appearMc.addFrameScript(_appearMc.totalFrames - 1,start);
      }
      
      private function start() : void
      {
         _appearMc.stop();
         _appearMc.parent.removeChild(_appearMc);
         _appearMc = null;
         if(!_nowAnimation)
         {
         }
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_none");
         mc_none = new _loc1_();
         mc_none.gotoAndStop(1);
         Sprite(this._display.getChildAt(0)).addChildAt(mc_none,0);
         isReadyCanAI = true;
         _isR = true;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.gravMass = 0;
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = -150;
         super.addHurtEffect(param1);
         var _loc2_:Number = userVo.hp / userVo.hpMax;
         var _loc3_:int = (1 - _loc2_) * 5;
         if(mc_none)
         {
            mc_none.gotoAndStop(_loc3_);
         }
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      override public function toWalk() : void
      {
      }
      
      override protected function die() : void
      {
         advanceTime(33);
         if(_nowAnimation)
         {
            _nowAnimation.destroy();
            _nowAnimation = null;
         }
         GameFrame.juggler.remove(this);
         if(mc_none)
         {
            mc_none.parent.removeChild(mc_none);
            mc_none = null;
         }
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_dead");
         mc_dead = new _loc1_();
         Sprite(this._display.getChildAt(0)).addChild(mc_dead);
         mc_dead.addFrameScript(mc_dead.totalFrames - 1,destory);
      }
      
      override protected function hide(param1:Number) : void
      {
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
   }
}

