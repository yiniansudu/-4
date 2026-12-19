package models.proxys
{
   import models.vo.FightAttributeVO;
   
   public class FightAttributeProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "FightAttributeProxy";
      
      private var _datas:Vector.<FightAttributeVO>;
      
      public function FightAttributeProxy()
      {
         super("FightAttributeProxy",null);
      }
      
      override protected function load(param1:String) : void
      {
         _priority = 2;
         _datas = new Vector.<FightAttributeVO>();
         if(_dataItem)
         {
            if(!dataIsObject)
            {
               parseAll(new XML(_dataItem.fzDict["FightAttribute.xml"]));
            }
            else
            {
               parseJson(_dataItem.fzDict["FightAttribute.xml"]);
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
         var _loc2_:FightAttributeVO = new FightAttributeVO();
         _loc2_.buildFormXML(param1);
         _datas.push(_loc2_);
      }
      
      public function get datas() : Vector.<FightAttributeVO>
      {
         return _datas;
      }
      
      public function getFightAttributeByRoleId(param1:int) : FightAttributeVO
      {
         var _loc2_:FightAttributeVO = null;
         for each(var _loc3_:FightAttributeVO in _datas)
         {
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
         }
         if(dataIsObject)
         {
            _loc2_ = new FightAttributeVO();
            _loc2_.buildFormXML(getData()[param1]);
            _datas.push(_loc2_);
            return _loc2_;
         }
         return null;
      }
   }
}

