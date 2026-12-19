package modules.achieve.model
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.vo.module.AchievementRewardVo;
   import models.vo.module.AchievementVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class AchieveModelManager extends Singleton
   {
      
      private static var _rewardPoint:int = 0;
      
      private var _contentData:Dictionary = new Dictionary();
      
      private var _achieveData:Dictionary = new Dictionary();
      
      private var _rewardData:Dictionary = new Dictionary();
      
      private var _achievementReward:Object = {};
      
      private var achievementList:Array = [];
      
      private var extraConditions:Object = {};
      
      private var achievementPoint:int = 0;
      
      public var arenaRank:int = 10000;
      
      public function AchieveModelManager()
      {
         super();
      }
      
      public static function getIns() : AchieveModelManager
      {
         return Singleton.getIns(AchieveModelManager);
      }
      
      public static function get rewardPoint() : int
      {
         return _rewardPoint;
      }
      
      public function get point() : int
      {
         return achievementPoint;
      }
      
      public function setData(param1:Object) : void
      {
         if(param1.hasOwnProperty("achievementList"))
         {
            achievementList = param1.achievementList;
         }
         if(param1.hasOwnProperty("extraConditions"))
         {
            extraConditions = param1.extraConditions;
            arenaRank = extraConditions.arenaRank;
            Unify.log("成就竞技场排名arenaRank=" + arenaRank);
         }
         if(param1.hasOwnProperty("achievementPoint"))
         {
            achievementPoint = param1.achievementPoint;
         }
      }
      
      public function initData() : void
      {
         _contentData = new Dictionary();
         _achieveData = new Dictionary();
         _rewardData = new Dictionary();
         achievementList = [];
         extraConditions = {};
         achievementPoint = 0;
         initAchievementVo();
      }
      
      private function initAchievementVo() : void
      {
         var _loc3_:int = 0;
         var _loc2_:AchievementVo = null;
         var _loc1_:Vector.<AchievementVo> = ItemVoManager.getIns().achievementVos;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            _loc2_.isComplete = 0;
            _loc3_++;
         }
      }
      
      public function updateList(param1:Object) : void
      {
         if(param1.hasOwnProperty("achievementPoint"))
         {
            achievementPoint = param1.achievementPoint;
         }
         if(param1.hasOwnProperty("achievementId"))
         {
            achievementList.push({"id":param1.achievementId});
         }
         checkComplete();
      }
      
      private function checkComplete() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < achievementList.length)
         {
            if(_achieveData[achievementList[_loc1_].id])
            {
               _achieveData[achievementList[_loc1_].id].isComplete = 2;
            }
            _loc1_++;
         }
      }
      
      public function getAchievementVoByLabelType(param1:int, param2:int) : AchievementVo
      {
         var _loc5_:int = 0;
         var _loc4_:AchievementVo = null;
         var _loc3_:Vector.<AchievementVo> = ItemVoManager.getIns().achievementVos;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.label == param1 && _loc4_.type == param2)
            {
               return _loc4_;
            }
            _loc5_++;
         }
         return null;
      }
      
      public function getContentDataByLabelType(param1:String) : Vector.<AchievementVo>
      {
         var vo:AchievementVo;
         var vos:Vector.<AchievementVo>;
         var name:String;
         var isPush:Boolean;
         var j:int;
         var num:String = param1;
         var myVos:Vector.<AchievementVo> = new Vector.<AchievementVo>();
         var i:int = 0;
         for(name in _contentData)
         {
            if(num == name)
            {
               vos = _contentData[name];
               i = 0;
               while(i < vos.length)
               {
                  vo = vos[i];
                  if(vo.perAchievementId == -1)
                  {
                     myVos.push(vo);
                  }
                  else
                  {
                     j = 0;
                     while(j < achievementList.length)
                     {
                        if(achievementList[j].id == vo.perAchievementId)
                        {
                           myVos.push(vo);
                        }
                        j = j + 1;
                     }
                  }
                  i = i + 1;
               }
            }
         }
         myVos.sort((function():*
         {
            var onSort:Function;
            return onSort = function(param1:Object, param2:Object):Number
            {
               var _loc4_:Number = Number(param1.isComplete);
               var _loc3_:Number = Number(param2.isComplete);
               if(_loc4_ < _loc3_)
               {
                  return -1;
               }
               if(_loc4_ > _loc3_)
               {
                  return 1;
               }
               if(param1.id < param2.id)
               {
                  return -1;
               }
               if(param1.id > param2.id)
               {
                  return 1;
               }
               return 0;
            };
         })());
         return myVos;
      }
      
      public function initContentData() : void
      {
         var _loc8_:int = 0;
         var _loc7_:AchievementVo = null;
         var _loc1_:String = null;
         var _loc6_:AchievementRewardVo = null;
         _contentData = null;
         _achieveData = null;
         _rewardData = null;
         _contentData = new Dictionary();
         _achieveData = new Dictionary();
         _rewardData = new Dictionary();
         var _loc4_:Vector.<AchievementVo> = ItemVoManager.getIns().achievementVos;
         var _loc3_:int = 1;
         var _loc5_:int = 1;
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc7_ = _loc4_[_loc8_];
            _achieveData[_loc7_.id] = _loc7_;
            if(_loc7_.label != _loc3_)
            {
               _loc3_++;
               _loc5_ = 1;
            }
            if(_loc7_.type != _loc5_)
            {
               _loc5_++;
            }
            _loc1_ = _loc3_ + "" + _loc5_;
            if(_contentData[_loc1_] == null)
            {
               _contentData[_loc1_] = new Vector.<AchievementVo>();
            }
            _contentData[_loc1_].push(_loc7_);
            _loc8_++;
         }
         var _loc2_:Array = ItemVoManager.getIns().achievementRewardVos;
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc6_ = _loc2_[_loc8_];
            _rewardData[_loc6_.id] = _loc6_;
            _loc8_++;
         }
         checkComplete();
      }
      
      public function get xml() : XML
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:AchievementVo = null;
         var _loc1_:String = null;
         var _loc3_:XML = <node label="Root Node">
								<node label="Work Documents" id="1">
							   		<node label="Project.doc" id="11"/>
									<node label="Calendar.doc" id="12"/>
									<node label="Showcase.ppt" id="13"/>
							   		<node label="Statistics.xls" id="14"/>
								</node>
								<node label="Personal Docs" id="2">
									<node label="Taxes for 2006.pdf" id="21"/>
							   		<node label="Investments.xls" id="22"/>
									<node label="Schedule.doc" id="23"/>
								</node>
						  		<node label="Photos" id="3">
									<node label="Coliseum.jpg" id="31"/>
								   	<node label="Vatican.jpg" id="32"/>
								</node>
							</node>;
         var _loc4_:Vector.<AchievementVo> = ItemVoManager.getIns().achievementVos;
         var _loc2_:String = "<node label=\"Root Node\">";
         _loc7_ = 1;
         while(_loc7_ <= 4)
         {
            _loc2_ += "<node label=\"" + _loc7_ + "\" id=\"" + _loc7_ + "\">";
            _loc5_ = 0;
            while(_loc5_ < 20)
            {
               _loc6_ = getAchievementVoByLabelType(_loc7_,_loc5_);
               if(_loc6_ && _loc6_.perAchievementId == -1)
               {
                  _loc1_ = _loc7_ + "" + _loc5_;
                  _loc2_ += "<node label=\"" + _loc6_.name + "\" id=\"" + _loc1_ + "\">";
                  _loc2_ += "</node>";
               }
               _loc5_++;
            }
            _loc2_ += "</node>";
            _loc7_++;
         }
         _loc2_ += "</node>";
         return new XML(_loc2_);
      }
      
      public function getRewardByLabelType(param1:String) : Vector.<AchievementRewardVo>
      {
         var vo:AchievementRewardVo;
         var vos:Vector.<AchievementRewardVo>;
         var s:int;
         var e:int;
         var i:int;
         var num:String = param1;
         var myVos:Vector.<AchievementRewardVo> = new Vector.<AchievementRewardVo>();
         myVos.sort((function():*
         {
            var onSortByArrayParam:Function;
            return onSortByArrayParam = function(param1:Object, param2:Object):Number
            {
               var _loc4_:Number = Number(param1.id);
               var _loc3_:Number = Number(param2.id);
               if(_loc4_ < _loc3_)
               {
                  return -1;
               }
               if(_loc4_ > _loc3_)
               {
                  return 1;
               }
               return 0;
            };
         })());
         s = int("1" + num + "0001");
         e = int("1" + num + "0010");
         i = s;
         while(i <= e)
         {
            vo = _rewardData[i];
            if(vo && vo.isOpen == 1)
            {
               myVos.push(vo);
            }
            i = i + 1;
         }
         return myVos;
      }
      
      public function getRewardPoint(param1:String) : int
      {
         var _loc2_:int = checkRewardPoint(param1);
         _rewardPoint = _loc2_;
         return _loc2_;
      }
      
      public function checkRewardPoint(param1:String) : int
      {
         var _loc5_:int = 0;
         var _loc4_:AchievementVo = null;
         var _loc2_:int = 0;
         var _loc3_:Vector.<AchievementVo> = _contentData[param1];
         if(_loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               if(_loc4_.isComplete == 2)
               {
                  _loc2_ += _loc4_.achievementPoints;
               }
               _loc5_++;
            }
         }
         return _loc2_;
      }
      
      public function setAchievementReward(param1:Object) : void
      {
         _achievementReward = param1;
      }
      
      public function hasAchievementReward(param1:Number) : Boolean
      {
         return _achievementReward[param1];
      }
      
      public function hasAchievement(param1:Number) : Boolean
      {
         var _loc2_:Object = extraConditions.aid || {};
         return _loc2_[param1];
      }
   }
}

