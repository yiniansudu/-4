package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3478;
   
   public class E3478 extends MonsterEntity
   {
      
      private var _attack1Sk:SkillEntity;
      
      private var url:String;
      
      private var _appearMc:MovieClip;
      
      private var nowf:int = 1;
      
      private var _totalTime:int = 1000;
      
      private var _skc:SkillConfigVO;
      
      public function E3478()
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
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_idle");
         _appearMc = new _loc1_();
         Sprite(this._display.getChildAt(0)).addChild(_appearMc);
         _appearMc.gotoAndStop(1);
         GameFrame.juggler.delayCall(addattakc1,5000);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_appearMc && _appearMc.currentFrame != _appearMc.totalFrames)
         {
            _totalTime += param1;
            nowf = _totalTime / 1000;
            _appearMc.gotoAndStop(nowf);
         }
         else if(_appearMc && _appearMc.currentFrame >= _appearMc.totalFrames)
         {
            if(_attack1Sk && _attack1Sk.deleted)
            {
               goToDie();
            }
         }
      }
      
      override protected function CollideBeforeCan() : Boolean
      {
         if(!_skc)
         {
            _skc = this.manConfigVo.skills["attack1"];
         }
         if(_attackSkillConfigvo && _attackSkillConfigvo.id == this._skc.id)
         {
            return false;
         }
         return super.CollideBeforeCan();
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.x = param1.y = 0;
         super.onHurtVelocity(param1);
      }
      
      private function addattakc1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         _skc = this.manConfigVo.skills["attack1"];
         _skc.shootTime = 3600000;
         _skc.level = -2;
         _attack1Sk = addSKillEntity("attack1_1",_skc,this.position.clone(),true,2,1,2,2,-1,Skill3478);
      }
      
      override public function destory() : void
      {
         if(_attack1Sk)
         {
            _attack1Sk.destory();
            _attack1Sk = null;
         }
         super.destory();
      }
      
      override protected function hide(param1:Number) : void
      {
         param1 = 1;
         super.hide(param1);
      }
   }
}

