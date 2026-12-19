package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3543 extends MonsterEntity
   {
      
      private var url:String;
      
      protected var _appearMc:MovieClip;
      
      public function E3543()
      {
         super();
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.x = param1.y = 0;
         super.onHurtVelocity(param1);
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         var _loc2_:int = _manConfigVo.resourcesId;
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         url = _loc3_.getManNormalURL();
         if(_nowAnimation)
         {
            _nowAnimation.visible = false;
         }
         var _loc1_:Class = AssetManager.getIns().getClass(url,"mc_idle");
         _appearMc = new _loc1_();
         _appearMc.gotoAndStop(1);
         scaleMc(_appearMc);
         Sprite(this._display.getChildAt(0)).addChild(_appearMc);
         this.userVo.updateHP(-this.userVo.hpMax / 2,false);
      }
      
      private function scaleMc(param1:MovieClip) : void
      {
         param1.scaleX = this.direction;
         param1.mouseChildren = param1.mouseEnabled = false;
         param1.cacheAsBitmap = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         var _loc2_:int = this.userVo.hp / this.userVo.hpMax * 60;
         if(_loc2_ < 1)
         {
            _loc2_ = 1;
         }
         if(_appearMc)
         {
            _appearMc.gotoAndStop(_loc2_);
         }
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         GameFrame.juggler.delayCall(addeff35,1155);
         this._appearMc.visible = false;
      }
      
      private function addeff35() : void
      {
         var _loc6_:Vector2D = null;
         var _loc5_:int = 0;
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:int = 11;
         var _loc3_:Number = this.userVo.hp / this.userVo.hpMax;
         if(_loc3_ < 0.2)
         {
            _loc1_ = 3;
         }
         else if(_loc3_ >= 0.2 && _loc3_ < 0.4)
         {
            _loc1_ = 5;
         }
         else if(_loc3_ >= 0.4 && _loc3_ < 0.6)
         {
            _loc1_ = 7;
         }
         else if(_loc3_ >= 0.6 && _loc3_ < 0.8)
         {
            _loc1_ = 9;
         }
         else if(_loc3_ >= 0.8)
         {
            _loc1_ = 11;
         }
         _loc6_ = this.position.clone();
         _loc6_.y = _loc6_.y + 200;
         addeff5_3(_loc6_);
         var _loc4_:Number = 500;
         var _loc2_:Number = 100;
         _loc5_ = 1;
         while(_loc5_ < _loc1_)
         {
            _loc6_ = this.position.clone();
            _loc6_.x = _loc6_.x - _loc2_;
            _loc6_.y += 150;
            GameFrame.juggler.delayCall(addeff5_3,_loc4_,_loc6_);
            _loc6_ = this.position.clone();
            _loc6_.x = _loc6_.x + _loc2_;
            _loc6_.y += 150;
            GameFrame.juggler.delayCall(addeff5_3,_loc4_,_loc6_);
            _loc2_ += 100;
            _loc4_ += 500;
            _loc5_ += 2;
         }
         GameFrame.juggler.delayCall(goToDie,_loc4_ + 100);
      }
      
      override public function toIdle() : void
      {
         super.toIdle();
         this.display.visible = false;
      }
      
      private function addeff5_3(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo5;
         addSKillEntity("effect5_3",_loc2_,param1,false,this.userVo.campId);
      }
   }
}

