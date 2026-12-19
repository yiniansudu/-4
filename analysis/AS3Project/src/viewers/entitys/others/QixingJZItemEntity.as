package viewers.entitys.others
{
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.SkillEntity;
   
   public class QixingJZItemEntity extends HurtEntity
   {
      
      private static const RATATIONs:Array = [135,90,45];
      
      private var _arrow:BitmapSprite;
      
      private var _targetRotion:int = 0;
      
      private var _ind:int;
      
      private var _dir:int = 1;
      
      private var _eff:SkillEntity;
      
      private var _oldW:Number;
      
      public function QixingJZItemEntity()
      {
         super();
      }
      
      public function get arrow() : BitmapSprite
      {
         return _arrow;
      }
      
      public function get eff() : SkillEntity
      {
         return _eff;
      }
      
      override protected function onNormalTextureReady() : void
      {
         if(deleted)
         {
            return;
         }
         super.onNormalTextureReady();
         var _loc2_:Class = _at.loaderInfo.applicationDomain.getDefinition("arrow") as Class;
         var _loc1_:Vector.<Texture> = _assetDict["ac"]["arrow"];
         _arrow = new BitmapSprite(_loc1_);
         _arrow.play();
         _oldW = 290;
         _loc2_ = _at.loaderInfo.applicationDomain.getDefinition("idle") as Class;
         var _loc3_:MovieClip = new _loc2_();
         this.display.addChild(_loc3_);
         this.display.addChild(_arrow);
         this.display.rotation = int(this.properties.properties.rayRotationInit);
         _targetRotion = this.display.rotation;
         this._ind = RATATIONs.indexOf(_targetRotion);
         addeff();
      }
      
      private function addeff() : void
      {
         if(_eff)
         {
            BattleModelManager.getIns().removeEntityByUid(_eff.Id,true);
         }
         _eff = addSKillEntity("attack1" + this._ind,skillConfigVo,this.position.clone(),true,2);
         if(_eff && _eff.nowAnimation)
         {
            _eff.nowAnimation.gotoAndPlay(_arrow.currentFrame);
         }
      }
      
      public function correct() : void
      {
         if(eff)
         {
            eff.destory();
         }
         if(_arrow)
         {
            _arrow.destroy();
         }
         _arrow = null;
         _eff = null;
      }
      
      override public function getHitBox() : Bitmap
      {
         var _loc2_:Vector.<Texture> = _assetDict["ac"]["idle"];
         var _loc1_:Texture = _loc2_[0];
         if(!_hb)
         {
            _hb = new Bitmap();
         }
         _hb.bitmapData = _loc1_.bd;
         _hb.x = _position.x + _loc1_.pivot.x;
         _hb.y = _position.y + _loc1_.pivot.y - 0;
         return _hb;
      }
      
      override public function draw() : void
      {
         super.draw();
         if(this.userVo && this.userVo.campId != 0)
         {
            this.userVo.type = "monster";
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
      
      override protected function onHurtAfter() : void
      {
         super.onHurtAfter();
         _ind += _dir;
         if(_ind >= RATATIONs.length)
         {
            _ind = RATATIONs.length - 2;
            _dir = -1;
         }
         if(_ind < 0)
         {
            _dir = 1;
            _ind = 1;
         }
         _targetRotion = RATATIONs[_ind];
         TweenMax.to(this.display,0.2,{"rotation":_targetRotion});
         addeff();
         if(_targetRotion == this.properties.properties.correctRotation)
         {
            if(!getP())
            {
               return;
            }
            this._arrow.scaleX = Number(this.properties.properties.correctWidth) / _oldW;
            getP().trigger(this);
         }
         else
         {
            this._arrow.scaleX = 1;
            getP().outTrigger(this);
         }
      }
      
      private function getP() : Entity
      {
         var _loc2_:int = int(properties.properties.trigger);
         return BattleMap.Ins.map.getEntityByTriggerID(_loc2_);
      }
   }
}

