package modules.personalShow.model
{
   import models.proxys.RequestProxy;
   
   public class PSProxy extends RequestProxy
   {
      
      public static const NAME:String = "PSProxy";
      
      public function PSProxy(param1:String = null, param2:Object = null)
      {
         super("PSProxy",param2);
      }
      
      public function criticism(param1:Object) : void
      {
         sendMessage("scene.roleRankHandler.criticiseLike",criticismBack,param1);
      }
      
      private function criticismBack(param1:Object) : void
      {
         this.alert(0,"点赞成功");
         PSDataManager.getIns().pushLike(param1);
         facade.sendNotification("UPDATE_CRITICIS");
      }
      
      public function setHideList(param1:Object) : void
      {
         sendMessage("scene.socialHandler.setHideList",null,param1);
      }
   }
}

