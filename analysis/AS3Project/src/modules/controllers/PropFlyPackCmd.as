package modules.controllers
{
   import com.game.utils.Vector2D;
   import controllers.UICommnd;
   import flash.geom.Point;
   import models.GameData;
   import models.vo.DropVO;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.entitys.others.FlyItemEntity;
   
   public class PropFlyPackCmd extends UICommnd
   {
      
      public function PropFlyPackCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Point = null;
         "CMD_PROP_FLY_PACK";
         var _loc4_:Object = param1.getBody();
         var _loc6_:FlyItemEntity = new FlyItemEntity();
         var _loc3_:DropVO = new DropVO();
         _loc3_.id = _loc4_.id;
         if(GameData.playerIsInTown)
         {
            _loc5_ = getToolLayer().getBagPos();
         }
         else
         {
            _loc5_ = getBottomLayer().getBagPos();
         }
         var _loc2_:Point = _loc4_.pos;
         _loc6_.drop(_loc3_);
         _loc6_.position = new Vector2D(_loc2_.x,_loc2_.y);
         getTopLayer().fly(_loc6_,_loc5_);
      }
   }
}

