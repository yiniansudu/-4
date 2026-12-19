package modules.union.model
{
   import com.game.utils.Singleton;
   import models.vo.LandInfoVO;
   import models.vo.module.UnionDevoteVo;
   import models.vo.module.UnionFunctionVo;
   import models.vo.module.UnionVo;
   
   public class UnionModelManager extends Singleton
   {
      
      private var _unionVos:Vector.<UnionVo>;
      
      private var _unionDevoteVos:Vector.<UnionDevoteVo>;
      
      private var _unionFunctionVos:Vector.<UnionFunctionVo>;
      
      public var unionId:String;
      
      public var unionPost:int = 0;
      
      private var _unionData:UnionDataVo = new UnionDataVo();
      
      private var _personData:UnionPersonVo;
      
      public var unionList:Array = [];
      
      public var currentUnionVo:UnionVo;
      
      public var unionMemberData:Array = [];
      
      private var _myUnionRank:String = "无";
      
      private var _landInfo:LandInfoVO;
      
      public function UnionModelManager()
      {
         super();
      }
      
      public static function getIns() : UnionModelManager
      {
         return Singleton.getIns(UnionModelManager);
      }
      
      public function get landInfo() : LandInfoVO
      {
         return _landInfo;
      }
      
      public function getCurrentPageVector(param1:Vector.<Object>, param2:int, param3:int) : Vector.<Object>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<Object> = new Vector.<Object>();
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc4_ = _loc5_ + param3 * param2;
            if(_loc4_ < param1.length)
            {
               _loc6_.push(param1[_loc4_]);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public function getCurrentPageArray(param1:Array, param2:int, param3:int) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc4_ = _loc5_ + param3 * param2;
            if(_loc4_ < param1.length)
            {
               _loc6_.push(param1[_loc4_]);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public function get unionVos() : Vector.<UnionVo>
      {
         return _unionVos;
      }
      
      public function set unionVos(param1:Vector.<UnionVo>) : void
      {
         _unionVos = param1;
      }
      
      public function getUnionVoById(param1:int) : UnionVo
      {
         var _loc3_:UnionVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _unionVos.length)
         {
            _loc3_ = _unionVos[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getUnionDevoteVoById(param1:int) : UnionDevoteVo
      {
         var _loc3_:UnionDevoteVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _unionDevoteVos.length)
         {
            _loc3_ = _unionDevoteVos[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getUnionFunctionVoById(param1:int) : UnionFunctionVo
      {
         var _loc3_:UnionFunctionVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _unionFunctionVos.length)
         {
            _loc3_ = _unionFunctionVos[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function get unionDevoteVos() : Vector.<UnionDevoteVo>
      {
         return _unionDevoteVos;
      }
      
      public function set unionDevoteVos(param1:Vector.<UnionDevoteVo>) : void
      {
         _unionDevoteVos = param1;
      }
      
      public function get unionFunctionVos() : Vector.<UnionFunctionVo>
      {
         return _unionFunctionVos;
      }
      
      public function set unionFunctionVos(param1:Vector.<UnionFunctionVo>) : void
      {
         _unionFunctionVos = param1;
      }
      
      public function get unionData() : UnionDataVo
      {
         return _unionData;
      }
      
      public function get unionConfigVo() : UnionVo
      {
         return getUnionVoById(unionData.level);
      }
      
      public function setUnionData(param1:Object) : void
      {
         if(param1 == null)
         {
            _unionData = null;
            return;
         }
         _unionData = new UnionDataVo();
         _unionData.buildFromObject(param1);
         currentUnionVo = getUnionVoById(_unionData.level);
      }
      
      public function setLandInfo(param1:Object, param2:Number) : void
      {
         _landInfo = new LandInfoVO(param1.plantLandNum,param1.landInfo,param2,param1.lock);
      }
      
      public function get personData() : UnionPersonVo
      {
         return _personData;
      }
      
      public function setPersonData(param1:Object) : void
      {
         _personData = new UnionPersonVo();
         _personData.buildFromObject(param1);
      }
      
      public function updateUnionData(param1:Object) : void
      {
         personData.totalContribution = param1.totalContribution;
         unionData.exp = param1.unionExp;
         if(param1.level != unionData.level)
         {
            currentUnionVo = getUnionVoById(param1.level);
            unionData.numMax = currentUnionVo.numMax;
         }
         unionData.level = param1.level;
         if(param1.type == 1)
         {
            personData.devoteSpiritNum++;
         }
         else if(param1.type == 3)
         {
            personData.devoteGemNum++;
         }
         if(param1.hasOwnProperty("leagueEveryWeek"))
         {
            unionData.everyWeek = param1.leagueEveryWeek;
         }
         if(param1.hasOwnProperty("userEveryWeek"))
         {
            personData.everyWeek = param1.userEveryWeek;
         }
      }
      
      public function getCampName(param1:int) : String
      {
         var _loc2_:Array = ["无","青龙","白虎","朱雀","玄武"];
         return _loc2_[param1];
      }
      
      public function get myUnionRank() : String
      {
         return _myUnionRank;
      }
      
      public function set myUnionRank(param1:String) : void
      {
         if(param1 == "0" || param1 == null)
         {
            param1 = "无";
         }
         _myUnionRank = param1;
      }
      
      public function memberRank(param1:Array) : void
      {
         var obj:Object;
         var datas:Array = param1;
         var array:Array = [];
         var i:int = 0;
         while(i < datas.length)
         {
            obj = datas[i];
            if(obj.leaguePost > 0)
            {
               if(obj.leaguePost == 1)
               {
                  obj.num = 2;
               }
               else if(obj.leaguePost == 2)
               {
                  obj.num = 1;
               }
               else
               {
                  obj.num = obj.leaguePost;
               }
               array.push(obj);
               datas.splice(i--,1);
            }
            i = i + 1;
         }
         array.sort((function():*
         {
            var onSort:Function;
            return onSort = function(param1:Object, param2:Object):Number
            {
               var _loc6_:Number = Number(param1.num);
               var _loc5_:Number = Number(param2.num);
               var _loc3_:Number = Number(param1.atkPoint);
               var _loc4_:Number = Number(param2.atkPoint);
               if(_loc6_ < _loc5_)
               {
                  return 1;
               }
               if(_loc6_ > _loc5_)
               {
                  return -1;
               }
               if(_loc3_ < _loc4_)
               {
                  return -1;
               }
               if(_loc3_ > _loc4_)
               {
                  return 1;
               }
               return 0;
            };
         })());
         i = 0;
         while(i < array.length)
         {
            datas.unshift(array[i]);
            i = i + 1;
         }
      }
      
      public function get unionPower() : Boolean
      {
         if(unionPost == 1 || unionPost == 2)
         {
            return true;
         }
         return false;
      }
      
      public function get isOwner() : Boolean
      {
         return unionPost == 2;
      }
      
      public function onSortByLevel(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.level);
         var _loc3_:Number = Number(param2.level);
         if(_loc4_ < _loc3_)
         {
            return 1;
         }
         if(_loc4_ > _loc3_)
         {
            return -1;
         }
         return 0;
      }
      
      public function onSortByAtkPoint(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.atkPoint);
         var _loc3_:Number = Number(param2.atkPoint);
         if(_loc4_ < _loc3_)
         {
            return 1;
         }
         if(_loc4_ > _loc3_)
         {
            return -1;
         }
         return 0;
      }
      
      public function onSortByWeekPoint(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.weekContribution);
         var _loc3_:Number = Number(param2.weekContribution);
         if(_loc4_ < _loc3_)
         {
            return 1;
         }
         if(_loc4_ > _loc3_)
         {
            return -1;
         }
         return 0;
      }
      
      public function onSortByTotalPoint(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.historyContribution);
         var _loc3_:Number = Number(param2.historyContribution);
         if(_loc4_ < _loc3_)
         {
            return 1;
         }
         if(_loc4_ > _loc3_)
         {
            return -1;
         }
         return 0;
      }
      
      public function onSortByLeave(param1:Object, param2:Object) : Number
      {
         var _loc4_:Number = Number(param1.lastLoginTime);
         var _loc3_:Number = Number(param2.lastLoginTime);
         if(_loc4_ < _loc3_)
         {
            return 1;
         }
         if(_loc4_ > _loc3_)
         {
            return -1;
         }
         return 0;
      }
      
      public function checkUnionHasUid(param1:Number) : Boolean
      {
         return false;
      }
   }
}

