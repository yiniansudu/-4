package modules.mall.model
{
   import com.game.utils.Singleton;
   import models.GameData;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.ItemProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.module.PropVo;
   import models.vo.module.RewardVo;
   import models.vo.wing.WingFacadeVo;
   import models.vo.wing.WingItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class MallModelManager extends Singleton
   {
      
      private var _mallVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _fashionVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _horseVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _itemVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _recommendVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _petVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _giftBagVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _petCollectShopBagVos:Array = [];
      
      private var _horseCollectShopBagVos:Array = [];
      
      private var _timeVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _discountVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _battleVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _wingVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _oldPlayerReturnVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var _neZhaNewVos:Vector.<MallVo> = new Vector.<MallVo>();
      
      private var hasBuildAllMallVo:Boolean;
      private var saleDateCache:Object = {};
      
      public function MallModelManager()
      {
         super();
      }
      
      public static function getIns() : MallModelManager
      {
         return Singleton.getIns(MallModelManager);
      }
      
      public function get mallVos() : Vector.<MallVo>
      {
         return _mallVos;
      }
      
      public function set mallVos(param1:Vector.<MallVo>) : void
      {
         _mallVos = param1;
         saleDateCache = {};
      }
      
      public function getMallVoById(param1:int) : MallVo
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < mallVos.length)
         {
            if(mallVos[_loc3_].id == param1)
            {
               return mallVos[_loc3_];
            }
            _loc3_++;
         }
         var _loc2_:MallVo = ItemProxy.getMallVoById(param1);
         if(_loc2_)
         {
            _mallVos.push(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function getMallVoByItemId(param1:int) : MallVo
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < mallVos.length)
         {
            if(mallVos[_loc3_].itemId == param1)
            {
               return mallVos[_loc3_];
            }
            _loc3_++;
         }
         var _loc2_:MallVo = ItemProxy.getMallVoByItemId(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function getNumLimit(param1:MallVo) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = param1.purchaseMaxNum;
         var _loc2_:Array = UserModelManager.getIns().getCurretPlayerInfo().specialItemBuyNum;
         if(_loc2_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_].goodsId == param1.id)
               {
                  _loc3_ = param1.purchaseMaxNum - _loc2_[_loc4_].num;
               }
               _loc4_++;
            }
         }
         return _loc3_;
      }
      
      public function checkMallVo(param1:MallVo) : Boolean
      {
         if(param1.p2Show && !Unify.hasP2)
         {
            return false;
         }
         if(param1.vip > VipModelManager.getIns().vipVo.id)
         {
            return false;
         }
         if(param1.roleLevel > UserModelManager.getIns().playerUserVo1.level)
         {
            return false;
         }
         if(!hasDungeon(param1))
         {
            return false;
         }
         if(param1.shelfTime == "-1")
         {
            return true;
         }
         var now:Number = Math.floor(GameData.time);
         return now >= getSaleDate(param1.shelfTime) && now <= getSaleDate(param1.underTime);
      }

      private function getSaleDate(value:String) : Number
      {
         if(!saleDateCache.hasOwnProperty(value))
         {
            // Match Unify.isTimeWithin while sharing parsed schedule dates across goods.
            var parts:Array = value.split("-");
            saleDateCache[value] = (new Date(parts[0] + " " + parts[1])).time;
         }
         return saleDateCache[value];
      }
      
      private function getRegularShopItemIds() : Object
      {
         var result:Object = {};
         var previousPurchases:Array = UserModelManager.getIns().getCurretPlayerInfo().specialItemBuyNum;
         var quantities:Object = {};
         for each(var previous:Object in previousPurchases)
         {
            quantities[previous.goodsId] = int(previous.num);
         }
         for each(var item:MallVo in _mallVos)
         {
            if(item.mallType == 0 && item.itemId > 0 && !result[item.itemId] && checkMallVo(item)
               && (item.purchaseMaxNum <= 0 || int(quantities[item.id]) < item.purchaseMaxNum)
               && (item.type != 2 || canShowRoleFashion(item)))
            {
               result[item.itemId] = true;
            }
         }
         return result;
      }

      private function canShowRoleFashion(item:MallVo) : Boolean
      {
         var fashion:FashionVo = ItemVoManager.getIns().getFashionVoById(item.itemId);
         var player:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         return fashion && (fashion.roleConditions == Unify.getRoleFrame(player.p1.charID)
            || (player.p2 && fashion.roleConditions == Unify.getRoleFrame(player.p2.charID)));
      }

      private function isGiftBagCovered(item:MallVo, shopItems:Object) : Boolean
      {
         if(item.giveId)
         {
            for each(var bonus:String in item.giveId.split(";"))
            {
               if(bonus != "" && bonus != "-1" && bonus != "0" && !shopItems[int(bonus)])
               {
                  return false;
               }
            }
         }
         if(shopItems[item.itemId])
         {
            return true;
         }
         var manager:ItemVoManager = ItemVoManager.getIns();
         var prop:PropVo = manager.getPropVoById(item.itemId);
         if(!prop || !prop.rewardId)
         {
            return false;
         }
         var foundItems:Boolean = false;
         for each(var entry:String in prop.rewardId.split(";"))
         {
            if(int(entry) <= 0)
            {
               return false;
            }
            var reward:RewardVo = manager.getRewardById(int(entry));
            if(!reward || !reward.itemIds || reward.itemIds.length == 0 || reward.spirit > 0
               || reward.pointTicket > 0 || reward.exp > 0 || reward.jjcMoney > 0 || reward.petjjcMoney > 0
               || reward.fishProgress > 0 || reward.progress > 0 || reward.returnScore > 0 || reward.baoQuan > 0)
            {
               return false;
            }
            for each(var rewardItem:String in reward.itemIds)
            {
               if(!shopItems[int(rewardItem)])
               {
                  return false;
               }
               foundItems = true;
            }
         }
         return foundItems;
      }

      public function getFilteredGiftBags() : Vector.<MallVo>
      {
         var result:Vector.<MallVo> = new Vector.<MallVo>();
         var order:Array = OfflineGiftBagFilter.explorerOrder();
         if(order)
         {
            ensureMallCatalog();
            var allGifts:Object = {};
            for each(var candidate:MallVo in _mallVos)
            {
               if(candidate.mallType == 1)
               {
                  candidate.offlineGiftSale = false;
                  allGifts[candidate.id] = candidate;
               }
            }
            for each(var id:int in order)
            {
               var listed:MallVo = allGifts[id] as MallVo;
               if(listed && !listed.offlineGiftSale)
               {
                  listed.offlineGiftSale = true;
                  result.push(listed);
               }
            }
            return result;
         }
         var shopItems:Object = getRegularShopItemIds();
         var filter:OfflineGiftBagFilter = new OfflineGiftBagFilter();
         for each(var gift:MallVo in _giftBagVos)
         {
            if(filter.allowsGoods(gift.id) && !isGiftBagCovered(gift,shopItems)
               && (!filter.hideUnknownRewards || filter.hasKnownContents(gift)))
            {
               result.push(gift);
            }
         }
         return result;
      }

      private function ensureMallCatalog() : void
      {
         if(!hasBuildAllMallVo)
         {
            ItemProxy.buidAllMallVo();
            hasBuildAllMallVo = true;
         }
      }
      public function updateMallVo() : void
      {
         _itemVos.length = 0;
         _fashionVos.length = 0;
         _horseVos.length = 0;
         _recommendVos.length = 0;
         _petVos.length = 0;
         _giftBagVos.length = 0;
         _timeVos.length = 0;
         _discountVos.length = 0;
         _battleVos.length = 0;
         _wingVos.length = 0;
         _petCollectShopBagVos.length = 0;
         _horseCollectShopBagVos.length = 0;
         _oldPlayerReturnVos.length = 0;
         _neZhaNewVos.length = 0;
         ensureMallCatalog();
         for each(var _loc1_:MallVo in _mallVos)
         {
            if(checkMallVo(_loc1_))
            {
               if(_loc1_.mallType == 0)
               {
                  if(_loc1_.type == 1)
                  {
                     _itemVos.push(_loc1_);
                  }
                  else if(_loc1_.type == 2)
                  {
                     selectRoleFashion(_fashionVos,_loc1_);
                  }
                  else if(_loc1_.type == 3)
                  {
                     _horseVos.push(_loc1_);
                  }
                  else if(_loc1_.type == 4)
                  {
                     _petVos.push(_loc1_);
                  }
                  else if(_loc1_.type == 5)
                  {
                     _battleVos.push(_loc1_);
                  }
                  else if(_loc1_.type == 6)
                  {
                     _wingVos.push(_loc1_);
                  }
                  if(_loc1_.recommend == 1)
                  {
                     if(_loc1_.type == 2)
                     {
                        selectRoleFashion(_recommendVos,_loc1_);
                     }
                     else
                     {
                        _recommendVos.push(_loc1_);
                     }
                  }
                  if(_loc1_.originalPrice > 0 && _loc1_.label == 3)
                  {
                     if(_loc1_.type == 6)
                     {
                        continue;
                     }
                     if(_loc1_.type == 2)
                     {
                        selectRoleFashion(_discountVos,_loc1_);
                     }
                     else
                     {
                        _discountVos.push(_loc1_);
                     }
                  }
               }
               else if(_loc1_.mallType == 1)
               {
                  if(Unify.checkRoleType(_loc1_))
                  {
                     _giftBagVos.push(_loc1_);
                  }
               }
               else if(_loc1_.mallType == 2)
               {
                  _timeVos.push(_loc1_);
               }
               else if(_loc1_.mallType == 4)
               {
                  _petCollectShopBagVos.push(_loc1_);
               }
               else if(_loc1_.mallType == 5)
               {
                  _oldPlayerReturnVos.push(_loc1_);
               }
               else if(_loc1_.mallType == 7)
               {
                  _horseCollectShopBagVos.push(_loc1_);
               }
               else if(_loc1_.mallType == 8)
               {
                  _neZhaNewVos.push(_loc1_);
               }
            }
         }
      }
      
      public function seekMallVo(query:String) : Vector.<MallVo>
      {
         var results:Vector.<MallVo> = new Vector.<MallVo>();
         for each(var item:MallVo in _mallVos)
         {
            if(item.mallType == 0 && (!query || (item.name && item.name.indexOf(query) >= 0)) && checkMallVo(item))
            {
               results.push(item);
            }
         }
         selectMallData(results);
         return results;
      }

      private function hasDungeon(param1:MallVo) : Boolean
      {
         var _loc3_:LevelConfigVO = null;
         var _loc6_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc4_:int = 1;
         if(param1.visibleAfterDungeonId > 0)
         {
            _loc3_ = LevelModelManager.getIns().getLevelByID(param1.visibleAfterDungeonId);
            if(_loc3_.passNum > 0)
            {
               _loc6_ = true;
            }
         }
         if(param1.hideAfterDungeonId > 0)
         {
            _loc3_ = LevelModelManager.getIns().getLevelByID(param1.hideAfterDungeonId);
            if(_loc3_.passNum > 0)
            {
               _loc5_ = true;
            }
         }
         if(param1.visibleAfterDungeonId < 1 && param1.hideAfterDungeonId < 1)
         {
            _loc2_ = true;
         }
         if(_loc2_ == true)
         {
            return true;
         }
         if(_loc5_ == true)
         {
            return false;
         }
         if(_loc6_ == true)
         {
            return true;
         }
         return false;
      }
      
      private function selectRoleFashion(param1:Vector.<MallVo>, param2:MallVo) : void
      {
         var _loc4_:FashionVo = ItemVoManager.getIns().getFashionVoById(param2.itemId);
         var _loc3_:int = _loc4_.roleConditions;
         if(_loc3_ == Unify.getRoleFrame(UserModelManager.getIns().getCurretPlayerInfo().p1.charID))
         {
            param1.push(param2);
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            if(_loc3_ == Unify.getRoleFrame(UserModelManager.getIns().getCurretPlayerInfo().p2.charID))
            {
               param1.push(param2);
            }
         }
      }
      
      private function selectMallData(param1:Vector.<MallVo>) : void
      {
         var _loc5_:int = 0;
         var _loc4_:MallVo = null;
         var _loc3_:FashionVo = null;
         var _loc2_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            _loc3_ = ItemVoManager.getIns().getFashionVoById(_loc4_.itemId);
            if(_loc3_)
            {
               _loc2_ = _loc3_.roleConditions;
               if(_loc2_ != Unify.getRoleFrame(UserModelManager.getIns().getCurretPlayerInfo().p1.charID))
               {
                  param1.splice(_loc5_--,1);
               }
               else if(UserModelManager.getIns().getCurretPlayerInfo().p2)
               {
                  if(_loc2_ != Unify.getRoleFrame(UserModelManager.getIns().getCurretPlayerInfo().p2.charID))
                  {
                     param1.splice(_loc5_--,1);
                  }
               }
            }
            _loc5_++;
         }
      }
      
      public function getCurrentPageVector(param1:Vector.<MallVo>, param2:int, param3:int) : Vector.<MallVo>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<MallVo> = new Vector.<MallVo>();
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
      
      public function canBuyCheck(param1:MallVo, param2:Boolean = true) : Boolean
      {
         var itemId:int;
         var wingFacadeVos:Vector.<WingFacadeVo>;
         var playerInfo:PlayerInfoVO;
         var i:int;
         var wfvo:WingFacadeVo;
         var facadeId:int;
         var checkWing:*;
         var hasNum:int;
         var playerNum:int;
         var wingItemVos:Vector.<WingItemVo>;
         var vo:MallVo = param1;
         var showTip:Boolean = param2;
         if(vo.name.indexOf("外观") >= 0)
         {
            itemId = vo.itemId;
            wingFacadeVos = ItemVoManager.getIns().wingFacadeVos;
            playerInfo = UserModelManager.getIns().getCurretPlayerInfo();
            i = 0;
            while(i < wingFacadeVos.length)
            {
               wfvo = wingFacadeVos[i];
               if(wfvo.consumeItemId === itemId)
               {
                  checkWing = function(param1:*):void
                  {
                     var _loc4_:int = 0;
                     var _loc3_:WingItemVo = null;
                     var _loc2_:int = 0;
                     _loc4_ = 0;
                     while(_loc4_ < param1.length)
                     {
                        _loc3_ = param1[_loc4_];
                        _loc2_ = 0;
                        while(_loc2_ < _loc3_.faceList.length)
                        {
                           if(facadeId == _loc3_.faceList[_loc2_])
                           {
                              hasNum = hasNum + 1;
                              return;
                           }
                           _loc2_++;
                        }
                        _loc4_++;
                     }
                  };
                  facadeId = wfvo.id;
                  hasNum = 0;
                  playerNum = 1;
                  wingItemVos = playerInfo.wingListVo.p1;
                  checkWing(wingItemVos);
                  if(playerInfo.p2)
                  {
                     playerNum = 2;
                     wingItemVos = playerInfo.wingListVo.p2;
                     checkWing(wingItemVos);
                  }
               }
               i = i + 1;
            }
            if(hasNum == playerNum)
            {
               if(showTip)
               {
                  CreateComponent.createAutoWarnBar("你已经拥有该翅膀皮肤，请勿多次购买！");
               }
               return false;
            }
         }
         return true;
      }
      
      public function get fashionVos() : Vector.<MallVo>
      {
         return _fashionVos;
      }
      
      public function get wingVos() : Vector.<MallVo>
      {
         return _wingVos;
      }
      
      public function get horseVos() : Vector.<MallVo>
      {
         return _horseVos;
      }
      
      public function get itemVos() : Vector.<MallVo>
      {
         return _itemVos;
      }
      
      public function get recommendVos() : Vector.<MallVo>
      {
         return _recommendVos;
      }
      
      public function get petVos() : Vector.<MallVo>
      {
         return _petVos;
      }
      
      public function get giftBagVos() : Vector.<MallVo>
      {
         return _giftBagVos;
      }
      
      public function get timeVos() : Vector.<MallVo>
      {
         return _timeVos;
      }
      
      public function get discountVos() : Vector.<MallVo>
      {
         return _discountVos;
      }
      
      public function get battleVos() : Vector.<MallVo>
      {
         return _battleVos;
      }
      
      public function get petCollectShopBagVos() : Array
      {
         return _petCollectShopBagVos;
      }
      
      public function get horseCollectShopBagVos() : Array
      {
         return _horseCollectShopBagVos;
      }
      
      public function get oldPlayerReturnVos() : Vector.<MallVo>
      {
         return _oldPlayerReturnVos;
      }
      
      public function get neZhaNewVos() : Vector.<MallVo>
      {
         return _neZhaNewVos;
      }
   }
}

