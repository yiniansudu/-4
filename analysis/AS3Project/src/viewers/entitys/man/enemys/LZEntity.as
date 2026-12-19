package viewers.entitys.man.enemys
{
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ResourceManager;
   import models.vo.ManConfigVO;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class LZEntity extends MonsterEntity
   {
      
      private var url:String;
      
      protected var _appearMc:MovieClip;
      
      public function LZEntity()
      {
         super();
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
      }
      
      override public function buildFromVO(param1:UserVO, param2:ManConfigVO) : void
      {
         super.buildFromVO(param1,param2);
         this.userVo.canNotAddBuff = true;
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
         var _loc2_:int = this.userVo.hp / this.userVo.hpMax * 42;
         if(_appearMc)
         {
            _appearMc.gotoAndStop(_appearMc.totalFrames - _loc2_);
         }
      }
      
      override protected function onDieAfterVel() : void
      {
      }
   }
}

