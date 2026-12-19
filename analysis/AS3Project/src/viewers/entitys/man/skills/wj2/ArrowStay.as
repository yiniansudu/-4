package viewers.entitys.man.skills.wj2
{
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import viewers.entitys.man.PlayerEntity;
   
   public class ArrowStay extends BitmapSprite
   {
      
      private var _stayInPlayer:PlayerEntity;
      
      private var _stayInPlayerVec:Vector2D;
      
      private var _time:Number = 0;
      
      public function ArrowStay(param1:Vector.<Texture>, param2:int = 30)
      {
         super(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         _time += param1;
         if(_time >= 10000)
         {
            destroy();
            return;
         }
         if(_stayInPlayer && (_stayInPlayer.isDie || _stayInPlayer.deleted))
         {
            _time = 10000;
            destroy();
         }
      }
      
      public function setArrowStay(param1:PlayerEntity, param2:Number, param3:Number) : void
      {
         _stayInPlayer = param1;
         _stayInPlayerVec = new Vector2D(param2,param3);
      }
      
      public function getArrowStayPos() : Vector2D
      {
         return _stayInPlayerVec.add(_stayInPlayer.position);
      }
      
      public function get isDie() : Boolean
      {
         return _time >= 10000;
      }
   }
}

