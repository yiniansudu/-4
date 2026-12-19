package controllers.battle
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.UserModelManager;
   import models.vo.HorseConfigVO;
   import modules.horse.model.HorseModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.component.AnimationMovieclip;
   import viewers.container.BattleMap;
   
   public class CatchHorseCompleteCmd extends UICommnd
   {
      
      public function CatchHorseCompleteCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc7_:HorseConfigVO = null;
         var _loc4_:Class = null;
         var _loc6_:AnimationMovieclip = null;
         var _loc5_:int = 0;
         super.execute(param1);
         var _loc3_:Object = param1.getBody();
         if(_loc3_.hasOwnProperty("horse"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().horseListVo.addHorseInfo(_loc3_.horse);
            _loc2_ = int(_loc3_.horse.id);
            _loc7_ = HorseModelManager.getIns().getHorseVoById(_loc2_);
            _loc4_ = AssetManager.getIns().getClass("mission","bzcg");
            _loc6_ = new AnimationMovieclip(_loc4_,false);
            _loc6_.x = 940 / 2;
            _loc6_.y = 590 / 2;
            addChild(_loc6_);
            BattleMap.Ins.completeCatch(_loc3_.cType,1);
            if(_loc3_.hasOwnProperty("itemId"))
            {
               _loc5_ = int(_loc3_.itemId);
               UserModelManager.getIns().getCurretPlayerInfo().removeBagItemById(_loc5_,1);
            }
         }
         else
         {
            CreateComponent.createAutoWarnBar(_loc3_.error,3);
            BattleMap.Ins.completeCatch(_loc3_.cType,0);
         }
      }
   }
}

