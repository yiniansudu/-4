package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.events.AnimationEvent;
   import flash.display.Sprite;
   import models.vo.BodyUserData;
   import nape.phys.Body;
   import utils.CBTypes;
   
   public class WFloor extends WTrigger
   {
      
      private var standPlayAnimations:Array;
      
      private var currAnimationName:String;
      
      public function WFloor(param1:ObjectVO)
      {
         this.display = new Sprite();
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         rigid.setSensor(false,1,-1);
         rigid.collisionGroup = 256;
         rigid.collisionMask = -1;
         var _loc1_:Body = rigid.body;
         _loc1_.cbTypes.add(CBTypes.floorCbType);
         var _loc2_:BodyUserData = rigid.body.userData.data;
         _loc2_.group = "floor";
         _loc1_.userData.data = _loc2_;
         _loc2_.gameObject = this;
      }
      
      public function OnManStandIn() : void
      {
         var _loc1_:String = null;
         SimpleTextLog.getIns().log2("OnManStandIn");
         if(!this.standPlayAnimations && objvo.properties.hasOwnProperty("standPlayAnimations"))
         {
            this.standPlayAnimations = objvo.properties.standPlayAnimations.split(",");
         }
         if(this.standPlayAnimations && this._armature && this.standPlayAnimations.length > 0)
         {
            _loc1_ = this.standPlayAnimations.shift();
            this._armature.animation.stop();
            this._armature.animation.gotoAndPlay(_loc1_);
            currAnimationName = _loc1_;
         }
      }
      
      override protected function onFacComplete() : void
      {
         super.onFacComplete();
         this.display.addChild(this._armature.display as Sprite);
         this._armature.addEventListener("complete",this.onAniPlayComplete);
      }
      
      protected function onAniPlayComplete(param1:AnimationEvent) : void
      {
         trace("onAniPlayComplete");
         if(this.standPlayAnimations && this.standPlayAnimations.length == 0 && currAnimationName == "dead")
         {
            this.destroy();
         }
      }
   }
}

