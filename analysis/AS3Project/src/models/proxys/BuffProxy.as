package models.proxys
{
   import models.managers.BuffModelManager;
   import models.vo.BuffConfigVO;
   
   public class BuffProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "BuffProxy";
      
      public function BuffProxy()
      {
         super("BuffProxy");
      }
      
      override protected function load(param1:String) : void
      {
         if(_dataItem)
         {
            if(!dataIsObject)
            {
               parseAll(new XML(_dataItem.fzDict["Buff.xml"]));
            }
            else
            {
               parseJson(_dataItem.fzDict["Buff.xml"]);
            }
         }
      }
      
      override protected function onDataLoadComplete(... rest) : void
      {
         super.onDataLoadComplete(rest[0]);
      }
      
      override protected function parseAll(param1:XML) : void
      {
         for each(var _loc2_:XML in param1.RECORD)
         {
            parse(_loc2_);
         }
      }
      
      override protected function parse(param1:XML) : void
      {
         var _loc2_:BuffConfigVO = new BuffConfigVO();
         _loc2_.buildFormXML(param1);
         BuffModelManager.getIns().addBuff(_loc2_);
      }
      
      public function getConfigVoById(param1:int) : BuffConfigVO
      {
         var _loc2_:BuffConfigVO = null;
         var _loc3_:Object = getData();
         if(_loc3_ && _loc3_[param1])
         {
            _loc2_ = new BuffConfigVO();
            _loc2_.buildFormXML(_loc3_[param1]);
            return _loc2_;
         }
         return null;
      }
   }
}

