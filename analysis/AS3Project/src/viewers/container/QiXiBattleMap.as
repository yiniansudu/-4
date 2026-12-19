package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class QiXiBattleMap extends BattleMap
   {
      
      private var _boss:MonsterEntity;
      
      private var _npc:MonsterEntity;
      
      public function QiXiBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
      }
      
      override public function goInNextScreen() : void
      {
         super.goInNextScreen();
         GameFrame.juggler.delayCall(showNpc,2000);
      }
      
      private function showNpc() : void
      {
         var _loc4_:String = null;
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourcesByID(_npc.userVo.configVo.resourcesId);
         _loc4_ = _loc3_.getManNormalURL();
         var _loc2_:Class = AssetManager.getIns().getClass(_loc4_,"mc_idle");
         var _loc1_:MovieClip = new _loc2_();
         _npc.display.visible = false;
         _loc1_.x = _npc.display.x;
         _loc1_.y = _npc.display.y;
         _npc.display.parent.addChild(_loc1_);
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         if(param1.boss == 1)
         {
            _boss = _loc7_;
            _boss.setLayerIndex(20);
         }
         if(param1.type == "npc")
         {
            _npc = _loc7_;
         }
         _loc7_.addHatred(UserModelManager.getIns().playerUserVo1.entitieId,1);
         return _loc7_;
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

