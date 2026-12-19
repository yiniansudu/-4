package models.proxys
{
   import models.vo.SummerSurfingVO;
   
   public class SummerSurfingProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "SummerSurfingProxy";
      
      private var _configs:Array = [];
      
      private var _groups:Array = [];
      
      private var _items:Object = {};
      
      public function SummerSurfingProxy(param1:String = null, param2:Object = null)
      {
         super("SummerSurfingProxy",param2);
      }
      
      public function get items() : Object
      {
         return _items;
      }
      
      public function get groups() : Array
      {
         return _groups;
      }
      
      override protected function load(param1:String) : void
      {
         if(_dataItem)
         {
            if(!_dataItem.fzDictXmlObj["SummerSurfing.xml"])
            {
               parseAll(new XML(_dataItem.fzDict["SummerSurfing.xml"]));
            }
            else
            {
               parseJson(_dataItem.fzDict["SummerSurfing.xml"]);
               for each(var _loc2_:XML in data)
               {
                  parse(_loc2_);
               }
            }
         }
         _dataItem;
      }
      
      public function parseAllGroup_Item() : void
      {
         if(_groups.length > 0)
         {
            return;
         }
         if(this._dataIsObject)
         {
            parseAllGroupByJson(_dataItem.fzDict["SummerSurfingGroup.xml"]);
            parseAllItemByJson(_dataItem.fzDict["SummerSurfingItem.xml"]);
         }
         else
         {
            parseAllGroup(new XML(_dataItem.fzDict["SummerSurfingGroup.xml"]));
            parseAllItem(new XML(_dataItem.fzDict["SummerSurfingItem.xml"]));
         }
      }
      
      private function parseAllItemByJson(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc5_:String = null;
         for each(var _loc3_ in param1)
         {
            _loc4_ = {};
            for each(var _loc2_ in _loc3_.children())
            {
               _loc5_ = String(_loc2_.localName());
               _loc4_[_loc5_] = _loc2_.toString();
            }
            _items[_loc4_.id] = _loc4_;
         }
      }
      
      private function parseAllGroupByJson(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc5_:String = null;
         for each(var _loc3_ in param1)
         {
            _loc4_ = {};
            for each(var _loc2_ in _loc3_.children())
            {
               _loc5_ = String(_loc2_.localName());
               _loc4_[_loc5_] = _loc2_.toString();
            }
            _groups.push(_loc4_);
         }
      }
      
      private function parseAllGroup(param1:XML) : void
      {
         var _loc4_:Object = null;
         var _loc5_:String = null;
         for each(var _loc3_:XML in param1.RECORD)
         {
            _loc4_ = {};
            for each(var _loc2_ in _loc3_.children())
            {
               _loc5_ = String(_loc2_.localName());
               _loc4_[_loc5_] = _loc2_.toString();
            }
            _loc4_.distance = _loc4_.distance.split("-");
            if(_loc4_.distance.length == 2)
            {
               _loc4_.distance[0] = int(_loc4_.distance[0]);
               _loc4_.distance[1] = int(_loc4_.distance[1]);
            }
            else if(_loc4_.distance.length == 3)
            {
               _loc4_.distance[0] = int(_loc4_.distance[0]);
               _loc4_.distance[1] = int(-_loc4_.distance[2]);
            }
            _groups.push(_loc4_);
         }
         _groups;
      }
      
      private function parseAllItem(param1:XML) : void
      {
         var _loc4_:Object = null;
         var _loc5_:String = null;
         for each(var _loc3_:XML in param1.RECORD)
         {
            _loc4_ = {};
            for each(var _loc2_ in _loc3_.children())
            {
               _loc5_ = String(_loc2_.localName());
               _loc4_[_loc5_] = _loc2_.toString();
            }
            _items[_loc4_.id] = _loc4_;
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
         var _loc2_:SummerSurfingVO = new SummerSurfingVO();
         _loc2_.buildFormXML(param1);
         _configs.push(_loc2_);
         _configs;
      }
      
      public function getConfigById(param1:int) : SummerSurfingVO
      {
         for each(var _loc2_:SummerSurfingVO in _configs)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getConfigByStageId(param1:int) : SummerSurfingVO
      {
         for each(var _loc2_:SummerSurfingVO in _configs)
         {
            if(_loc2_.dungeonId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}

