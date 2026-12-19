package modules.utils.propskill
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.text.TextField;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.ResourceVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicSprite;
   import modules.utils.CreateComponent;
   
   public class PropCatchSkill extends BasicSprite
   {
      
      private var icon:Bitmap;
      
      private var _ID:int;
      
      private var _skillVo:Object;
      
      private var isSmall:Boolean;
      
      private var isMedium:Boolean;
      
      private var _Name:String = "prop";
      
      private var txtNum:TextField;
      
      public var skillLevel:int = 0;
      
      public var data:Object;
      
      public function PropCatchSkill(param1:int)
      {
         var _loc3_:String = null;
         super();
         this.isSmall = true;
         this.isMedium = isMedium;
         this._ID = param1;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(ItemVoManager.getIns().getResourceIdById(param1));
         _loc3_ = _loc2_.normal;
         AssetManager.getIns().loadAsset(AssetsURL.getSkillUrl(_loc3_,isSmall),"pic",onComplete);
         txtNum = CreateComponent.createTextField(0,18,40,20,"left",12);
         this.addChild(txtNum);
         update();
      }
      
      private function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         icon = new Bitmap(_loc2_.bitmap.bitmapData);
         this.addChildAt(icon,0);
      }
      
      public function update() : void
      {
         var _loc1_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(ID);
         if(_loc1_)
         {
            txtNum.text = "" + _loc1_.count;
         }
         else
         {
            txtNum.text = "0";
         }
      }
      
      public function get ID() : int
      {
         return _ID;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         icon = null;
      }
      
      public function get skillVo() : Object
      {
         return _skillVo;
      }
      
      public function get Name() : String
      {
         return _Name;
      }
   }
}

