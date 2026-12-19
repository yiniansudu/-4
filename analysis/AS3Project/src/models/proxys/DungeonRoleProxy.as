package models.proxys
{
   import flash.utils.Dictionary;
   import models.vo.RoleConfigVO;
   
   public class DungeonRoleProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "DungeonRole";
      
      private var _mans:Vector.<RoleConfigVO> = new Vector.<RoleConfigVO>();
      
      private var _dungeons:Dictionary = new Dictionary();
      
      public function DungeonRoleProxy(param1:String = null, param2:Object = null)
      {
         super("DungeonRole",param2);
      }
      
      override protected function load(param1:String) : void
      {
         _priority = 1;
         if(_dataItem)
         {
            parseAll2("DungeonRole.xml");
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
      
      override protected function parseAll(param1:XML) : void
      {
         for each(var _loc2_:XML in param1.RECORD)
         {
            parse(_loc2_);
         }
      }
      
      override protected function parse(param1:XML) : void
      {
         var _loc4_:int = 0;
         var _loc3_:RoleConfigVO = new RoleConfigVO();
         _loc3_.buildFormXML(param1);
         var _loc2_:Array = String(param1.dungeonId).split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_dungeons.hasOwnProperty(_loc2_[_loc4_]) == false)
            {
               _dungeons[int(_loc2_[_loc4_])] = new Vector.<RoleConfigVO>();
            }
            _dungeons[int(_loc2_[_loc4_])].push(_loc3_);
            _loc4_++;
         }
      }
      
      public function getManByDugeonID(param1:int, param2:int) : RoleConfigVO
      {
         for each(var _loc3_:RoleConfigVO in _dungeons[param1])
         {
            if(_loc3_.id == param2)
            {
               return _loc3_;
            }
         }
         throw new Error("副本：" + param1 + "找不到" + param2);
      }
      
      public function getConfigDataByName(param1:String) : *
      {
         var _loc2_:* = _dataItem.fzDict[param1];
         if(!_dataItem.fzDictXmlObj[param1])
         {
            _loc2_ = new XML(_dataItem.fzDict[param1]).RECORD;
         }
         return _loc2_;
      }
   }
}

