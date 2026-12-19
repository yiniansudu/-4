package com.ywxgame.models.manager
{
   import com.game.utils.Singleton;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import modules.utils.Unify;
   
   public class RechargeManager extends Singleton
   {
      
      private var _rechargeActivitys:Array;
      
      private var _id1s:Array = [];
      
      private var _selectReward:Object;
      
      private var rAVos:Array;
      
      public var rechargeActivity:Object;
      
      public var activityRechargeGem:Object;
      
      public function RechargeManager()
      {
         super();
      }
      
      public static function getIns() : RechargeManager
      {
         return Singleton.getIns(RechargeManager);
      }
      
      public function get rechargeActivitys() : Array
      {
         if(!_rechargeActivitys)
         {
            _rechargeActivitys = Unify.vos("RechargeActivity.xml");
         }
         return _rechargeActivitys;
      }
      
      public function getRechargeActivitysByType() : Array
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(!rAVos)
         {
            rAVos = [];
            _loc1_ = rechargeActivitys;
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc3_];
               if(_loc2_.activeId == CommonConfig.rechargeClient)
               {
                  rAVos.push(_loc2_);
               }
               _loc3_++;
            }
         }
         return rAVos;
      }
      
      public function showTip1() : Array
      {
         var _loc12_:int = 0;
         var _loc11_:Object = null;
         var _loc1_:int = 0;
         var _loc3_:Object = null;
         var _loc10_:String = "";
         var _loc8_:Array = getRechargeActivitysByType();
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = int(_loc8_.length);
         var _loc2_:int = 0;
         _id1s = [];
         _loc12_ = 0;
         while(_loc12_ < _loc7_)
         {
            _loc11_ = _loc8_[_loc12_];
            if(_loc11_.activeId == CommonConfig.rechargeClient)
            {
               _loc1_ = int(_loc11_.id);
               _loc2_++;
               for(var _loc9_ in rechargeActivity)
               {
                  _loc3_ = rechargeActivity[_loc9_];
                  if(_loc3_.id == _loc1_)
                  {
                     if(_loc3_.status >= 1)
                     {
                        _loc4_++;
                        if(_loc3_.status == 1)
                        {
                           _id1s.push(_loc3_._id);
                        }
                        else if(_loc3_.status == 2)
                        {
                           _loc5_++;
                        }
                     }
                  }
               }
            }
            _loc12_++;
         }
         _loc10_ = Unify.tip(317,[_loc4_]);
         var _loc6_:String = Unify.tip(322,[_loc4_ - _loc5_]);
         return [_loc10_,_loc6_];
      }
      
      public function get id1s() : Array
      {
         return _id1s;
      }
      
      public function get gem1() : Number
      {
         return Number(activityRechargeGem[CommonConfig.rechargeClient]) || 0;
      }
      
      public function set selectReward(param1:Object) : void
      {
         _selectReward = param1;
      }
      
      public function pushSelectReward(param1:Object) : void
      {
         if(_selectReward)
         {
            _selectReward[Unify.rid] = param1;
         }
      }
      
      public function getSelectRewardId(param1:int) : Object
      {
         var _loc3_:Object = null;
         var _loc5_:RewardVo = null;
         var _loc2_:Number = -1;
         var _loc4_:Number = 1;
         if(_selectReward)
         {
            _loc3_ = _selectReward[Unify.rid];
            if(_loc3_)
            {
               _loc5_ = ItemVoManager.getIns().getRewardById(_loc3_[param1]);
               if(_loc5_)
               {
                  _loc2_ = Number(_loc5_.itemIds[0]);
                  _loc4_ = Number(_loc5_.nums[0]);
               }
            }
         }
         return {
            "id":_loc2_,
            "num":_loc4_
         };
      }
   }
}

