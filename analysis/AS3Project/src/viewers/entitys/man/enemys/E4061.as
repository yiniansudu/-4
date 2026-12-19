package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.textures.Texture;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.managers.BattleModelManager;
   import nape.shape.Shape;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.prefabs.WFloor;
   
   public class E4061 extends MonsterEntity
   {
      
      private var _idleInd:int = -1;
      
      private var heights:Array = [140,90,60];
      
      private var rigid_shape:Shape;
      
      private var shapeScale:int = 2;
      
      private var _lifeTime:int;
      
      private var _floorItem:WFloor;
      
      private var _burnTime:Number;
      
      private var _iceTime:Number;
      
      private var fire:SkillEntity;
      
      public function E4061()
      {
         super();
      }
      
      public function get lifeTime() : int
      {
         return _lifeTime;
      }
      
      public function set lifeTime(param1:int) : void
      {
         _lifeTime = param1;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         randomIdle();
         var _loc1_:ObjectVO = new ObjectVO();
         _loc1_.name = this.userVo.name + this.userVo.entitieId;
         _loc1_.width = 70;
         _loc1_.height = 2;
         _loc1_.x = this.position.x - _loc1_.width / 2;
         _loc1_.y = this.position.y;
         _loc1_.properties = new Dictionary();
         _loc1_.properties.bodyType = "kc";
         _floorItem = new WFloor(_loc1_);
         var _loc2_:Shape = _floorItem.Rigid.body.shapes.at(0);
         _loc2_.filter.collisionMask = 1 | 2;
         this.rigid_shape = _loc2_;
         if(this.userVo.configVo.param2)
         {
            _lifeTime = this.userVo.configVo.param2.lifeTime || 5000;
         }
         if(GameData.uid == 100 && false)
         {
            _lifeTime *= 10;
         }
         this.userVo.isNoTrue1 = true;
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         randomIdle();
         toSkill(70 + this._idleInd);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         this.changeCamp();
         super.onAnimationPlayComplete();
      }
      
      override public function getCollidedWidth(param1:ICollide) : Boolean
      {
         return super.getCollidedWidth(param1);
      }
      
      private function changeCamp() : void
      {
         var _loc1_:Vector2D = null;
         this.userVo.campId = 1;
         BattleModelManager.getIns().removeFromCamp(this.Id);
         BattleModelManager.getIns().addEntity(this,1);
         if(this._floorItem)
         {
            _loc1_ = _floorItem.Rigid.position.clone();
            _loc1_.y = this.position.y - this.heights[this._idleInd - 1];
            _floorItem.Rigid.position = _loc1_;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(rigid_shape.bounds.height < 20)
         {
            shapeScale += 2;
            rigid_shape.scale(1,shapeScale / rigid_shape.bounds.height);
         }
         if(_burnTime > 0)
         {
            _burnTime -= param1;
            if(_burnTime <= 0)
            {
               this.burnComplete();
            }
         }
         if(_iceTime > 0)
         {
            _iceTime -= param1;
            if(_iceTime <= 0)
            {
               this.iceComplete();
            }
         }
         if(_lifeTime > 0)
         {
            _lifeTime -= param1;
            if(_lifeTime <= 0)
            {
               goToDie();
               this.display.visible = false;
               this.removeFloor();
            }
         }
      }
      
      private function randomIdle() : void
      {
         if(this._idleInd == -1)
         {
            this._idleInd = int(BattleModelManager.getIns().getRandom() * 3) + 1;
         }
      }
      
      public function gotoAndIdle(param1:int) : void
      {
         _idleInd = param1;
         updateAnimation();
      }
      
      public function burn(param1:Number, param2:SkillEntity) : void
      {
         this.fire = param2;
         this._burnTime = param1;
      }
      
      private function burnComplete() : void
      {
         var _loc1_:Vector2D = null;
         this.fire = null;
         this._idleInd++;
         if(this._idleInd >= 4)
         {
            this.goToDie();
         }
         else
         {
            this.updateAnimation();
            if(this._floorItem)
            {
               _loc1_ = _floorItem.Rigid.position.clone();
               _loc1_.y = this.position.y - this.heights[this._idleInd - 1];
               _floorItem.Rigid.position = _loc1_;
            }
         }
      }
      
      public function ice() : void
      {
         if(this.fire)
         {
            this.fire.destory();
            this.fire = null;
         }
         this._burnTime = 0;
         this.iceComplete();
      }
      
      private function iceComplete() : void
      {
         var _loc1_:Vector2D = null;
         this._idleInd--;
         if(this._idleInd <= 1)
         {
            this._idleInd = 1;
         }
         this.updateAnimation();
         if(this._floorItem)
         {
            _loc1_ = _floorItem.Rigid.position.clone();
            _loc1_.y = this.position.y - this.heights[this._idleInd - 1];
            _floorItem.Rigid.position = _loc1_;
         }
      }
      
      private function removeFloor() : void
      {
         if(_floorItem)
         {
            _floorItem.destroy();
            _floorItem = null;
         }
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         super.updateAnimation(param1);
      }
      
      override protected function getTextureActionName(param1:int) : String
      {
         var _loc2_:String = super.getTextureActionName(param1);
         if(_idleInd != -1 && param1 == 1)
         {
            _loc2_ = "idle" + _idleInd;
         }
         return _loc2_;
      }
      
      override public function destory() : void
      {
         this.removeFloor();
         super.destory();
      }
      
      override protected function getHBTextureByActionState(param1:int) : Vector.<Texture>
      {
         var _loc3_:String = this.getTextureActionName(param1);
         if(_idleInd != -1 && param1 == 1)
         {
            _loc3_ = "idle" + _idleInd;
         }
         var _loc4_:int = 0;
         if(_direction == -1)
         {
            _loc4_ = 1;
         }
         if(!_assetDict || !_assetDict["hb"][_loc3_])
         {
            return null;
         }
         return _assetDict["hb"][_loc3_][_loc4_];
      }
   }
}

