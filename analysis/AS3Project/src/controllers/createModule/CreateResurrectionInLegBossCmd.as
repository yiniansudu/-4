package controllers.createModule
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import models.vo.RequestVO;
   import modules.resurrection.ResurrectionInLegBossMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateResurrectionInLegBossCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateResurrectionInLegBossCmd()
      {
         super();
         "CMD_CREATE_RESURRECTION_IN_LEG_BOSS";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RequestVO = null;
         if(false)
         {
            _loc2_ = new RequestVO("scene.leagueBossHandler.killByLeagueBoss",null,onDc);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else
         {
            this.onDc({"code":200});
         }
      }
      
      private function onDc(param1:Object) : void
      {
         var _loc5_:AssetItem = null;
         var _loc4_:Class = null;
         var _loc3_:MovieClip = null;
         var _loc2_:Shape = null;
         if(param1.hasOwnProperty("code"))
         {
            if(param1.code == 200)
            {
               _loc5_ = AssetManager.getIns().getAssetByName("ui4001");
               _loc4_ = _loc5_.loaderInfo.applicationDomain.getDefinition("mc_fh") as Class;
               _loc3_ = new _loc4_();
               addChild(_loc3_);
               facade.registerMediator(new ResurrectionInLegBossMediator(_loc3_));
               _loc2_ = new Shape();
               _loc2_.graphics.beginFill(0,0);
               _loc2_.graphics.drawRect(0,0,1,1);
               _loc2_.width = 1200;
               _loc2_.height = 600;
               _loc2_.x = -_loc2_.width / 2;
               _loc2_.y = -_loc2_.height / 2;
               _loc3_.addChildAt(_loc2_,0);
               _loc3_.x = 940 / 2;
               _loc3_.y = 590 / 2;
            }
         }
      }
   }
}

