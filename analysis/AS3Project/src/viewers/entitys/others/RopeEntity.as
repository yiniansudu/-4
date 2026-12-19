package viewers.entitys.others
{
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   
   public class RopeEntity extends Entity
   {
      
      private var bd:BitmapData;
      
      private var assetLink:String;
      
      public function RopeEntity(param1:String)
      {
         super();
         this.assetLink = param1;
         draw();
      }
      
      public function draw() : void
      {
         var _loc3_:String = AssetsURL.getMapURL(BattleModelManager.getIns().levelInfo.mapURL + ".swf");
         var _loc2_:Class = AssetManager.getIns().getClass(_loc3_,assetLink);
         bd = new _loc2_();
         var _loc1_:Bitmap = new Bitmap(bd);
         _loc1_.x = -_loc1_.width / 2;
         _loc1_.y = -_loc1_.height / 2;
         _display.addChild(_loc1_);
      }
      
      override public function updateDisplay() : void
      {
         super.updateDisplay();
         _position.x = display.x = _body.position.x;
         _position.y = display.y = _body.position.y;
         display.rotation = _body.rotation * 180 / 3.141592653589793 % 360;
      }
   }
}

