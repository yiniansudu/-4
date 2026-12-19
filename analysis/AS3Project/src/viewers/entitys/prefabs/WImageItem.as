package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetsURL;
   import com.greensock.TweenMax;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import models.DragonParamLoader;
   import models.PropertyName;
   import models.managers.DragonResourceManager;
   
   public class WImageItem extends WTrigger
   {
      
      private var _isOpen:Boolean = true;
      
      private var _tween:TweenMax;
      
      private var _aniPath:Array;
      
      public function WImageItem(param1:ObjectVO)
      {
         super(param1);
         EventManager.on("event_map_complete",this.onMapComplete);
      }
      
      public function get isOpen() : Boolean
      {
         return _isOpen;
      }
      
      private function onMapComplete() : void
      {
         var _loc1_:TMXLayer = null;
         var _loc2_:ObjectVO = this.objvo;
         if(_loc2_.properties.hasOwnProperty("addChildLayer"))
         {
            _loc1_ = this.getBgByName(_loc2_.properties.addChildLayer);
            if(_loc1_)
            {
               _loc1_.addChild(this.display);
            }
         }
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(objvo.properties.hasOwnProperty("isOpen"))
         {
            _isOpen = objvo.properties.isOpen;
         }
         if(this.objvo.properties.hasOwnProperty(PropertyName.aniPath))
         {
            _aniPath = this.objvo.properties.aniPath.split(",");
         }
         if(_isOpen)
         {
            buildDragon(_aniPath[0]);
         }
         if(this.display)
         {
            this.display.mouseEnabled = this.display.mouseChildren = false;
         }
      }
      
      private function buildDragon(param1:String) : void
      {
         new DragonParamLoader(AssetsURL.getMapURL(param1),this.onccc1,3);
         param1;
      }
      
      private function onccc1(param1:Object) : void
      {
         var _loc2_:Armature = null;
         if(deleted)
         {
            return;
         }
         var _loc3_:String = param1[0];
         if(_loc3_ == AssetsURL.getMapURL(this._aniPath[0]))
         {
            DragonResourceManager.getIns().addBattleDisposeUrl(AssetsURL.getMapURL(this._aniPath[0]));
            _loc2_ = DragonResourceManager.getIns().getArmature(_loc3_,this._aniPath[1]);
            if(_loc2_)
            {
               this._armature = _loc2_;
               this.display.addChild(_loc2_.display as DisplayObject);
               _loc2_.animation.gotoAndPlay("idle");
            }
         }
      }
      
      public function setOpen(param1:Boolean, param2:Boolean, param3:Number = 2) : void
      {
         this._isOpen = param1;
         if(_tween)
         {
            _tween.kill();
         }
         if(this._isOpen)
         {
            buildDragon(_aniPath[0]);
            if(param2)
            {
               this.display.alpha = 0;
               _tween = TweenMax.to(this.display,param3,{"alpha":1});
            }
         }
         else
         {
            _tween = TweenMax.to(this.display,param3,{
               "alpha":0,
               "onComplete":onChange2
            });
         }
      }
      
      private function onChange2() : void
      {
         if(this._armature)
         {
            if(this._armature.display && this._armature.display.parent && this._armature.display.parent.contains(this._armature.display))
            {
               this._armature.display.parent.removeChild(this._armature.display);
            }
            this._armature.dispose();
            _armature = null;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         EventManager.off("event_map_complete",this.onMapComplete);
         if(this.display && this.display.parent && this.display.parent.contains(this.display))
         {
            this.display.parent.removeChild(this.display);
         }
      }
   }
}

