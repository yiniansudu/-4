package modules.activity.model
{
   import com.game.utils.Singleton;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.DungeonDifficultyVo;
   import models.vo.module.GroupVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.module.RewardVo;
   import modules.dailyTask.model.DailyTaskManager;
   import modules.mall.model.MallModelManager;
   import modules.utils.Unify;
   import platforms.Platrom870;
   
   public class ActivityModelManager extends Singleton
   {
      
      public function ActivityModelManager()
      {
         super();
      }
      
      public static function getIns() : ActivityModelManager
      {
         return Singleton.getIns(ActivityModelManager);
      }
      
      public function getActivityVos() : Vector.<ActivityVo>
      {
         var _loc1_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Vector.<ActivityVo> = ItemVoManager.getIns().activityVos;
         var _loc2_:Vector.<ActivityVo> = new Vector.<ActivityVo>();
         for each(var _loc5_:ActivityVo in _loc4_)
         {
            if(Unify.checkRoleType(_loc5_))
            {
               if(Unify.isTimeWithin(_loc5_.shelfTime,_loc5_.underTime) && isShowActivity(_loc5_.type) && !shouldHideActivity(_loc5_))
               {
                  if(_loc5_.creatArchiveTime == "0")
                  {
                     _loc2_.push(_loc5_);
                  }
                  else
                  {
                     _loc1_ = DateModelManager.getIns().getTimeNumByTimeStr(_loc5_.creatArchiveTime);
                     _loc3_ = Unify.currPlayer.createTime;
                     if(_loc3_ >= _loc1_)
                     {
                        _loc2_.push(_loc5_);
                     }
                  }
               }
            }
         }
         return _loc2_;
      }

      private function shouldHideActivity(param1:ActivityVo) : Boolean
      {
         var name:String = param1.name ? param1.name.toLowerCase() : "";
         var isPackage:Boolean = name.indexOf("礼包") >= 0 || name.indexOf("养成") >= 0 || name.indexOf("成长") >= 0;
         if((name.indexOf("游戏盒") >= 0 && name.indexOf("签到") >= 0)
            || name.indexOf("累计充值") >= 0 || name.indexOf("累充") >= 0
            || (isPackage && (name.indexOf("宠物") >= 0 || name.indexOf("坐骑") >= 0)))
         {
            return true;
         }
         var rewardItems:Array = [];
         appendConfiguredItems(rewardItems,param1.itemId);
         appendConfiguredItems(rewardItems,String(param1.propId));
         var hasNonItemReward:Boolean = param1.ticket > 0;
         if(param1.rewardId > 0)
         {
            var reward:RewardVo = ItemVoManager.getIns().getRewardById(param1.rewardId);
            if(reward)
            {
               var rewardIndex:int = 0;
               while(rewardIndex < reward.itemIds.length)
               {
                  appendConfiguredItems(rewardItems,String(reward.itemIds[rewardIndex]));
                  rewardIndex++;
               }
               hasNonItemReward = reward.spirit > 0 || reward.pointTicket > 0 || reward.exp > 0
                  || reward.jjcMoney > 0 || reward.petjjcMoney > 0 || reward.fishProgress > 0
                  || reward.progress > 0 || reward.returnScore > 0 || reward.baoQuan > 0 || hasNonItemReward;
            }
            else
            {
               hasNonItemReward = true;
            }
         }
         var hasBuff:Boolean = hasConfiguredValue(param1.buffSceneId);
         if(hasBuff && rewardItems.length == 0 && !hasNonItemReward)
         {
            return true;
         }
         if(rewardItems.length == 0 || hasNonItemReward)
         {
            return false;
         }
         var itemIndex:int = 0;
         while(itemIndex < rewardItems.length)
         {
            var mallItem:MallVo = MallModelManager.getIns().getMallVoByItemId(int(rewardItems[itemIndex]));
            if(!mallItem || !MallModelManager.getIns().checkMallVo(mallItem))
            {
               return false;
            }
            itemIndex++;
         }
         return true;
      }

      private function appendConfiguredItems(param1:Array, param2:String) : void
      {
         if(!param2 || param2 == "-1" || param2 == "0")
         {
            return;
         }
         var ids:Array = param2.split(";");
         var index:int = 0;
         while(index < ids.length)
         {
            var itemId:int = int(ids[index]);
            if(itemId > 0 && param1.indexOf(itemId) < 0)
            {
               param1.push(itemId);
            }
            index++;
         }
      }

      private function hasConfiguredValue(param1:String) : Boolean
      {
         return param1 != null && param1 != "" && param1 != "-1" && param1 != "0";
      }
      
      public function isShowActivity(param1:int) : Boolean
      {
         switch(param1)
         {
            case 0:
            case 1:
            case 2:
            case 3:
            case 6:
            case 7:
            case 8:
            case 10:
            case 11:
            case 15:
            case 16:
            case 18:
            case 19:
               break;
            default:
               if(param1 == 21)
               {
                  return !Platrom870.getIns().is870;
               }
               return false;
         }
         return true;
      }
      
      public function getHuLuShouVos() : Vector.<ActivityVo>
      {
         var _loc2_:Vector.<ActivityVo> = ItemVoManager.getIns().activityVos;
         var _loc1_:Vector.<ActivityVo> = new Vector.<ActivityVo>();
         for each(var _loc3_:ActivityVo in _loc2_)
         {
            if(_loc3_.type == 5)
            {
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      public function isCanUpgrade(param1:DungeonDifficultyVo, param2:int) : Boolean
      {
         var _loc5_:int = UserModelManager.getIns().getCurretPlayerInfo().p1.level;
         var _loc4_:Array = param1.difficult.split(";");
         var _loc3_:Array = param1.roleLevel.split(";");
         if(param2 > _loc3_.length)
         {
            return false;
         }
         if(_loc5_ >= _loc3_[param2])
         {
            return true;
         }
         return false;
      }
      
      public function checkHasNewActivity() : Boolean
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Array = activityIds;
         var _loc5_:Array = GameData.systemData.readActivityIds();
         if(_loc5_.length == 0)
         {
            return true;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc4_ = int(_loc3_[_loc7_]);
            _loc2_ = false;
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc1_ = int(_loc5_[_loc6_]);
               if(_loc4_ == _loc1_)
               {
                  _loc2_ = true;
                  break;
               }
               _loc6_++;
            }
            if(_loc2_ == false)
            {
               return true;
            }
            _loc7_++;
         }
         return false;
      }
      
      public function checkHasNewGroup() : Boolean
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Array = groupIds;
         var _loc5_:Array = GameData.systemData.readGroupIds();
         if(_loc5_.length == 0)
         {
            return true;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc4_ = int(_loc3_[_loc7_]);
            _loc2_ = false;
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc1_ = int(_loc5_[_loc6_]);
               if(_loc4_ == _loc1_)
               {
                  _loc2_ = true;
                  break;
               }
               _loc6_++;
            }
            if(_loc2_ == false)
            {
               return true;
            }
            _loc7_++;
         }
         return false;
      }
      
      private function get activityIds() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<ActivityVo> = getActivityVos();
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_.push(_loc2_[_loc3_].id);
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function get groupIds() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<GroupVo> = ItemVoManager.getIns().groupVos;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_.push(_loc2_[_loc3_].id);
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function writeActivityIds() : void
      {
         GameData.systemData.writeActivityIds(activityIds);
      }
      
      public function writeGroupIds() : void
      {
         GameData.systemData.writeGroupIds(groupIds);
      }
      
      public function activityIsOpenById(param1:int) : Boolean
      {
         var _loc2_:String = null;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:ActivityVo = ItemVoManager.getIns().getActivityById(param1);
         if(_loc5_)
         {
            _loc2_ = _loc5_.underTime;
            if(param1 == 480)
            {
               _loc4_ = DailyTaskManager.getIns().overTime;
               _loc3_ = DateModelManager.getIns().getTimeNumByTimeStr(_loc5_.underTime);
               if(_loc4_ > _loc3_)
               {
                  _loc2_ = DateModelManager.getIns().getFullDatetimeOther(_loc4_);
               }
            }
            if(!Unify.checkRoleType(_loc5_))
            {
               return false;
            }
            if(Unify.isTimeWithin(_loc5_.shelfTime,_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function activityIsCloseById(param1:int) : Boolean
      {
         if(!RecordNewManager.getIns().activeList)
         {
            return false;
         }
         var _loc3_:ActivityVo = ItemVoManager.getIns().getActivityById(param1);
         var _loc2_:MallVo = MallModelManager.getIns().getMallVoById(Number(_loc3_.childId));
         if(RecordNewManager.getIns().activeList[Unify.rid + "_" + _loc3_.id] == 1)
         {
            if(!_loc2_)
            {
               return true;
            }
            if(MallModelManager.getIns().getNumLimit(_loc2_) == 0)
            {
               return true;
            }
         }
         return false;
      }
   }
}

