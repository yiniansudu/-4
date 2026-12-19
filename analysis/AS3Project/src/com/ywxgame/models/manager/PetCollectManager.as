package com.ywxgame.models.manager
{
   import com.game.utils.Singleton;
   import models.managers.EveryWeekManager;
   import models.vo.module.PetCollectVo;
   import modules.utils.Unify;
   
   public class PetCollectManager extends Singleton
   {
      
      private var petPropSelect:Object;
      
      private var petCollectServer:Object;
      
      private var _helpVo:PetCollectVo;
      
      public function PetCollectManager()
      {
         super();
      }
      
      public static function getIns() : PetCollectManager
      {
         return Singleton.getIns(PetCollectManager);
      }
      
      public function init() : void
      {
         petPropSelect = {};
      }
      
      public function initData(param1:Object) : void
      {
         petCollectServer = param1.petCollect;
      }
      
      public function get helpVo() : PetCollectVo
      {
         if(!_helpVo)
         {
            _helpVo = Unify.vo(1,"PetCollect.xml");
         }
         return _helpVo;
      }
      
      public function getCdTicket(param1:*) : int
      {
         var _loc5_:int = 0;
         var _loc4_:Object = PetCollectManager.getIns().getPetPropServer(param1);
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
         if(!petPropSelect[param1])
         {
            petPropSelect[param1] = {"index":param1};
         }
      }
      
      public function removeIndex(param1:int) : void
      {
         if(petPropSelect[param1])
         {
            delete petPropSelect[param1];
         }
      }
      
      public function addPet(param1:int, param2:Object) : void
      {
         petPropSelect[param1]["pet"] = param2;
      }
      
      public function addProp(param1:int, param2:Object) : void
      {
         petPropSelect[param1]["prop"] = param2;
      }
      
      public function getPetProp(param1:int) : Object
      {
         return petPropSelect[param1];
      }
      
      public function getPetPropServer(param1:int) : Object
      {
         if(petCollectServer)
         {
            return petCollectServer.slots[param1];
         }
         return null;
      }
      
      public function hasSelectPetByIndex(param1:int) : Boolean
      {
         var _loc2_:Object = getPetProp(param1);
         if(_loc2_ && _loc2_.pet)
         {
            return true;
         }
         return false;
      }
      
      public function checkPetIsCollect(param1:Object) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(petCollectServer && petCollectServer.slots)
         {
            _loc3_ = int(petCollectServer.slots.length);
            for(var _loc4_:String in petCollectServer.slots)
            {
               _loc2_ = petCollectServer.slots[_loc4_];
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
         var _loc2_:Object = getPetProp(param1);
         if(!_loc2_.pet)
         {
            Unify.alert(0,"未选择宠物");
            return false;
         }
         if(!_loc2_.prop)
         {
            Unify.alert(0,"未选择材料");
            return false;
         }
         if(_loc2_.prop.level > _loc2_.pet.level)
         {
            Unify.alert(0,"宠物等级不足");
            return false;
         }
         return true;
      }
      
      public function get everyNumber() : int
      {
         var _loc1_:int = helpVo.dayMax;
         var _loc2_:int = EveryWeekManager.getIns().petCollect;
         return _loc1_ - _loc2_;
      }
   }
}

