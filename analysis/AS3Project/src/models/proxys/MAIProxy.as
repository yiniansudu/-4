package models.proxys
{
   import models.managers.BehaviorManager;
   import models.vo.AIConfigVO;
   import models.vo.BehaviorConfigVO;
   import modules.ApplicationFacade;
   
   public class MAIProxy extends BasicConfigProxy
   {
      
      public function MAIProxy(param1:Object = null)
      {
         super("MAIProxy",param1);
      }
      
      public static function getAI(param1:Number) : AIConfigVO
      {
         var _loc2_:* = undefined;
         var _loc4_:AIConfigVO = null;
         var _loc3_:MAIProxy = MAIProxy(ApplicationFacade.getInstance().retrieveProxy("MAIProxy"));
         if(_loc3_.getData())
         {
            _loc2_ = _loc3_.getData()["MAi.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc4_ = new AIConfigVO();
               _loc4_.buildFormXML(_loc2_[param1]);
               BehaviorManager.getIns().addAI(_loc4_);
               return _loc4_;
            }
         }
         return null;
      }
      
      public static function getBehavior(param1:Number) : BehaviorConfigVO
      {
         var _loc2_:* = undefined;
         var _loc4_:BehaviorConfigVO = null;
         var _loc3_:MAIProxy = MAIProxy(ApplicationFacade.getInstance().retrieveProxy("MAIProxy"));
         if(_loc3_.getData())
         {
            _loc2_ = _loc3_.getData()["Behavior.xml"];
            if(_loc2_ && _loc2_[param1])
            {
               _loc4_ = new BehaviorConfigVO();
               _loc4_.buildFormXML(_loc2_[param1]);
               BehaviorManager.getIns().addBehaVO(_loc4_);
               return _loc4_;
            }
         }
         return null;
      }
      
      override protected function load(param1:String) : void
      {
         if(_dataItem)
         {
            if(!dataIsObject)
            {
               parseAll(new XML(_dataItem.fzDict["Behavior.xml"]));
               parseAI(new XML(_dataItem.fzDict["MAi.xml"]));
            }
            else
            {
               parseJson(_dataItem.fzDict);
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
      
      protected function parseAI(param1:XML) : void
      {
         var _loc3_:AIConfigVO = null;
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc3_ = new AIConfigVO();
            _loc3_.buildFormXML(_loc2_);
            BehaviorManager.getIns().addAI(_loc3_);
         }
      }
      
      override protected function parse(param1:XML) : void
      {
         var _loc2_:BehaviorConfigVO = new BehaviorConfigVO();
         _loc2_.buildFormXML(param1);
         BehaviorManager.getIns().addBehaVO(_loc2_);
      }
   }
}

