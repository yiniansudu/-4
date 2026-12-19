package modules.utils.prop
{
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import models.configs.DecorConfigVO;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.MaterialManager;
   
   public class PropUnDec extends Prop
   {
      
      protected var _unionDecorateVo:DecorConfigVO;
      
      public function PropUnDec(param1:int)
      {
         super(param1);
      }
      
      override protected function initProp() : void
      {
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(ItemVoManager.getIns().getResourceIdById(ID));
         var _loc1_:String = _loc2_.normal;
         if(PropList.data[ID] == null)
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            this.addChild(icon);
            AssetManager.getIns().loadAsset(AssetsURL.getPropUnDecUrl(_loc1_),"pic",onComplete);
         }
         else
         {
            addIcon();
         }
      }
      
      override protected function setVo() : void
      {
         _unionDecorateVo = ItemVoManager.getIns().getDecorById(ID);
         _Name = _unionDecorateVo.name;
         _quality = _unionDecorateVo.quality;
         _type = _unionDecorateVo.type;
      }
      
      public function get unionDecorateVo() : DecorConfigVO
      {
         return _unionDecorateVo;
      }
   }
}

