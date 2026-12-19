package modules.utils
{
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import modules.utils.prop.PropList;
   
   public class ManHead extends IconLoad
   {
      
      private var _size:Number = 50;
      
      public function ManHead()
      {
         super();
      }
      
      public static function getManHeadUrl(param1:Number, param2:int = 1) : String
      {
         var _loc4_:Array = ["small","middle","big"];
         return "https://a.img4399.com/" + param1 + "/" + _loc4_[param2];
      }
      
      override public function load(param1:String, param2:int = 0, param3:int = 0, param4:String = null, param5:Function = null) : void
      {
         url = param4 != null ? param4 : param1;
         if(PropList.dataIcon[type + url] == null)
         {
            icon = MaterialManager.getIns().getBitmap("man_head");
            icon.x = param2;
            icon.y = param3;
            this.addChild(icon);
            if(param4 == null)
            {
               AssetManager.getIns().loadAsset(AssetsURL.getIconUrl(url,type),"pic",onComplete);
            }
            else
            {
               AssetManager.getIns().loadAsset(param4,"pic",onComplete);
            }
         }
         else
         {
            addIcon();
         }
         if(icon)
         {
            icon.width = icon.height = _size;
         }
      }
      
      override protected function addIcon() : void
      {
         super.addIcon();
         icon.width = icon.height = _size;
      }
      
      public function get size() : Number
      {
         return _size;
      }
      
      public function set size(param1:Number) : void
      {
         _size = param1;
      }
   }
}

