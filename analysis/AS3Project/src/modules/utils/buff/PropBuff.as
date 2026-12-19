package modules.utils.buff
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import models.managers.ResourceManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.BuffSceneVo;
   import models.vo.ResourceVO;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicSprite;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropList;
   
   public class PropBuff extends BasicSprite
   {
      
      private var icon:Bitmap;
      
      public var id:int;
      
      public var isMax:Boolean;
      
      public var vo:BuffSceneConfigVo;
      
      public var data:Object;
      
      private var _buff:BuffSceneVo;
      
      public function PropBuff(param1:int, param2:Boolean = false, param3:BuffSceneVo = null)
      {
         var _loc5_:String = null;
         super();
         this._buff = param3;
         if(this._buff)
         {
            this.id = param3.configId;
         }
         else
         {
            this.id = param1;
         }
         this.isMax = param2;
         vo = ItemVoManager.getIns().getBuffSceneConfigVoById(this.id);
         var _loc4_:BuffSceneConfigVo = ItemVoManager.getIns().getBuffSceneConfigVoById(this.id);
         var _loc7_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc4_.resourceId);
         var _loc6_:String = _loc7_.normal;
         if(PropList.dataBuff[this.id + param2.toString()] == null)
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            this.addChild(icon);
            _loc5_ = "";
            if(param2)
            {
               _loc5_ = AssetsURL.getBuffMaxUrl(_loc6_);
            }
            else
            {
               _loc5_ = AssetsURL.getBuffUrl(_loc6_);
               icon.width = icon.height = 30;
            }
            AssetManager.getIns().loadAsset(_loc5_,"pic",onComplete);
         }
         else
         {
            addIcon();
         }
      }
      
      public function get buff() : BuffSceneVo
      {
         return _buff;
      }
      
      private function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         PropList.dataBuff[id + isMax.toString()] = _loc2_.bitmap;
         addIcon();
      }
      
      private function addIcon() : void
      {
         if(icon)
         {
            if(this.contains(icon))
            {
               this.removeChild(icon);
            }
            icon = null;
         }
         icon = PropList.getCloneBuff(id + isMax.toString());
         this.addChild(icon);
      }
      
      override public function dispose() : void
      {
         vo = null;
         data = null;
         if(icon)
         {
            if(this.contains(icon))
            {
               this.removeChild(icon);
            }
            icon = null;
         }
         super.dispose();
      }
   }
}

