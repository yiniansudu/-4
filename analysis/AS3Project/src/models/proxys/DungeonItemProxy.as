package models.proxys
{
   import models.managers.ManModelManager;
   import models.vo.DungeonItemVO;
   import modules.ApplicationFacade;
   
   public class DungeonItemProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "DungeonItemProxy";
      
      public function DungeonItemProxy()
      {
         super("DungeonItemProxy",null);
      }
      
      public static function getConfigById(param1:int) : DungeonItemVO
      {
         var _loc3_:DungeonItemVO = null;
         var _loc2_:Object = ApplicationFacade.getInstance().retrieveProxy("DungeonItemProxy").getData();
         if(_loc2_ && _loc2_[param1])
         {
            _loc3_ = new DungeonItemVO();
            _loc3_.buildFormXML(_loc2_[param1]);
            return _loc3_;
         }
         return null;
      }
      
      override protected function load(param1:String) : void
      {
         _priority = 2;
         if(_dataItem)
         {
            if(!dataIsObject)
            {
               parseAll(new XML(_dataItem.fzDict["DungeonItem.xml"]));
            }
            else
            {
               parseJson(_dataItem.fzDict["DungeonItem.xml"]);
            }
         }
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
         var _loc2_:DungeonItemVO = new DungeonItemVO();
         _loc2_.buildFormXML(param1);
         ManModelManager.getIns().addItem(_loc2_);
      }
   }
}

