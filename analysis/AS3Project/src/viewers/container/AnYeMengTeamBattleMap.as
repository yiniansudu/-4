package viewers.container
{
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.BattleItemEntity;
   
   public class AnYeMengTeamBattleMap extends TeamBattleMap
   {
      
      private var _boss:MonsterEntity;
      
      public function AnYeMengTeamBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         getBgByName("bg12").visible = false;
         getBgByName("bg12A").visible = false;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         if(_light && this._night && this._night.alpha >= 1)
         {
            this.mask = _light;
         }
         else if(_light && !this._night)
         {
            this.mask = null;
         }
         else
         {
            this.mask = null;
         }
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5,param6);
         if(_loc7_ && _loc7_.manConfigVo is MonsterConfigVO && MonsterConfigVO(_loc7_.manConfigVo) && MonsterConfigVO(_loc7_.manConfigVo).boss == 1)
         {
            _boss = _loc7_;
         }
         return _loc7_;
      }
      
      override public function onMonsterDead(param1:RoleConfigVO, param2:String, param3:UserVO, param4:ManEntity = null) : void
      {
         super.onMonsterDead(param1,param2,param3);
         if(_boss && param1.id == _boss.manConfigVo.id)
         {
            getBgByName("bg12").visible = true;
            getBgByName("bg12A").visible = true;
            getBgByName("bg11").visible = false;
         }
      }
      
      override public function goInNextScreen() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BattleItemEntity = null;
         super.goInNextScreen();
         var _loc3_:Vector.<Entity> = BattleModelManager.getIns().entitys.concat();
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc2_] as BattleItemEntity;
            if(_loc1_)
            {
               if(_loc1_.properties.properties.hasOwnProperty("deleteAtscreen"))
               {
                  if(_loc1_.properties.properties.deleteAtscreen == _nowScreen)
                  {
                     _loc1_.close();
                  }
               }
            }
            _loc2_++;
         }
         _loc3_.length = 0;
         _loc3_ = null;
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

