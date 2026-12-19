package models.vo.horse
{
   import com.game.utils.VoBasic;
   import models.configs.CommonConfig;
   import modules.horse.model.HorseModelManager;
   
   public class HorseListVo extends VoBasic
   {
      
      public var itemCount:int;
      
      private var _horseInfoVos:Vector.<HorseInfoVo> = new Vector.<HorseInfoVo>();
      
      public function HorseListVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = param1.horses;
         for(var _loc2_:String in _loc4_)
         {
            _loc3_ = _loc4_[_loc2_];
            pushHorseInfoVo(_loc3_);
         }
      }
      
      private function pushHorseInfoVo(param1:Object) : HorseInfoVo
      {
         var _loc8_:Object = null;
         var _loc6_:HorseSkillVo = null;
         var _loc10_:int = 0;
         var _loc2_:HorseInfoVo = null;
         var _loc9_:HorseInfoVo = new HorseInfoVo();
         _loc9_.horseItemVo = new HorseItemVo();
         _loc9_.horseSkillVos = new Vector.<HorseSkillVo>();
         _loc9_.horseItemVo.buildFromObject(param1);
         _loc9_.horseEquipVo = new HorseEquipVo();
         _loc9_.horseEquipVo.horseInfoVo = _loc9_;
         _loc9_.horseEquipVo.buildFromObject(param1.equipments);
         var _loc3_:Object = param1.fightSkills;
         for(var _loc5_:String in _loc3_)
         {
            _loc8_ = _loc3_[_loc5_];
            _loc6_ = new HorseSkillVo();
            _loc6_.buildFromObject(_loc8_);
            _loc9_.horseSkillVos.push(_loc6_);
         }
         var _loc7_:String = _loc9_.horseItemVo.entityId;
         var _loc4_:Boolean = false;
         _loc10_ = 0;
         while(_loc10_ < _horseInfoVos.length)
         {
            _loc2_ = _horseInfoVos[_loc10_];
            if(_loc2_.horseItemVo.entityId == _loc7_)
            {
               _loc4_ = true;
            }
            _loc10_++;
         }
         if(!_loc4_)
         {
            _horseInfoVos.push(_loc9_);
         }
         return _loc9_;
      }
      
      public function sortHandler() : void
      {
         _horseInfoVos.sort((function():*
         {
            var sortHandler1:Function;
            return sortHandler1 = function(param1:HorseInfoVo, param2:HorseInfoVo):*
            {
               if(param2.horseItemVo.status == 0 && param2.horseItemVo.status == param1.horseItemVo.status)
               {
                  return HorseModelManager.getIns().getTotalFight(param2) - HorseModelManager.getIns().getTotalFight(param1);
               }
               return param2.horseItemVo.status - param1.horseItemVo.status;
            };
         })());
      }
      
      public function get horseInfoVos() : Vector.<HorseInfoVo>
      {
         return _horseInfoVos;
      }
      
      public function getHorseInfoVoByEntityId(param1:String) : HorseInfoVo
      {
         var _loc2_:Array = null;
         var _loc3_:HorseInfoVo = null;
         var _loc4_:int = 0;
         if(param1.indexOf(";") > 0)
         {
            _loc2_ = param1.split(";");
            param1 = _loc2_[0];
         }
         _loc4_ = 0;
         while(_loc4_ < _horseInfoVos.length)
         {
            _loc3_ = _horseInfoVos[_loc4_];
            if(_loc3_.horseItemVo.entityId == param1)
            {
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getHorseInfoVoById(param1:int) : HorseInfoVo
      {
         var _loc2_:HorseInfoVo = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _horseInfoVos.length)
         {
            _loc2_ = _horseInfoVos[_loc3_];
            if(_loc2_.horseItemVo.id == param1)
            {
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function resetHorseRest(param1:int) : void
      {
         var _loc2_:HorseInfoVo = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _horseInfoVos.length)
         {
            _loc2_ = _horseInfoVos[_loc3_];
            if(_loc2_.horseItemVo.status == param1)
            {
               _loc2_.horseItemVo.status = 0;
               break;
            }
            _loc3_++;
         }
      }
      
      public function addHorseInfo(param1:Object, param2:String = null) : void
      {
         var _loc4_:HorseInfoVo = removeHorseInfoVoByEntityId(param1.entityId);
         var _loc3_:HorseInfoVo = pushHorseInfoVo(param1);
         if(_loc4_ && _loc3_ && param2 == "syncDrop")
         {
            _loc4_.deleted = true;
            if(_loc4_.horseVo)
            {
               _loc3_.horseVo = _loc4_.horseVo;
               _loc3_.horseVo.hosrseInfo = _loc3_;
            }
            if(_loc4_.horseItemVo.level == _loc3_.horseItemVo.level)
            {
               _loc3_.horseConfigVo.fatigue = _loc4_.horseConfigVo.fatigue;
            }
         }
      }
      
      public function removeHorseInfoVoByEntityId(param1:String) : HorseInfoVo
      {
         var _loc2_:HorseInfoVo = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _horseInfoVos.length)
         {
            _loc2_ = _horseInfoVos[_loc3_];
            if(_loc2_.horseItemVo.entityId == param1)
            {
               _horseInfoVos.splice(_loc3_,1);
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function addFightExp(param1:int) : void
      {
         var _loc2_:HorseInfoVo = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _horseInfoVos.length)
         {
            _loc2_ = _horseInfoVos[_loc3_];
            if(_loc2_.horseItemVo.status != 0)
            {
               if(_loc2_.horseItemVo.level < CommonConfig.levelMax)
               {
                  _loc2_.addExp(param1);
               }
            }
            _loc3_++;
         }
      }
   }
}

