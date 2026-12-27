package models.vo
{
   import com.game.utils.VoBasic;
   import models.constants.ManType;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.vo.horse.HorseInfoVo;
   import models.vo.horse.HorseListVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetListVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import models.vo.task.TaskListVo;
   import models.vo.wing.WingListVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class PlayerInfoVO extends VoBasic
   {
      
      public var createTime:Number = 0;
      
      public var from:String;
      
      public var lastLoginTime:Number;
      
      public var loginCount:int;
      
      public var name:String;
      
      public var records:Vector.<RecordVO>;
      
      public var vipExp:int;
      
      public var vipLevel:int;
      
      public var _id:String;
      
      public var areaId:int;
      
      public var equipsBag:BagVO;
      
      public var fashionsBag:BagVO;
      
      public var itemsBag:BagVO;
      
      public var titleBag:BagVO;
      
      public var featherBag:BagVO;
      
      public var warehouseBag:BagVO;
      
      public var soulBag:BagVO = new BagVO();
      
      public var soulBeadBag:BagVO = new BagVO();
      
      public var yiPanBag:BagVO = new BagVO();
      
      public var zhouYinBag:BagVO = new BagVO();
      
      public var p1:UserVO;
      
      public var p2:UserVO;
      
      public var pNum:int = 1;
      
      public var pMode:int;
      
      public var teamId:int;
      
      public var skillPoint:int;
      
      public var userId:Number;
      
      public var spirit:Number;
      
      public var horseListVo:HorseListVo;
      
      public var petListVo:PetListVo;
      
      public var taskListVo:TaskListVo;
      
      public var wingListVo:WingListVo;
      
      public var pointTicket:int;
      
      public var additionalGem:int;
      
      public var arenaCoin:int;
      
      public var baoQuan:int;
      
      public var petArenaCoin:int;
      
      public var xinYuanBi:int;
      
      public var beiKe:int;
      
      public var horseLuckyReset:int = 0;
      
      public var petLuckyReset:int = 0;
      
      public var amuletLuckyReset:int = 0;
      
      public var featherLuckyReset:int = 0;
      
      public var arenaChallengeNum:int;
      
      public var petArenaChallengeNum:int;
      
      public var arenaChallengeFindNum:int;
      
      public var specialItemBuyNum:Array;
      
      public var giftList:Array = [];
      
      public var oldLeaguePost:String = "";
      
      public var isPassword:int = 1;
      
      public var passwordExpiredTime:Number = 0;
      
      public var rechargeOrder:int;
      
      public var userGiftList:Array = [];
      
      public var enterNum:int;
      
      public var resetFeatherNum:int;
      
      public var collectPower:int = 0;
      
      public var weekBuyGoodsNum:Array;
      
      public var composeSeed:Object;
      
      public var oldPlayerReturn:Object;
      
      public var newGuideVer:int = 0;
      
      private var _ship1:ShipVO;
      
      private var _ship2:ShipVO;
      
      public function PlayerInfoVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc2_:RecordVO = null;
         var _loc3_:int = 0;
         super.buildFromObject(param1);
         this.records = new Vector.<RecordVO>();
         _loc3_ = 0;
         while(_loc3_ < param1.records.length)
         {
            _loc2_ = new RecordVO();
            _loc2_.buildFromObject(param1.records[_loc3_]);
            _loc2_.rid = _loc3_;
            this.records.push(_loc2_);
            _loc3_++;
         }
      }
      
      public function getCurrentHorse(param1:int) : HorseInfoVo
      {
         var _loc3_:HorseInfoVo = null;
         var _loc2_:int = 0;
         if(!horseListVo)
         {
            return null;
         }
         _loc2_ = 0;
         while(_loc2_ < horseListVo.horseInfoVos.length)
         {
            _loc3_ = horseListVo.horseInfoVos[_loc2_];
            if(_loc3_.horseItemVo.status == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getCurrentPet(param1:int) : PetInfoVo
      {
         var _loc3_:PetInfoVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < petListVo.petInfoVos.length)
         {
            _loc3_ = petListVo.petInfoVos[_loc2_];
            if(_loc3_.petItemVo.status == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getCurrentShip(param1:int) : ShipVO
      {
         if(!this["_ship" + param1])
         {
            this["_ship" + param1] = ShipVO.build(ManModelManager.getIns().getManById(10000001,ManType.SHIP));
            this["_ship" + param1].campId = 1;
         }
         return this["_ship" + param1];
      }
      
      public function get currentUserVo() : UserVO
      {
         if(pNum == 1)
         {
            return p1;
         }
         return p2;
      }
      
      public function getUserVoBypNum(param1:int) : UserVO
      {
         if(param1 == 1)
         {
            return p1;
         }
         return p2;
      }
      
      public function addBodyItemByVo(param1:ItemVo, param2:int) : void
      {
         if(param2 == 1)
         {
            p1.equipments.addItem(param1);
            p1.children.equipments.addItem(param1);
            p1.children2.equipments.addItem(param1);
         }
         else if(param2 == 2)
         {
            p2.equipments.addItem(param1);
            p2.children.equipments.addItem(param1);
            p2.children2.equipments.addItem(param1);
         }
      }
      
      public function removeBodyById(param1:int, param2:int) : ItemVo
      {
         var _loc3_:ItemVo = null;
         if(param2 == 1)
         {
            _loc3_ = p1.equipments.removeItemById(param1);
            if(_loc3_ == null)
            {
               _loc3_ = p1.children.equipments.removeItemById(param1);
               p1.children2.equipments.removeItemById(param1);
            }
            else
            {
               p1.children.equipments.removeItemById(param1);
               p1.children2.equipments.removeItemById(param1);
            }
         }
         else if(param2 == 2)
         {
            _loc3_ = p2.equipments.removeItemById(param1);
            if(_loc3_ == null)
            {
               _loc3_ = p2.children.equipments.removeItemById(param1);
               p2.children2.equipments.removeItemById(param1);
            }
            else
            {
               p2.children.equipments.removeItemById(param1);
               p2.children2.equipments.removeItemById(param1);
            }
         }
         return _loc3_;
      }
      
      public function hasBodyByPart(param1:String, param2:int) : Boolean
      {
         var _loc3_:Boolean = false;
         if(param2 == 1)
         {
            _loc3_ = p1.equipments.hasItemByPart(param1);
            if(_loc3_ == false)
            {
               _loc3_ = p1.children.equipments.hasItemByPart(param1);
               _loc3_ = p1.children2.equipments.hasItemByPart(param1);
            }
         }
         else if(param2 == 2)
         {
            _loc3_ = p2.equipments.hasItemByPart(param1);
            if(_loc3_ == false)
            {
               _loc3_ = p2.children.equipments.hasItemByPart(param1);
               _loc3_ = p2.children2.equipments.hasItemByPart(param1);
            }
         }
         return _loc3_;
      }
      
      public function getBodyByEntityId(param1:String, param2:int) : ItemVo
      {
         var _loc3_:ItemVo = null;
         if(param2 == 1)
         {
            _loc3_ = p1.equipments.getItemByEntityId(param1);
            if(_loc3_ == null)
            {
               _loc3_ = p1.children.equipments.getItemByEntityId(param1);
               _loc3_ = p1.children2.equipments.getItemByEntityId(param1);
            }
            else
            {
               p1.children.equipments.getItemByEntityId(param1);
               p1.children2.equipments.getItemByEntityId(param1);
            }
         }
         else if(param2 == 2)
         {
            _loc3_ = p2.equipments.getItemByEntityId(param1);
            if(_loc3_ == null)
            {
               _loc3_ = p2.children.equipments.getItemByEntityId(param1);
               _loc3_ = p2.children2.equipments.getItemByEntityId(param1);
            }
            else
            {
               p2.children.equipments.getItemByEntityId(param1);
               p2.children2.equipments.getItemByEntityId(param1);
            }
         }
         return _loc3_;
      }
      
      public function removeBodyByPart(param1:String, param2:int) : ItemVo
      {
         var _loc3_:ItemVo = null;
         if(param2 == 1)
         {
            _loc3_ = p1.equipments.removeItemByPart(param1);
            if(_loc3_ == null)
            {
               _loc3_ = p1.children.equipments.removeItemByPart(param1);
               if(_loc3_ == null)
               {
                  _loc3_ = p1.children2.equipments.removeItemByPart(param1);
               }
               else
               {
                  p1.children2.equipments.removeItemByPart(param1);
               }
            }
            else
            {
               p1.children.equipments.removeItemByPart(param1);
               p1.children2.equipments.removeItemByPart(param1);
            }
         }
         else if(param2 == 2)
         {
            _loc3_ = p2.equipments.removeItemByPart(param1);
            if(_loc3_ == null)
            {
               _loc3_ = p2.children.equipments.removeItemByPart(param1);
               if(_loc3_ == null)
               {
                  _loc3_ = p2.children2.equipments.removeItemByPart(param1);
               }
               else
               {
                  p2.children2.equipments.removeItemByPart(param1);
               }
            }
            else
            {
               p2.children.equipments.removeItemByPart(param1);
               p2.children2.equipments.removeItemByPart(param1);
            }
         }
         return _loc3_;
      }
      
      public function addBagItemById(param1:int, param2:int) : void
      {
         var _loc3_:int = int(param1.toString().substr(0,1));
         if(_loc3_ == 1)
         {
            itemsBag.addItemById(param1,param2);
         }
         else if(_loc3_ == 2 || _loc3_ == 4)
         {
            equipsBag.addItemById(param1,param2);
         }
         else if(_loc3_ == 3)
         {
            fashionsBag.addItemById(param1,param2);
         }
         else if(_loc3_ == 5)
         {
            titleBag.addItemById(param1,param2);
         }
         else if(_loc3_ == 6)
         {
            featherBag.addItemById(param1,param2);
         }
         else if(_loc3_ == 7)
         {
            soulBag.addItemById(param1,param2);
         }
         else if(_loc3_ == 8)
         {
            soulBeadBag.addItemById(param1,param2);
         }
         else
         {
            _loc3_ = int(param1.toString().substr(0,2));
            if(_loc3_ == 91)
            {
               yiPanBag.addItemById(param1,param2);
            }
         }
      }
      
      public function addBagItemByVo(param1:ItemVo) : void
      {
         var _loc2_:int = int(param1.id.toString().substr(0,1));
         if(_loc2_ == 1)
         {
            itemsBag.addItem(param1);
         }
         else if(_loc2_ == 2 || _loc2_ == 4)
         {
            equipsBag.addItem(param1);
         }
         else if(_loc2_ == 3)
         {
            fashionsBag.addItem(param1);
         }
         else if(_loc2_ == 5)
         {
            titleBag.addItem(param1);
         }
         else if(_loc2_ == 6)
         {
            featherBag.addItem(param1);
         }
         else if(_loc2_ == 7)
         {
            soulBag.addItem(param1);
         }
         else if(_loc2_ == 8)
         {
            soulBeadBag.addItem(param1);
         }
         else
         {
            _loc2_ = int(param1.id.toString().substr(0,2));
            if(_loc2_ == 91)
            {
               yiPanBag.addItem(param1);
            }
         }
      }
      
      public function removeBagItemById(param1:int, param2:int = 1) : ItemVo
      {
         var _loc4_:ItemVo = null;
         var _loc3_:int = int(param1.toString().substr(0,1));
         if(_loc3_ == 1)
         {
            _loc4_ = itemsBag.removeItemById(param1,param2);
         }
         else if(_loc3_ == 2 || _loc3_ == 4)
         {
            _loc4_ = equipsBag.removeItemById(param1,param2);
         }
         else if(_loc3_ == 3)
         {
            _loc4_ = fashionsBag.removeItemById(param1,param2);
         }
         else if(_loc3_ == 5)
         {
            _loc4_ = titleBag.removeItemById(param1,param2);
         }
         else if(_loc3_ == 6)
         {
            _loc4_ = featherBag.removeItemById(param1,param2);
         }
         else if(_loc3_ == 7)
         {
            _loc4_ = soulBag.removeItemById(param1,param2);
         }
         else if(_loc3_ == 8)
         {
            _loc4_ = soulBeadBag.removeItemById(param1,param2);
         }
         else
         {
            _loc3_ = int(param1.toString().substr(0,2));
            if(_loc3_ == 91)
            {
               _loc4_ = yiPanBag.removeItemById(param1,param2);
            }
         }
         return _loc4_;
      }
      
      public function removeBagByEntityId(param1:String) : ItemVo
      {
         var _loc2_:ItemVo = null;
         _loc2_ = equipsBag.removeItemByEntityId(param1);
         if(_loc2_ == null)
         {
            _loc2_ = fashionsBag.removeItemByEntityId(param1);
         }
         if(_loc2_ == null)
         {
            _loc2_ = featherBag.removeItemByEntityId(param1);
         }
         if(_loc2_ == null)
         {
            _loc2_ = soulBag.removeItemByEntityId(param1);
         }
         if(_loc2_ == null)
         {
            _loc2_ = yiPanBag.removeItemByEntityId(param1);
         }
         return _loc2_;
      }
      
      public function getBagByEntityId(param1:String) : ItemVo
      {
         var _loc2_:ItemVo = null;
         _loc2_ = equipsBag.hasItemByEntityId(param1);
         if(_loc2_ == null)
         {
            _loc2_ = fashionsBag.hasItemByEntityId(param1);
         }
         return _loc2_;
      }
      
      public function getIsItemBgFull() : Boolean
      {
         var _loc1_:int = int(itemsBag.itemVos.length);
         var _loc2_:int = itemsBag.itemCount;
         if(_loc1_ >= _loc2_)
         {
            CreateComponent.createAutoWarnBar("",3,3);
            return true;
         }
         return false;
      }
      
      public function getItemBgEmptyNum() : int
      {
         var _loc1_:int = int(itemsBag.itemVos.length);
         var _loc2_:int = itemsBag.itemCount;
         return _loc2_ - _loc1_;
      }
      
      public function getIsEquipBgFull() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = int(equipsBag.itemVos.length);
         _loc1_ = int(equipsBag.itemVos.length);
         var _loc2_:int = equipsBag.itemCount;
         if(_loc1_ >= _loc2_)
         {
            CreateComponent.createAutoWarnBar("",3,4);
            return true;
         }
         return false;
      }
      
      public function getIsFeatherBgFull() : Boolean
      {
         // The old 15 slots are one page. Reserve space for the next pickup
         // in the live model without rewriting a legacy save's capacity.
         var used:int = featherBag.itemVos.length;
         if(used >= featherBag.itemCount)
            featherBag.itemCount = (int(used / 15) + 1) * 15;
         return used >= featherBag.itemCount;
      }
      
      public function getIsSoulBgFull() : Boolean
      {
         var _loc2_:String = null;
         var _loc1_:int = int(soulBag.itemVos.length);
         var _loc3_:int = int(soulBag.itemCount || 25);
         if(_loc1_ >= _loc3_)
         {
            _loc2_ = Unify.tip(241) + ",当前" + _loc1_ + ",总数" + _loc3_;
            CreateComponent.createAutoWarnBar(_loc2_,3);
            return true;
         }
         return false;
      }
      
      public function reinitHp() : void
      {
         p1.hp = p1.hpMax;
         p1.mp = p1.mpMax;
         if(p2)
         {
            p2.hp = p2.hpMax;
            p2.mp = p2.mpMax;
         }
      }
      
      public function hasEquips(param1:Array) : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Boolean = false;
         var _loc2_:int = int(param1.length);
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = 0;
            while(_loc4_ < param1[_loc5_].length)
            {
               _loc3_ = p1.equipments.hasItem(param1[_loc5_][_loc4_]);
               if(_loc3_)
               {
                  _loc2_--;
                  break;
               }
               _loc4_++;
            }
            _loc5_++;
         }
         if(_loc2_ == 0)
         {
            return true;
         }
         return false;
      }
      
      public function setGiftList(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_.push(Number(param1[_loc3_]));
            _loc3_++;
         }
         giftList = _loc2_;
      }
      
      public function hasSkillAmulet(param1:Array) : Boolean
      {
         var _loc2_:ItemVo = null;
         if(p1)
         {
            if(p1.skillAmulet)
            {
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().equipsBag.hasItemByEntityId(p1.skillAmulet as String);
               if(_loc2_)
               {
                  if(!param1)
                  {
                     return true;
                  }
                  return param1.indexOf(_loc2_.id + "") > -1;
               }
            }
         }
         if(p2)
         {
            if(p2.skillAmulet)
            {
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().equipsBag.hasItemByEntityId(p2.skillAmulet as String);
               if(_loc2_)
               {
                  if(!param1)
                  {
                     return true;
                  }
                  return param1.indexOf(_loc2_.id + "") > -1;
               }
            }
         }
         return false;
      }
      
      public function hasAmulet() : Boolean
      {
         var _loc1_:* = null;
         if(p1)
         {
            if(p1.equipments && p1.equipments.amulet)
            {
               return true;
            }
         }
         if(p2)
         {
            if(p2.equipments && p2.equipments.amulet)
            {
               return true;
            }
         }
         return false;
      }
   }
}

