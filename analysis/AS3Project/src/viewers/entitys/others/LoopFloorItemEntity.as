package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import nape.phys.Body;
   import utils.Physics;
   
   public class LoopFloorItemEntity extends BattleItemEntity
   {
      
      private var _oldCollidmask:int;
      
      private var animations:Object;
      
      private var currAnimation:Object;
      
      private var currInd:int = -1;
      
      public function LoopFloorItemEntity()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         if(this.properties.properties.hasOwnProperty("animations"))
         {
            this.animations = JSON.parse(this.properties.properties.animations);
         }
         if(this.animations)
         {
            this.nextAnimation();
         }
         GameFrame.juggler.add(this);
      }
      
      private function nextAnimation() : void
      {
         this.currInd++;
         if(this.currInd >= this.animations.length)
         {
            this.currInd = 0;
         }
         this.currAnimation = this.animations[this.currInd];
         this.currAnimation.nowTime = 0;
         this.playLink(this.currAnimation.name);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.currAnimation)
         {
            this.currAnimation.nowTime += param1;
            if(this.currAnimation.addBody > 0)
            {
               if(this.currAnimation.nowTime >= this.currAnimation.addBody)
               {
                  this.addBody();
               }
            }
            if(this.currAnimation.removeBody > 0)
            {
               if(this.currAnimation.nowTime >= this.currAnimation.removeBody)
               {
                  this.removeBody();
               }
            }
            if(this.currAnimation.nowTime >= this.currAnimation.time)
            {
               nextAnimation();
            }
         }
      }
      
      private function addBody() : void
      {
         if(this.body)
         {
            this.body.space = Physics.Ins.space;
         }
      }
      
      private function removeBody() : void
      {
         if(this.body)
         {
            this.body.space = null;
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         _oldCollidmask = this.body.shapes.at(0).filter.collisionMask;
      }
      
      override public function destory() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         super.destory();
      }
   }
}

