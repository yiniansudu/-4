package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import dragonBones.events.AnimationEvent;
   import flash.display.Sprite;
   import models.vo.BodyUserData;
   import nape.phys.Body;
   import utils.CBTypes;
   
   public class WGround extends WTrigger
   {
      
      private var standPlayAnimations:Array;
      
      private var currAnimationName:String;
      
      public function WGround(param1:ObjectVO)
      {
         this.display = new Sprite();
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         rigid.setSensor(false,1,-1);
         rigid.collisionGroup = 2048;
         rigid.collisionMask = -1;
         var _loc1_:Body = rigid.body;
         _loc1_.cbTypes.add(CBTypes.groundType);
         var _loc2_:BodyUserData = rigid.body.userData.data;
         _loc2_.group = "ground";
         _loc1_.userData.data = _loc2_;
         _loc2_.gameObject = this;
      }
      
      override protected function onFacComplete() : void
      {
         super.onFacComplete();
         this.display.addChild(this._armature.display as Sprite);
         this._armature.addEventListener("complete",this.onAniPlayComplete);
      }
      
      protected function onAniPlayComplete(param1:AnimationEvent) : void
      {
         if(this.standPlayAnimations && this.standPlayAnimations.length == 0 && currAnimationName == "dead")
         {
            this.destroy();
         }
      }
   }
}

