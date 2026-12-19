package com.ywxgame.models.manager
{
   import com.game.utils.Singleton;
   import models.managers.EveryWeekManager;
   import models.vo.module.PetCollectVo;
   import modules.utils.Unify;
   
   public class HorseCollectManager extends Singleton
   {
      
      private var horsePropSelect:Object;
      
      private var horseCollectServer:Object;
      
      private var _helpVo:PetCollectVo;
      
      public function HorseCollectManager()
      {
         super();
      }
      
      public static function getIns() : HorseCollectManager
      {
         return Singleton.getIns(HorseCollectManager);
      }
      
      public function init() : void
      {
         horsePropSelect = {};
      }
      
      public function initData(param1:Object) : void
      {
         horseCollectServer = param1.horseCollect;
      }
      
      public function get helpVo() : PetCollectVo
      {
         if(!_helpVo)
         {
            _helpVo = Unify.vo(2,"PetCollect.xml");
         }
         return _helpVo;
      }
      
      public function getCdTicket(param1:*) : int
      {
         var _loc5_:int = 0;
         var _loc4_:Object = getHorsePropServer(param1);
         var _loc3_:Object = _loc4_.data;
         var _loc2_:Number = Math.ceil(_loc4_.cdTime / 60 / helpVo.everyMinutes);
         return int(_loc2_ * helpVo.reducePointTicket);
      }
      
      public function get props() : Array
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc1_:String = null;
         var _loc2_:Array = [];
         _loc4_ = 1;
         while(_loc4_ <= 8)
         {
            _loc3_ = "item" + _loc4_;
            if(helpVo[_loc3_])
            {
               _loc1_ = helpVo[_loc3_];
               if(_loc1_ != "-1")
               {
                  _loc2_.push(JSON.parse(_loc1_));
               }
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function addIndex(param1:int) : void
      {
         if(!horsePropSelect[param1])
         {
            horsePropSelect[param1] = {"index":param1};
         }
      }
      
      public function removeIndex(param1:int) : void
      {
         if(horsePropSelect[param1])
         {
            delete horsePropSelect[param1];
         }
      }
      
      public function addhorse(param1:int, param2:Object) : void
      {
         horsePropSelect[param1]["horse"] = param2;
      }
      
      public function addProp(param1:int, param2:Object) : void
      {
         horsePropSelect[param1]["prop"] = param2;
      }
      
      public function getHorseProp(param1:int) : Object
      {
         return horsePropSelect[param1];
      }
      
      public function getHorsePropServer(param1:int) : Object
      {
         if(horseCollectServer)
         {
            return horseCollectServer.slots[param1];
         }
         return null;
      }
      
      public function hasSelecthorseByIndex(param1:int) : Boolean
      {
         var _loc2_:Object = getHorseProp(param1);
         if(_loc2_ && _loc2_.horse)
         {
            return true;
         }
         return false;
      }
      
      public function checkHorseIsCollect(param1:Object) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(horseCollectServer && horseCollectServer.slots)
         {
            _loc3_ = int(horseCollectServer.slots.length);
            for(var _loc4_:String in horseCollectServer.slots)
            {
               _loc2_ = horseCollectServer.slots[_loc4_];
               if(_loc2_ && _loc2_.entityId == param1.entityId)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function checkIsCollect(param1:int) : Boolean
      {
         var _loc2_:Object = getHorseProp(param1);
         if(!_loc2_.horse)
         {
            Unify.alert(0,"未选择坐骑");
            return false;
         }
         if(!_loc2_.prop)
         {
            Unify.alert(0,"未选择材料");
            return false;
         }
         if(_loc2_.prop.level > _loc2_.horse.level)
         {
            Unify.alert(0,"宠物等级不足");
            return false;
         }
         return true;
      }
      
      public function get everyNumber() : int
      {
         var _loc1_:int = helpVo.dayMax;
         var _loc2_:int = EveryWeekManager.getIns().horseCollect;
         return _loc1_ - _loc2_;
      }
   }
}

