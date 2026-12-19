package models.managers
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.vo.BuffSceneConfigVo;
   import models.vo.LevelDropVo;
   import models.vo.module.ItemVoManager;
   
   public class DropModelManager extends Singleton
   {
      
      private var _drops:Object;
      
      private var _level:Dictionary = new Dictionary();
      
      private var _buffs:Array = [];
      
      public function DropModelManager()
      {
         super();
      }
      
      public static function getIns() : DropModelManager
      {
         return Singleton.getIns(DropModelManager);
      }
      
      public function setDrop(param1:Object) : void
      {
         _drops = param1;
      }
      
      public function init() : void
      {
         for(var _loc1_:String in _level)
         {
            _level[_loc1_] = null;
            delete _level[_loc1_];
         }
         _level;
      }
      
      public function getLevel(param1:Object) : LevelDropVo
      {
         var _loc2_:Object = null;
         var _loc4_:BuffSceneConfigVo = null;
         var _loc5_:int = 0;
         if(!_level[param1.id])
         {
            _level[param1.id] = new LevelDropVo(param1);
            _level[param1.id].data = _drops;
         }
         _buffs = [];
         for each(var _loc3_:Object in param1.buffs)
         {
            _buffs.push(_loc3_);
         }
         LevelDropVo(_level[param1.id]).dropProbability = 0;
         LevelDropVo(_level[param1.id]).dropExpbability = 0;
         LevelDropVo(_level[param1.id]).dropSpiritbability = 0;
         _loc5_ = 0;
         while(_loc5_ < _buffs.length)
         {
            _loc2_ = _buffs[_loc5_];
            if(_loc2_.type == 3 || _loc2_.type == 1003 || _loc2_.type == 2003 || _loc2_.type == 3003 || _loc2_.type == 4003 || _loc2_.type == 5003 || _loc2_.type == 6003 || _loc2_.type == 7003 || _loc2_.type == 8003 || _loc2_.type == 9003)
            {
               _loc4_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc2_.buffId);
               LevelDropVo(_level[param1.id]).dropProbability = LevelDropVo(_level[param1.id]).dropProbability + _loc4_.buffEffect;
            }
            else if(_loc2_.type == 4 || _loc2_.type == 1004 || _loc2_.type == 2004 || _loc2_.type == 3004 || _loc2_.type == 4004 || _loc2_.type == 5004 || _loc2_.type == 6004 || _loc2_.type == 7004)
            {
               _loc4_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc2_.buffId);
               LevelDropVo(_level[param1.id]).dropSpiritbability = LevelDropVo(_level[param1.id]).dropSpiritbability + _loc4_.buffEffect;
            }
            else if(_loc2_.type == 7 || _loc2_.type == 1007 || _loc2_.type == 2007 || _loc2_.type == 3007 || _loc2_.type == 5007 || _loc2_.type == 6007)
            {
               _loc4_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc2_.buffId);
               LevelDropVo(_level[param1.id]).dropExpbability = LevelDropVo(_level[param1.id]).dropExpbability + _loc4_.buffEffect;
            }
            _loc5_++;
         }
         SimpleTextLog.getIns().log("dropProbability=" + LevelDropVo(_level[param1.id]).dropProbability + "dropSpiritbability=" + LevelDropVo(_level[param1.id]).dropSpiritbability + "dropExpbability=" + LevelDropVo(_level[param1.id]).dropExpbability);
         return _level[param1.id];
      }
   }
}

