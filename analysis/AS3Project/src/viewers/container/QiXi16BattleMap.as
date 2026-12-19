package viewers.container
{
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class QiXi16BattleMap extends BattleMap
   {
      
      private var _npc:MonsterEntity;
      
      public function QiXi16BattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         super.onMapComplete(param1);
         _loc3_ = 0;
         while(_loc3_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc3_];
            if(_loc2_.name == "bg19A")
            {
               _loc2_.visible = false;
            }
            _loc3_++;
         }
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5,param6);
         if(_loc7_ && _loc7_.manConfigVo.id == 3476)
         {
            _npc = _loc7_;
         }
         return _loc7_;
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
         var _loc1_:TMXLayer = getBgByName("bg19");
         _loc1_.visible = false;
         getBgByName("bg19A").visible = true;
         if(_npc)
         {
            _npc.goToDie();
            _npc = null;
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         if(!_map)
         {
            return null;
         }
         if(!map.layers)
         {
            return null;
         }
         _loc3_ = 0;
         while(_loc3_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc3_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
   }
}

