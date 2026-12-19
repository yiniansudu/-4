package viewers.entitys.others
{
   import flash.display.MovieClip;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import viewers.entitys.Entity;
   
   public class DialogTrigger extends JITrigger
   {
      
      private var _mc:MovieClip;
      
      public function DialogTrigger()
      {
         super();
      }
      
      override public function trigger(param1:Entity) : void
      {
         var _loc4_:LevelConfigVO = null;
         if(UserModelManager.getIns().getMaxPlayerLevel() < this.properties.properties.playerLevel)
         {
            destory();
            return;
         }
         var _loc3_:int = int(this.properties.properties.prevBid);
         if(_loc3_ > 0)
         {
            _loc4_ = LevelModelManager.getIns().getLevelByID(_loc3_);
            if(_loc4_.passNum < 1)
            {
               destory();
               return;
            }
         }
         _loc4_ = LevelModelManager.getIns().getLevelByID(this.properties.properties.deletedByBid);
         if(_loc4_.passNum > 0)
         {
            destory();
            return;
         }
         if(_mc && _mc.parent)
         {
            return;
         }
         var _loc2_:String = properties.properties.content;
         _mc = CreateComponent.createSimpleNpcDialog(_loc2_,goBattle,properties.properties.mcbtn);
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
         if(_mc && _mc.parent && _mc.parent.contains(_mc))
         {
            _mc.parent.removeChild(_mc);
         }
         _mc = null;
      }
      
      private function goBattle() : void
      {
         var _loc1_:int = int(properties.properties.bid);
         ApplicationFacade.getInstance().sendNotification("enterGateway",{"battleId":_loc1_});
      }
   }
}

