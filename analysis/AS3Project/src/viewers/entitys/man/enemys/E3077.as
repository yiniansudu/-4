package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3077 extends MonsterEntity
   {
      
      private var url:String;
      
      private var mc_none:MovieClip;
      
      private var _isR:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      public function E3077()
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
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc2_:Class = null;
         var _loc4_:PlayerEntity = null;
         var _loc3_:AnimationMovieclip = null;
         var _loc5_:AnimationMovieclip = null;
         var _loc7_:AnimationMovieclip = null;
         var _loc6_:Vector2D = null;
         if(!_isR)
         {
            return;
         }
         if(this.getChengMoCanNotRelease(param1))
         {
            return;
         }
         if(param1 == 71)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            _loc2_ = AssetManager.getIns().getClass(url,"mc_eff12");
            _loc3_ = new AnimationMovieclip(_loc2_,false);
            mc_none.mc_eff12.addChild(_loc3_);
            onAttacking();
         }
         else if(param1 == 72)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(!_skillConfigVo2)
            {
               _skillConfigVo2 = _skillConfigVo;
            }
            _loc2_ = AssetManager.getIns().getClass(url,"mc_eff12");
            _loc5_ = new AnimationMovieclip(_loc2_,false);
            mc_none.mc_eff12.addChild(_loc5_);
            GameFrame.juggler.delayCall(skill2222,1000);
         }
         else if(param1 == 73)
         {
            _skillConfigVo = _manConfigVo.skills[ActionState.getName(param1)];
            if(!_skillConfigVo3)
            {
               _skillConfigVo3 = _skillConfigVo;
            }
            _loc2_ = AssetManager.getIns().getClass(url,"mc_eff3");
            _loc7_ = new AnimationMovieclip(_loc2_,false);
            mc_none.mc_eff3.addChild(_loc7_);
            onAttacking();
            _loc4_ = this.userVo.getHatredEntity();
            if(_loc4_)
            {
               _loc6_ = _loc4_.position.clone();
            }
            else
            {
               _loc6_ = this.position.clone();
            }
            GameFrame.juggler.delayCall(skill31,1320,_loc6_);
         }
      }
      
      private function skill2222() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         checkZhaoHuan(_skillConfigVo2);
      }
      
      protected function skill31(param1:Vector2D) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.skill3();
         var _loc2_:SkillConfigVO = _skillConfigVo3.clone();
         _loc2_.summonMonster = 0;
         addSKillEntity("effect3_1",_loc2_,param1,false,this.userVo.campId);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = -1;
         super.updateDirection(param1);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.birthId = 1;
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = -330;
         super.addHurtEffect(param1);
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override protected function die() : void
      {
         ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this.userVo);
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

