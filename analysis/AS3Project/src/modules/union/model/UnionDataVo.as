package modules.union.model
{
   import com.game.utils.VoBasic;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.UnionBossNewVo;
   import modules.utils.Unify;
   
   public class UnionDataVo extends VoBasic
   {
      
      public var announcement:String = "这个盟主很懒，什么都还没有写";
      
      public var exp:int = 0;
      
      public var leaderId:Number = 1001;
      
      public var leaderName:String = "1001";
      
      public var leagueId:String = "71DgtD68";
      
      public var level:int = 1;
      
      public var name:String = "小新盟";
      
      public var numMax:int = 30;
      
      public var userNum:int = 2;
      
      public var viceLeaderIds:Array = [];
      
      public var viceLeaderNames:Array = [];
      
      public var leagueStatus:int;
      
      public var dissolve:int = 0;
      
      public var camp:int = 0;
      
      public var kickNum:int = 0;
      
      public var leagueBossTime:Number = 0;
      
      public var leagueBossUserNum:int = 0;
      
      public var leagueBossStatus:int = 0;
      
      public var recommendNum:Number = -1;
      
      public var inviteNotice:String = "联盟介绍";
      
      public var createTime:Number;
      
      public var everyWeek:Object;
      
      public var week:int;
      
      public var setting:Object = {};
      
      public function UnionDataVo()
      {
         super();
      }
      
      public static function getRemoveMedalId() : int
      {
         var _loc4_:Array = [0,29,26,35,32];
         var _loc3_:Array = [0,28,25,34,31];
         var _loc1_:Array = [0,27,24,33,30];
         var _loc2_:String = UserModelManager.getIns().getCurretPlayerInfo().oldLeaguePost;
         if(_loc2_ == "" || _loc2_ == null || _loc2_.length != 2)
         {
            return 0;
         }
         var _loc5_:int = int(_loc2_.substr(0,1));
         var _loc6_:int = int(_loc2_.substr(1,1));
         if(_loc5_ == 2)
         {
            return _loc4_[_loc6_];
         }
         if(_loc5_ == 1)
         {
            return _loc3_[_loc6_];
         }
         return _loc1_[_loc6_];
      }
      
      public function get campName() : String
      {
         var _loc1_:Array = ["无","青龙","白虎","朱雀","玄武"];
         return _loc1_[camp];
      }
      
      public function getAddMedalId() : int
      {
         var _loc4_:int = 0;
         var _loc3_:Array = [0,29,26,35,32];
         var _loc2_:Array = [0,28,25,34,31];
         var _loc1_:Array = [0,27,24,33,30];
         if(leaderId == GameData.uid)
         {
            return _loc3_[camp];
         }
         _loc4_ = 0;
         while(_loc4_ < viceLeaderIds.length)
         {
            if(viceLeaderIds[_loc4_] == GameData.uid)
            {
               return _loc2_[camp];
            }
            _loc4_++;
         }
         return _loc1_[camp];
      }
      
      public function getDay() : int
      {
         var _loc1_:Number = NaN;
         if(createTime > 0)
         {
            _loc1_ = GameData.time - createTime;
            _loc1_ = _loc1_ < 0 ? 0 : _loc1_ / 86400000;
         }
         else
         {
            _loc1_ = -1;
         }
         return _loc1_;
      }
      
      public function get bossSettings() : Object
      {
         return everyWeek.bossSettings;
      }
      
      public function setUnionBossTime() : void
      {
         var _loc2_:UnionBossNewVo = Unify.vo(1,"UnionBossNew.xml");
         var _loc1_:Date = DateModelManager.getIns().getServeDate();
         _loc1_.setDate(_loc1_.date - _loc1_.day + _loc2_.week);
         _loc1_.setHours(bossSettings.time.hour,0,0,0);
         leagueBossTime = _loc1_.getTime();
      }
   }
}

