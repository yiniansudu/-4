package viewers.entitys.prefabs
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import models.vo.BodyUserData;
   import utils.CBTypes;
   
   public class WMoveEntity extends WTrigger
   {
      
      private var moveSpeed:Array;
      
      private var moveTime:int;
      
      private var _moveEnabled:Boolean;
      
      private var _time:Number = 0;
      
      private var moveNames:Array;
      
      public function WMoveEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function get bodyType() : String
      {
         return objvo.properties.bodyType;
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         this.active = true;
         this.rigid.position = objvo.getCenter();
         this.rigid.Velocity = GameFrame.normalToBodyVelocity(this.moveSpeed[0],this.moveSpeed[1]);
         this._time = 0;
         this._moveEnabled = true;
      }
      
      override protected function init() : void
      {
         super.init();
         if(1 || objvo.properties.tag == "floor")
         {
            rigid.addCbTypes(CBTypes.floorCbType);
            rigid.body.userData.data.group = "floor";
            rigid.collisionGroup = 256;
            rigid.setSensor(false,1,-1);
         }
         this.moveSpeed = this.objvo.properties.moveSpeed.split(",");
         this.moveTime = this.objvo.properties.moveTime;
         if(this.objvo.properties.moveNames)
         {
            this.moveNames = this.objvo.properties.moveNames.split(",");
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(!this._moveEnabled)
         {
            return;
         }
         if(this.rigid && this.display)
         {
            this.display.x = this.rigid.position.x;
            this.display.y = this.rigid.position.y + this.objvo.height / 2;
         }
         if(this._moveEnabled)
         {
            this._time += param1;
            if(this._time >= this.moveTime)
            {
               _moveEnabled = false;
               this.active = false;
            }
         }
      }
   }
}

