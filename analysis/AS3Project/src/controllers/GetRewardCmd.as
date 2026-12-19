package controllers
{
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.HorseConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.horse.model.HorseModelManager;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GetRewardCmd extends SimpleCommand
   {
      
      public static const TIME_GIFT:String = "timeGift";
      
      public function GetRewardCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc11_:UpdateVo = null;
         var _loc12_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:String = null;
         var _loc21_:HorseConfigVO = null;
         var _loc4_:Number = NaN;
         var _loc18_:int = 0;
         var _loc15_:int = 0;
         var _loc17_:int = 0;
         var _loc8_:int = 0;
         var _loc20_:int = 0;
         var _loc3_:Array = null;
         var _loc9_:String = param1.getType();
         "CMD_GET_REWARD";
         var _loc16_:Vector.<UpdateVo> = new Vector.<UpdateVo>();
         var _loc5_:Object = param1.getBody();
         var _loc19_:Boolean = true;
         if(_loc5_.hasOwnProperty("showTips"))
         {
            _loc19_ = Boolean(_loc5_.showTips);
         }
         if(_loc5_["items"] && _loc5_["items"].length)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc5_["items"].length)
            {
               _loc11_ = new UpdateVo();
               _loc11_.itemVo = new ItemVo();
               _loc11_.itemVo.buildFromObject(_loc5_["items"][_loc12_]);
               _loc11_.itemVo.isNew = true;
               _loc11_.type = 0;
               _loc16_.push(_loc11_);
               _loc12_++;
            }
         }
         if(_loc5_["equips"] && _loc5_["equips"].length)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc5_["equips"].length)
            {
               _loc11_ = new UpdateVo();
               _loc11_.itemVo = new ItemVo();
               _loc11_.itemVo.buildFromObject(_loc5_["equips"][_loc12_]);
               _loc11_.type = 0;
               _loc16_.push(_loc11_);
               _loc12_++;
            }
         }
         if(_loc5_["fashions"] && _loc5_["fashions"].length)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc5_["fashions"].length)
            {
               _loc11_ = new UpdateVo();
               _loc11_.itemVo = new ItemVo();
               _loc11_.itemVo.buildFromObject(_loc5_["fashions"][_loc12_]);
               _loc11_.type = 0;
               _loc16_.push(_loc11_);
               _loc12_++;
            }
         }
         if(_loc5_["feathers"] && _loc5_["feathers"].length)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc5_["feathers"].length)
            {
               _loc11_ = new UpdateVo();
               _loc11_.itemVo = new ItemVo();
               _loc11_.itemVo.buildFromObject(_loc5_["feathers"][_loc12_]);
               _loc11_.type = 0;
               _loc16_.push(_loc11_);
               _loc12_++;
            }
         }
         if(_loc5_["addItems"] && _loc5_["addItems"].length)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc5_["addItems"].length)
            {
               _loc11_ = new UpdateVo();
               _loc11_.itemVo = new ItemVo();
               _loc11_.itemVo.buildFromObject(_loc5_["addItems"][_loc12_].item);
               _loc11_.itemVo.isNew = true;
               _loc11_.type = 0;
               _loc16_.push(_loc11_);
               _loc12_++;
            }
         }
         else if(_loc5_["addItem"])
         {
            _loc11_ = new UpdateVo();
            _loc11_.itemVo = new ItemVo();
            _loc11_.itemVo.buildFromObject(_loc5_["addItem"]);
            _loc11_.itemVo.isNew = true;
            _loc11_.type = 0;
            _loc16_.push(_loc11_);
         }
         var _loc14_:String;
         var _loc13_:String = _loc14_ = "恭喜你获得：\n";
         var _loc2_:String = "\n";
         var _loc7_:int = int(_loc16_.length);
         _loc10_ = 0;
         while(_loc10_ < _loc7_)
         {
            _loc11_ = _loc16_[_loc10_];
            _loc6_ = _loc2_;
            if(_loc7_ > 18)
            {
               _loc6_ = _loc10_ % 2 == 0 ? "," : _loc2_;
            }
            _loc13_ += ItemVoManager.getIns().getPropName(_loc11_.itemVo.id) + "x" + _loc11_.itemVo.count + _loc6_;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc11_);
            _loc10_++;
         }
         if(_loc16_.length > 0)
         {
            _loc13_ = _loc13_.substring(0,_loc13_.length - 1);
         }
         if(_loc5_.horse)
         {
            _loc21_ = HorseModelManager.getIns().getHorseVoById(_loc5_.horse.id);
            _loc13_ += _loc2_ + "坐骑" + _loc21_.name;
            UserModelManager.getIns().getCurretPlayerInfo().horseListVo.addHorseInfo(_loc5_.horse);
         }
         if(_loc5_.totalSpirit)
         {
            _loc4_ = _loc5_.totalSpirit - UserModelManager.getIns().getCurretPlayerInfo().spirit;
            if(_loc4_ > 0)
            {
               _loc13_ += _loc2_ + _loc4_ + "灵魂";
            }
            UserModelManager.getIns().totalSpirit = _loc5_.totalSpirit;
         }
         if(_loc5_.gem)
         {
            _loc18_ = _loc5_.gem - UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
            if(_loc18_ > 0)
            {
               _loc13_ += _loc2_ + _loc18_ + "元宝";
            }
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = _loc5_.gem;
         }
         if(_loc5_.hasOwnProperty("jjcMoney"))
         {
            _loc15_ = _loc5_.jjcMoney - UserModelManager.getIns().getCurretPlayerInfo().arenaCoin;
            if(_loc15_ > 0)
            {
               _loc13_ += _loc2_ + getRank(_loc5_.rewardId) + _loc15_ + "竞技币";
               UserModelManager.getIns().getCurretPlayerInfo().arenaCoin = _loc5_.jjcMoney;
            }
         }
         if(_loc5_.hasOwnProperty("petjjcMoney"))
         {
            _loc17_ = _loc5_.petjjcMoney - UserModelManager.getIns().getCurretPlayerInfo().petArenaCoin;
            if(_loc17_ > 0)
            {
               _loc13_ += _loc2_ + getRank(_loc5_.rewardId) + _loc17_ + "斗宠积分";
               UserModelManager.getIns().getCurretPlayerInfo().petArenaCoin = _loc5_.petjjcMoney;
            }
         }
         if(_loc5_.hasOwnProperty("baoQuan"))
         {
            _loc8_ = _loc5_.baoQuan - UserModelManager.getIns().getCurretPlayerInfo().baoQuan;
            if(_loc8_ > 0)
            {
               _loc13_ += _loc2_ + getRank(_loc5_.rewardId) + _loc8_ + "宝卷";
               UserModelManager.getIns().getCurretPlayerInfo().baoQuan = _loc5_.baoQuan;
            }
         }
         if(_loc5_.buffs)
         {
            _loc13_ += _loc2_ + "BUFF加成" + BuffSceneManager.getIns().getNewBuffName(_loc5_);
            BuffSceneManager.getIns().data = _loc5_;
            facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         }
         if(_loc5_.hasOwnProperty("addPower"))
         {
            _loc13_ += _loc2_ + "体力" + _loc5_.addPower + "点";
         }
         if(_loc5_.hasOwnProperty("rewardDevote"))
         {
            _loc20_ = int(_loc5_.rewardDevote);
            _loc13_ += _loc2_ + _loc20_ + "联盟贡献";
            if(UnionModelManager.getIns().personData)
            {
               UnionModelManager.getIns().personData.totalContribution = UnionModelManager.getIns().personData.totalContribution + _loc20_;
            }
         }
         if(_loc5_.hasOwnProperty("exp"))
         {
            if(_loc5_.pNum == 1)
            {
               UserModelManager.getIns().addExp(0,_loc5_.exp,0);
            }
            else if(_loc5_.pNum == 2)
            {
               UserModelManager.getIns().addExp(0,0,_loc5_.exp);
            }
            else if(_loc9_ == "timeGift")
            {
               UserModelManager.getIns().addExp(0,_loc5_.exp,_loc5_.exp);
            }
            else
            {
               UserModelManager.getIns().addExp(_loc5_.exp);
            }
            if(_loc5_.exp > 0)
            {
               _loc13_ += _loc2_ + _loc5_.exp + "经验";
            }
         }
         if(_loc5_.hasOwnProperty("stallNum"))
         {
            _loc13_ += _loc2_ + "神秘商店购买次数" + _loc5_.stallNum + "次";
         }
         if(_loc13_.substr(5,2) == "：，")
         {
            _loc3_ = _loc13_.split("：，");
            _loc13_ = _loc3_[0] + "：" + _loc3_[1];
         }
         if(_loc13_ != _loc14_ && _loc19_)
         {
            CreateComponent.createAutoWarnBar(_loc13_);
         }
         if(_loc16_.length > 0)
         {
            _loc16_.length = 0;
            _loc16_ = null;
         }
      }
      
      private function getRank(param1:int) : String
      {
         var _loc2_:RewardVo = ItemVoManager.getIns().getRewardById(param1);
         if(_loc2_)
         {
            return _loc2_.describe + "的奖励";
         }
         return "";
      }
   }
}

