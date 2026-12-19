package modules.union.model
{
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   
   public class UnionListProxy extends RequestProxy
   {
      
      private static var total:int = -1;
      
      public static const NAME:String = "UnionListProxy";
      
      private static var list:Array = [];
      
      public function UnionListProxy(param1:String = null, param2:Object = null)
      {
         super("UnionListProxy",param2);
      }
      
      public function request() : void
      {
         var _loc1_:RequestVO = null;
         if(total == -1)
         {
            _loc1_ = new RequestVO("scene.leagueHandler.getLeagueList_1",{},backUnionList);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
      }
      
      private function backUnionList(param1:Object) : void
      {
         trace(JSON.stringify(param1));
         list.length = 0;
         if(param1.count == -1)
         {
         }
      }
      
      public function push(param1:Object) : void
      {
         list = list.concat(param1.list);
         total = param1.all;
         if(list.length == param1.all)
         {
            total = -1;
         }
      }
      
      public function setApply(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.leagueSetting",setApplyBack,param1);
      }
      
      private function setApplyBack(param1:Object) : void
      {
      }
   }
}

