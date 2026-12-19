package controllers.battle
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.UserModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.component.AnimationMovieclip;
   import viewers.container.BattleMap;
   
   public class CatchPetCompleteCmd extends UICommnd
   {
      
      public function CatchPetCompleteCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Class = null;
         var _loc5_:AnimationMovieclip = null;
         var _loc4_:int = 0;
         super.execute(param1);
         var _loc2_:Object = param1.getBody();
         if(_loc2_.hasOwnProperty("pet"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().petListVo.addPetInfo(_loc2_.pet);
            _loc3_ = AssetManager.getIns().getClass("mission","bzcg");
            _loc5_ = new AnimationMovieclip(_loc3_,false);
            _loc5_.x = 940 / 2;
            _loc5_.y = 590 / 2;
            addChild(_loc5_);
            BattleMap.Ins.completeCatch(_loc2_.cType,1);
         }
         else
         {
            CreateComponent.createAutoWarnBar(_loc2_.error,3);
         }
         if(_loc2_.hasOwnProperty("itemId"))
         {
            _loc4_ = int(_loc2_.itemId);
            UserModelManager.getIns().getCurretPlayerInfo().removeBagItemById(_loc4_,1);
         }
      }
   }
}

