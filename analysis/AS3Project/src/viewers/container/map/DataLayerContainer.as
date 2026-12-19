package viewers.container.map
{
   import com.game.engine.tile.utils.TMXLayer;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.vo.NpcConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.NpcEntity;
   import viewers.entitys.others.LandEntity;
   
   public class DataLayerContainer extends TMXLayer
   {
      
      public function DataLayerContainer()
      {
         super();
      }
      
      override protected function drawTile(param1:int) : DisplayObject
      {
         var _loc7_:NpcEntity = null;
         var _loc4_:* = null;
         var _loc6_:Object = getNpc(param1);
         var _loc2_:int = int(_loc6_.npcId);
         if(_loc6_.hasOwnProperty("classType"))
         {
            if(_loc6_.classType != "LandEntity")
            {
               return new Sprite();
            }
            _loc7_ = new LandEntity();
         }
         else
         {
            _loc7_ = new NpcEntity();
         }
         var _loc3_:UserVO = new UserVO();
         var _loc5_:NpcConfigVO = ManModelManager.getIns().getNPCById(_loc2_);
         _loc3_.buildFromObject(_loc5_.cloneToObject());
         _loc3_.charID = _loc2_;
         _loc3_.type = "npc";
         BattleModelManager.getIns().addEntity(_loc7_,0);
         _loc3_.configVo = _loc5_;
         _loc7_.buildFromVO(_loc3_,_loc3_.configVo);
         _loc7_.draw();
         if(_loc6_.ID)
         {
            _loc7_.Id = _loc6_.ID;
         }
         return _loc7_.display;
      }
      
      private function getNpc(param1:int) : Object
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < tilesets.length)
         {
            _loc2_ = 0;
            while(_loc2_ < tilesets[_loc3_].tiles.length)
            {
               if(tilesets[_loc3_].tiles[_loc2_].id == param1 - 1)
               {
                  return tilesets[_loc3_].tiles[_loc2_].properties;
               }
               _loc2_++;
            }
            _loc3_++;
         }
         return null;
      }
   }
}

