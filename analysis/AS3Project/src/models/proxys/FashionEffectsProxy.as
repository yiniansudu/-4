package models.proxys
{
   import models.vo.FashionEffectsVO;
   
   public class FashionEffectsProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "FashionEffectsProxy";
      
      private static var _configs:Vector.<FashionEffectsVO> = new Vector.<FashionEffectsVO>();
      
      public function FashionEffectsProxy()
      {
         super("FashionEffectsProxy",null);
      }
      
      public static function getConfigBy_originalFashionId(param1:String) : FashionEffectsVO
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < FashionEffectsProxy._configs.length)
         {
            if(FashionEffectsProxy._configs[_loc2_].originalFashionId == param1)
            {
               return _configs[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function get configs() : Vector.<FashionEffectsVO>
      {
         return _configs;
      }
      
      override protected function load(param1:String) : void
      {
         var _loc2_:String = null;
         var _loc3_:* = undefined;
         _priority = 2;
         if(_dataItem)
         {
            _loc2_ = "FashionEffects.xml";
            _loc3_ = _dataItem.fzDict[_loc2_];
            if(!_dataItem.fzDictXmlObj[_loc2_])
            {
               _loc3_ = new XML(_dataItem.fzDict[_loc2_]).RECORD;
            }
            parseAll2(_loc3_);
         }
      }
      
      protected function parseAll2(param1:*) : void
      {
         for each(var _loc2_:XML in param1)
         {
            parse(_loc2_);
         }
      }
      
      override protected function parseAll(param1:XML) : void
      {
         for each(var _loc2_:XML in param1)
         {
            parse(_loc2_);
         }
      }
      
      override protected function parse(param1:XML) : void
      {
         var _loc2_:FashionEffectsVO = new FashionEffectsVO();
         _loc2_.buildFormXML(param1);
         _configs.push(_loc2_);
      }
   }
}

