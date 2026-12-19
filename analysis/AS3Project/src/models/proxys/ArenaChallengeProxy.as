package models.proxys
{
   import flash.utils.Dictionary;
   import models.vo.RoleConfigVO;
   
   public class ArenaChallengeProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "ArenaChallenge";
      
      private var _mans:Vector.<RoleConfigVO> = new Vector.<RoleConfigVO>();
      
      private var _dungeons:Dictionary = new Dictionary();
      
      public function ArenaChallengeProxy(param1:String = null, param2:Object = null)
      {
         super("ArenaChallenge",param2);
      }
      
      override protected function load(param1:String) : void
      {
         _priority = 1;
         if(_dataItem)
         {
            parseAll2("ArenaChallenge.xml");
         }
      }
      
      override protected function onDataLoadComplete(... rest) : void
      {
         super.onDataLoadComplete(rest[0]);
      }
      
      protected function parseAll2(param1:String) : void
      {
         var _loc3_:* = getConfigDataByName(param1);
         for each(var _loc2_:XML in _loc3_)
         {
            parse(_loc2_);
         }
      }
      
      public function getConfigDataByroleConditions(param1:String) : *
      {
         var _loc3_:* = getConfigDataByName("ArenaChallenge.xml");
         for each(var _loc2_:XML in _loc3_)
         {
            if(_loc2_["roleConditions"] == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function getConfigDataByName(param1:String) : *
      {
         var _loc2_:* = _dataItem.fzDictXmlObj[param1];
         if(!_loc2_)
         {
            _loc2_ = new XML(_dataItem.fzDict[param1]).RECORD;
            _dataItem.fzDictXmlObj[param1] = _loc2_;
         }
         return _loc2_;
      }
   }
}

