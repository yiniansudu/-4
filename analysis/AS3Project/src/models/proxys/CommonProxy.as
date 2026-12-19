package models.proxys
{
   import flash.geom.Point;
   import models.configs.CommonConfig;
   
   public class CommonProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "CommonProxy";
      
      public function CommonProxy()
      {
         super();
      }
      
      override protected function load(param1:String) : void
      {
         var _loc3_:* = undefined;
         if(_dataItem)
         {
            _loc3_ = _dataItem.fzDict["Common.xml"];
            if(!dataIsObject)
            {
               parseAll(new XML(_loc3_));
            }
            else
            {
               for each(var _loc2_ in _loc3_)
               {
                  parse(_loc2_);
               }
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
         var _loc2_:String = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         _loc5_ = 0;
         while(_loc5_ < param1.children().length())
         {
            _loc2_ = param1.children()[_loc5_].localName();
            _loc4_ = param1[_loc2_].toString();
            if(_loc2_ == "deathMove")
            {
               _loc3_ = param1[_loc2_].toString().split(",");
               CommonConfig[_loc2_] = new Point(_loc3_[0],_loc3_[1]);
            }
            else
            {
               CommonConfig[_loc2_] = _loc4_;
            }
            _loc5_++;
         }
         if(CommonConfig.dungeonActivityMonsterIDs == "-1" || CommonConfig.dungeonActivityMonsterIDs == "")
         {
            CommonConfig.dungeonActivityMonsterIDs = null;
         }
      }
   }
}

