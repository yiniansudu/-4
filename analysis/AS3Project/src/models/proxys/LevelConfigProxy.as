package models.proxys
{
   import models.configs.CombineConditionConfigVO;
   import models.configs.CombineConfigVO;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import modules.ApplicationFacade;
   
   public class LevelConfigProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "LevelConfigProxy";
      
      public static const canFlashIds:Array = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,300,31,310,32,320,33,330,34,340,35,350,36,360,37,370,38,380,39,40,400,41,410,42,420,43,430,44,440,45,450,46,460,461,47,1025,500,10250,48,1026,1027,501,10260,10270,49,1028,502,10280,50,1029,503,10290,51,1030,1031,504,10300,10310,52,1033,505,10330,53,1034,506,54,1035,1036,507,10340,10350,55,1037,1012,1009,1001,1020,10200,1021,10210,1022,10220,1002,1024,1003,1004,1005,1006,1015,1007,1008,1023,1032,1014,1010,1011,1013,1016,10160,1017,10170,1018,1019,10190,2001,2002,2003,2004,2005,2006,2132,2026,2028,2031,2032,2133,2044,2045,2047,2048,2134,2020,2046,2007,2008,2009,2010,2011,2012,2013,2014,2015,2016,2017,2018,2019,2030,2021,2024,2025,2049,2050,2051,2081,2083,2084,2086,2087,2056,2053,2063,2089,2090,2091,2092,2022,2023,2027,2029,2055,2052,2033,2057,2058,2059,2060,2120,2064,2065,2066,2121,2061,2062,2085,2034,2054,2067,2080,2126,2127,2035,2036,2037,2038,2043,2039,2040,2041,2042
      ,2068,2069,2070,2116,2071,2072,2073,2117,2074,2075,2076,2118,2077,2078,2079,2119,2082,2111,2094,2095,2096,2097,2098,2099,2100,2101,2102,2103,2104,2105,2106,2107,2108,2109,2128,2129,2130,2131,2112,2113,2114,2115,2122,2123,2124,2125,2135,3001,3002,3003,3004,3005,3006,3007,3008,3009,3010,3011,4001,4002,4003,5101,5102,5103,5104,5105,5106,5107,5108,5109,5110,6001,6002,6102,6003,6103,6004,6104,6005,6105,6006,6106,6007,6107,6008,6108,6009,6010,6011,6111,6012,6013,6113,6213,6014,6015,6016,6017,6018,6021,6022,6023,6024,6025,7001,7002,7003,7004,7005,8001,8002,8007,8003,8004,8005,8008,8006,8009,8010,8011,8012,9001,9002,9003,9004,9005,9006,9007,9008,9009,9010,9011,9012,9013,9014,9015,9016,9017,9018,90001,90002,90003,90004,90005,90006,90007,90008,90009,90010,90011,90012,100001,100002,100003,100004,100005,100011,100012,100013,100014,200101,200102,200103,200201,200202,200203,200301,200302,200303,200401];
      
      public function LevelConfigProxy()
      {
         super("LevelConfigProxy",null);
      }
      
      public static function getLevelConfigVOById(param1:int) : LevelConfigVO
      {
         var _loc3_:Object = null;
         var _loc2_:LevelConfigVO = null;
         if(ApplicationFacade.getInstance().retrieveProxy("LevelConfigProxy").getData())
         {
            _loc3_ = ApplicationFacade.getInstance().retrieveProxy("LevelConfigProxy").getData()["Dungeon.xml"];
            _loc2_ = new LevelConfigVO();
            _loc2_.buildFormXML(_loc3_[param1]);
            return _loc2_;
         }
         return null;
      }
      
      override protected function load(param1:String) : void
      {
         if(_dataItem)
         {
            if(!dataIsObject)
            {
               parseAll(new XML(_dataItem.fzDict["Dungeon.xml"]));
               parseAllC(new XML(_dataItem.fzDict["SailingCombine.xml"]));
               parseAllC2(new XML(_dataItem.fzDict["SailingCondition.xml"]));
            }
            else
            {
               parseJson(_dataItem.fzDict);
               if(!_dataItem.fzDictXmlObj["SailingCombine.xml"])
               {
                  parseAllC(new XML(_dataItem.fzDict["SailingCombine.xml"]));
               }
               if(!_dataItem.fzDictXmlObj["SailingCondition.xml"])
               {
                  parseAllC2(new XML(_dataItem.fzDict["SailingCondition.xml"]));
               }
            }
         }
      }
      
      override protected function onDataLoadComplete(... rest) : void
      {
         super.onDataLoadComplete(rest[0]);
      }
      
      protected function parseAllC(param1:XML) : void
      {
         var _loc2_:CombineConfigVO = null;
         for each(var _loc3_:XML in param1.RECORD)
         {
            _loc2_ = new CombineConfigVO();
            _loc2_.buildFormXML(_loc3_);
            LevelModelManager.getIns().addCombineConfig(_loc2_);
         }
      }
      
      protected function parseAllC2(param1:XML) : void
      {
         var _loc2_:CombineConditionConfigVO = null;
         for each(var _loc3_:XML in param1.RECORD)
         {
            _loc2_ = new CombineConditionConfigVO();
            _loc2_.buildFormXML(_loc3_);
            LevelModelManager.getIns().addCombineConditionConfig(_loc2_);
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
         var _loc2_:LevelConfigVO = new LevelConfigVO();
         _loc2_.buildFormXML(param1);
         LevelModelManager.getIns().addLevelConfig(_loc2_);
      }
   }
}

