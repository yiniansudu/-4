package models.proxys
{
   import flash.utils.Dictionary;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import modules.ApplicationFacade;
   
   public class ResourceProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "ResourceProxy";
      
      private var _resources:Dictionary = new Dictionary();
      
      public function ResourceProxy()
      {
         super("ResourceProxy",null);
      }
      
      public static function getResVoById(param1:int) : ResourceVO
      {
         var _loc3_:ResourceVO = null;
         var _loc2_:* = ApplicationFacade.getInstance().retrieveProxy("ResourceProxy").getData();
         if(_loc2_ && _loc2_[param1])
         {
            _loc3_ = new ResourceVO();
            _loc3_.buildFormXML(_loc2_[param1]);
            return _loc3_;
         }
         return null;
      }
      
      public function get resources() : Dictionary
      {
         return _resources;
      }
      
      override protected function load(param1:String) : void
      {
         _priority = 2;
         if(_dataItem)
         {
            if(!dataIsObject)
            {
               parseAll(new XML(_dataItem.fzDict["Resource.xml"]));
            }
            else
            {
               parseJson(_dataItem.fzDict["Resource.xml"]);
            }
         }
      }
      
      override protected function parseAll(param1:XML) : void
      {
         for each(var _loc2_ in param1.RECORD)
         {
            parse(_loc2_);
         }
         ResourceManager.getIns().setResources(_resources);
      }
      
      override protected function parse(param1:XML) : void
      {
         var _loc2_:ResourceVO = new ResourceVO();
         _loc2_.buildFormXML(param1);
         if(_loc2_.fashionShareUrl != null)
         {
            var pattern:RegExp = /y(\d+)/;
            _loc2_.frame = int(_loc2_.fashionShareUrl.match(pattern)[1]);
         }
         _resources[_loc2_.resourcesId] = _loc2_;
      }
      
      override protected function parseJson(param1:Object) : void
      {
         super.parseJson(param1);
         ResourceManager.getIns().setResources(_resources);
      }
   }
}

