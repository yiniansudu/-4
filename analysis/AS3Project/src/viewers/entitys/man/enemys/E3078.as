package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3078 extends MonsterEntity
   {
      
      private var url:String;
      
      private var mc_none:MovieClip;
      
      private var _isR:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3078()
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
         _isR = true;
      }
      
      private function appear() : void
      {
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_none");
         mc_none = new _loc1_();
         Sprite(this._display.getChildAt(0)).addChildAt(mc_none,0);
         mc_none.mc_eye.visible = false;
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         if(!_isR)
         {
            return;
         }
         if(this.getChengMoCanNotRelease(param1))
         {
            return;
         }
         if(mc_none)
         {
            mc_none.mc_eye.visible = false;
         }
         if(param1 == 71)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            onAttack1ing();
         }
         else if(param1 == 72)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            _skillConfigVo2 = _skillConfigVo;
            mc_none.gotoAndPlay(1);
            mc_none.mc_eye.visible = true;
            mc_none.mc_eye.gotoAndPlay(1);
            GameFrame.juggler.delayCall(skill2,1000);
            onAttacking();
         }
         else if(param1 == 73)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            onAttacking();
         }
      }
      
      private function onAttack1ing() : void
      {
         var _loc1_:SkillConfigVO = skillConfigVo;
         _loc1_ = _loc1_.clone();
         _loc1_.summonCoord = new Point(-550,0);
         updateDirection(1);
         checkZhaoHuan(_loc1_);
         _loc1_ = _loc1_.clone();
         _loc1_.summonCoord = new Point(-550,0);
         updateDirection(-1);
         checkZhaoHuan(_loc1_);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.birthId = 1;
      }
      
      override protected function skill2() : void
      {
         var _loc2_:Vector2D = null;
         if(deleted || isDie)
         {
            return;
         }
         super.skill2();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
         }
         else
         {
            _loc2_ = new Vector2D();
         }
         _loc2_.y = this.position.y;
         addSKillEntity("effect2_1",_skillConfigVo2,_loc2_,false,this.userVo.campId,1,2,2,1000);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function idle() : void
      {
         super.idle();
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
      }
      
      override protected function die() : void
      {
         if(_nowAnimation)
         {
            _nowAnimation.destroy();
            _nowAnimation = null;
         }
         GameFrame.juggler.remove(this);
         var _loc2_:Class = AssetManager.getIns().getClass(url,"mc_dead");
         var _loc1_:MovieClip = new _loc2_();
         Sprite(this._display.getChildAt(0)).addChild(_loc1_);
         _loc1_.addFrameScript(_loc1_.totalFrames - 1,destory);
      }
   }
}

