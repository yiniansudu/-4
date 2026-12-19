package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.SimpleTextLog;
   import flash.display.Sprite;
   import models.vo.BodyUserData;
   import viewers.entitys.prefabs.WTrigger;
   
   public class StandItem extends WTrigger
   {
      
      private var standPlayAnimation:String;
      
      private var outPlayAnimation:String;
      
      private var currAnimationName:String;
      
      public function StandItem(param1:ObjectVO)
      {
         this.display = new Sprite();
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         this.OnManStandIn();
      }
      
      override protected function onExit() : void
      {
         super.onExit();
         this.OnManStandOut();
      }
      
      public function OnManStandIn() : void
      {
         var _loc1_:String = null;
         SimpleTextLog.getIns().log2("OnManStandIn");
         if(!this.standPlayAnimation && objvo.properties.hasOwnProperty("standPlayAnimation"))
         {
            this.standPlayAnimation = objvo.properties.standPlayAnimation;
         }
         if(this.standPlayAnimation)
         {
            _loc1_ = this.standPlayAnimation;
            this.PlayAni(_loc1_);
            currAnimationName = _loc1_;
         }
         this.rigid.active = false;
      }
      
      public function OnManStandOut() : void
      {
         var _loc1_:String = null;
         SimpleTextLog.getIns().log2("OnManStandOut");
         if(!this.outPlayAnimation && objvo.properties.hasOwnProperty("outPlayAnimation"))
         {
            this.outPlayAnimation = objvo.properties.outPlayAnimation;
         }
         if(this.outPlayAnimation)
         {
            _loc1_ = this.outPlayAnimation;
            this.PlayAni(_loc1_);
            currAnimationName = _loc1_;
         }
      }
   }
}

