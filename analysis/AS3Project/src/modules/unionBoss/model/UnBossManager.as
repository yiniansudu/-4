package modules.unionBoss.model
{
   import com.game.utils.Singleton;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.ApplicationFacade;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class UnBossManager extends Singleton
   {
      
      private var _type:String;
      
      public var bossIndex:int = 1;
      
      public function UnBossManager()
      {
         super();
      }
      
      public static function getIns() : UnBossManager
      {
         return Singleton.getIns(UnBossManager);
      }
      
      public function get24Time(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         if(param1 == 0)
         {
            _loc3_ = param2 + 1;
         }
         else
         {
            _loc3_ = param2 + 13;
         }
         return _loc3_;
      }
      
      public function showReward(param1:Object) : void
      {
         var _loc3_:String = TipsManager.white("恭喜你获得:") + "<br>";
         var _loc2_:String = getRewardInfo(param1.rankRewardList);
         if(_loc2_ != "")
         {
            _loc3_ += TipsManager.white("排名奖励:" + _loc2_) + "<br>";
         }
         _loc2_ = getRewardInfo(param1.killRewardList);
         if(_loc2_ != "")
         {
            _loc3_ += TipsManager.white("击败奖励:" + _loc2_) + "<br>";
         }
         _loc2_ = getRewardInfo(param1.hurtRewardList);
         if(_loc2_ != "")
         {
            _loc3_ += TipsManager.white("参与奖励:" + _loc2_);
         }
         CreateComponent.createAutoWarnBar(_loc3_);
      }
      
      public function getRewardInfo(param1:Object) : String
      {
         var _loc9_:UpdateVo = null;
         var _loc8_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:int = 0;
         var _loc6_:Vector.<UpdateVo> = new Vector.<UpdateVo>();
         if(param1["items"] && param1["items"].length)
         {
            _loc8_ = 0;
            while(_loc8_ < param1["items"].length)
            {
               _loc9_ = new UpdateVo();
               _loc9_.itemVo = new ItemVo();
               _loc9_.itemVo.buildFromObject(param1["items"][_loc8_]);
               _loc9_.type = 0;
               _loc6_.push(_loc9_);
               _loc8_++;
            }
         }
         var _loc3_:String = "";
         for each(_loc9_ in _loc6_)
         {
            _loc3_ += ItemVoManager.getIns().getPropName(_loc9_.itemVo.id) + "x" + _loc9_.itemVo.count + ",";
            ApplicationFacade.getInstance().sendNotification("CMD_UPDATE_BACKPACK",_loc9_);
         }
         var _loc2_:String = "";
         if(_loc6_.length > 0)
         {
            _loc3_ = _loc3_.substring(0,_loc3_.length - 1);
            _loc2_ = ",";
         }
         if(param1.hasOwnProperty("totalSpirit"))
         {
            _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().spirit;
            _loc5_ = param1.totalSpirit - _loc4_;
            if(_loc5_ > 0)
            {
               _loc3_ += _loc2_ + _loc5_ + "灵魂,";
               UserModelManager.getIns().totalSpirit = param1.totalSpirit;
            }
         }
         if(param1.hasOwnProperty("rewardDevote"))
         {
            _loc7_ = int(param1.rewardDevote);
            _loc3_ += _loc2_ + _loc7_ + "贡献";
            UnionModelManager.getIns().personData.totalContribution = UnionModelManager.getIns().personData.totalContribution + _loc7_;
         }
         if(_loc6_.length > 0)
         {
            _loc6_.length = 0;
            _loc6_ = null;
         }
         return _loc3_;
      }
      
      public function get type() : String
      {
         return _type;
      }
      
      public function set type(param1:String) : void
      {
         _type = param1;
      }
      
      public function get isNewBoss() : Boolean
      {
         return _type == "new";
      }
      
      public function get bossName() : String
      {
         var _loc1_:Object = Unify.vo(bossIndex,"UnionBossNew.xml");
         return _loc1_.name;
      }
   }
}

