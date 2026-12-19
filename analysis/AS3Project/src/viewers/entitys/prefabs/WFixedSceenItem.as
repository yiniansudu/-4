package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import flash.geom.Point;
   import models.vo.BodyUserData;
   import nape.phys.Body;
   import utils.CBTypes;
   import viewers.container.BattleMap;
   
   public class WFixedSceenItem extends WTrigger
   {
      
      private var moveNames:Array;
      
      private var moveLayers:Array;
      
      private var moveSpeed:Array;
      
      private var moveTime:int;
      
      private var moveDelay:Number;
      
      private var _time:Number = 0;
      
      private var _moveEnabled:Boolean;
      
      private var resetMoveTime:Boolean;
      
      private var resetMoveDelay:Boolean;
      
      private var pos:Point;
      
      private var newpos:Vector2D;
      
      private var _fixed:Boolean;
      
      private var fixedX:Boolean;
      
      private var fixedY:Boolean;
      
      private var _oldParent:Object;
      
      public function WFixedSceenItem(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function get bodyType() : String
      {
         return "kc";
      }
      
      override protected function init() : void
      {
         super.init();
         rigid.setSensor(false,1,-1);
         rigid.collisionGroup = 1024;
         rigid.collisionMask = -1;
         var _loc1_:Body = rigid.body;
         _loc1_.cbTypes.add(CBTypes.wall);
         var _loc2_:BodyUserData = rigid.body.userData.data;
         _loc2_.group = "wall";
         _loc1_.userData.data = _loc2_;
         _loc2_.gameObject = this;
         this.newpos = this.rigid.position.clone();
         this.pos = new Point(this.rigid.position.x,this.rigid.position.y);
         rigid.setMaterial(objvo.properties);
         fixedX = this.objvo.properties.fixedX;
         fixedY = this.objvo.properties.fixedY;
      }
      
      private function onUpdateBg() : void
      {
         var _loc1_:Point = BattleMap.Ins.globalToLocal(this.pos);
         if(fixedX)
         {
            newpos.x = _loc1_.x;
         }
         rigid.position = this.newpos;
         if(!(fixedX && fixedY))
         {
            if(!fixedY && _oldParent)
            {
               this.display.y = this.objvo.height + _oldParent.y;
            }
         }
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         _moveEnabled = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.display && !!this.objvo.properties.layer && !_fixed)
         {
            getBgByName(this.objvo.properties.layer).addChild(this.display);
            _fixed = true;
         }
         var _loc2_:Point = BattleMap.Ins.globalToLocal(this.pos);
         if(fixedX)
         {
            newpos.x = _loc2_.x;
         }
         rigid.position = this.newpos;
      }
      
      override public function destroy() : void
      {
         EventManager.off("onUpdateBg",this.onUpdateBg);
         if(this.display && this.display.parent && this.display.parent.contains(this.display))
         {
            this.display.parent.removeChild(this.display);
         }
         super.destroy();
      }
   }
}

