package viewers.entitys.prefabs
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import models.managers.BattleModelManager;
   import viewers.entitys.man.MonsterEntity;
   
   public class WCheckMonsterBirth extends WTrigger
   {
      
      private var _hideBgs:Array;
      
      private var _birth:int;
      
      public function WCheckMonsterBirth(param1:ObjectVO)
      {
         super(param1);
         _birth = param1.properties.birth;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Vector.<ICollide> = undefined;
         var _loc5_:int = 0;
         var _loc4_:MonsterEntity = null;
         var _loc6_:Array = null;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         if(!_hideBgs)
         {
            _loc3_ = BattleModelManager.getIns().getCamp2();
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc7_] as MonsterEntity;
               if(_loc4_ && _loc4_.birthId == this._birth)
               {
                  _loc6_ = objvo.properties.hideBgs.split(";");
                  hideBgs(_loc6_);
                  break;
               }
               _loc5_++;
            }
         }
         if(_hideBgs && _hideBgs.length > 0)
         {
            _loc2_ = 0;
            _loc7_ = 0;
            while(_loc7_ < _hideBgs.length)
            {
               _hideBgs[_loc7_][0].alpha -= param1 / 1000 * (1000 / _hideBgs[_loc7_][1]);
               if(_hideBgs[_loc7_][0].alpha <= 0)
               {
                  _loc2_++;
               }
               _loc7_++;
            }
            if(_loc2_ >= _hideBgs.length)
            {
               _hideBgs.length = 0;
               this.destroy();
            }
         }
      }
      
      private function hideBgs(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:TMXLayer = null;
         _hideBgs = [];
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_].split(",");
            _loc2_ = this.getBgByName(_loc3_[0]);
            if(_loc2_)
            {
               _hideBgs.push([_loc2_,_loc3_[1]]);
            }
            _loc4_++;
         }
      }
   }
}

