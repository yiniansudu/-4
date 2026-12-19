package viewers.entitys.man.skills.ts2
{
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import viewers.entitys.man.PlayerEntity;
   
   public class ArrowShenJinStay extends BitmapSprite
   {
      
      private var _stayInPlayer:PlayerEntity;
      
      private var _stayInPlayerVec:Vector2D;
      
      private var _time:Number = 0;
      
      public function ArrowShenJinStay(param1:Vector.<Texture>, param2:int = 30)
      {
         super(param1,param2);
      }
      
      public function set time(param1:Number) : void
      {
         _time = param1;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ArrowShenJinStay = null;
         super.advanceTime(0);
         _time += param1;
         if(_time >= 10000)
         {
            destroy();
            if(_stayInPlayer && _stayInPlayer.arrowsts && _stayInPlayer.arrowsts.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < _stayInPlayer.arrowsts.length)
               {
                  _loc2_ = _stayInPlayer.arrowsts[_loc3_];
                  if(_loc2_.name == this.name)
                  {
                     _stayInPlayer.arrowsts.splice(_loc3_,1);
                     break;
                  }
                  _loc3_++;
               }
            }
            return;
         }
         if(_stayInPlayer && (_stayInPlayer.isDie || _stayInPlayer.deleted))
         {
            _time = 10000;
            destroy();
         }
      }
      
      override public function gotoFrame(param1:int) : void
      {
         if(param1 >= totalFrame)
         {
            return;
         }
         super.gotoFrame(param1);
      }
      
      public function setArrowStay(param1:PlayerEntity, param2:Number, param3:Number) : void
      {
         _stayInPlayer = param1;
         _stayInPlayerVec = new Vector2D(param2,param3);
      }
      
      public function get target() : PlayerEntity
      {
         return _stayInPlayer;
      }
      
      public function getArrowStayPos() : Vector2D
      {
         return _stayInPlayerVec.add(_stayInPlayer.position);
      }
      
      public function get isDie() : Boolean
      {
         return _time >= 10000;
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Armature = null;
         super.destroy();
         if(this._ars && this._ars.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this._ars.length)
            {
               _loc1_ = this._ars[_loc2_];
               _loc1_.dispose();
               _loc2_++;
            }
            this._ars = null;
         }
      }
   }
}

