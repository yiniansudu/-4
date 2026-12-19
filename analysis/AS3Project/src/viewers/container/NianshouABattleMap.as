package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   
   public class NianshouABattleMap extends SuoyungeABattleMap
   {
      
      private static const _childMonsterId:int = 3560;
      
      private var _childMonsteTotal:int = 0;
      
      public function NianshouABattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         GameFrame.juggler.delayCall(createChild,20000);
      }
      
      private function createChild() : void
      {
         if(isComplete || isDeleted || _childMonsteTotal >= 6)
         {
            return;
         }
         var _loc2_:Point = new Point(10,500);
         var _loc1_:int = 2;
         if(BattleModelManager.getIns().getRandom() > 0.5)
         {
            _loc2_.x = _levInfo.width - 10;
            _loc1_ = -1;
         }
         send(3560,_loc2_,_loc1_);
         GameFrame.juggler.delayCall(createChild,20000);
      }
      
      private function send(param1:int, param2:Point, param3:int) : void
      {
         var _loc5_:MonsterConfigVO = ManModelManager.getIns().getManById(param1,"monster") as MonsterConfigVO;
         var _loc6_:Vector2D = new Vector2D(param2.x,param2.y);
         var _loc4_:UserVO = UserVO.buildFrom(_loc5_);
         _loc4_.type = "monster";
         _loc4_.charID = _loc5_.id;
         _loc4_.campId = 0;
         _loc4_.configVo = _loc5_.clone();
         ApplicationFacade.getInstance().sendNotification("addMonster",{
            "userVo":_loc4_,
            "pos":_loc6_,
            "birthId":1,
            "scaleX":param3
         });
         _childMonsteTotal = _childMonsteTotal + 1;
      }
   }
}

