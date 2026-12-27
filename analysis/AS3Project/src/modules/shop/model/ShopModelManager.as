package modules.shop.model
{
   import com.game.utils.Singleton;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ShopItemVo;
   import models.vo.module.ShopVo;
   import modules.union.model.UnionModelManager;
   import modules.utils.Unify;
   
   public class ShopModelManager extends Singleton
   {
      
      public static const SHOP_COMMON:int = 0;
      
      public static const SHOP_SECRET:int = 101;
      
      public static const SHOP_HELL:int = 1;
      
      public static const SHOP_ARENA:int = 2;
      
      public static const SHOP_UNION:int = 3;
      
      public static const SHOP_MID:int = 4;
      
      public static const SHOP_WSJ:int = 5;
      
      public static const SHOP_DCSD:int = 6;
      
      public static const SHOP_HDSD:int = 7;
      
      public static const SHOP_GKSD:int = 8;
      
      public static const SHOP_JFHD:int = 9;
      
      public static const SHOP_STONE:int = 10;
      
      public static const SHOP_NIANSHOU:int = 11;
      
      public static const SHOP_YUANXIAO:int = 12;
      
      public static const SHOP_THEME:int = 13;
      
      public static const SHOP_ZMHY:int = 14;
      
      public static const SHOP_XHJF:int = 15;
      
      public static const SHOP_ZNPD:int = 17;
      
      public static const SHOP_MONKEY:int = 18;
      
      public static const SHOP_TREE:int = 19;
      
      public static const SHOP_BAOJUAN:int = 20;
      
      public static const SHOP_FISH:int = 21;
      
      public static const SHOP_DZZY:int = 22;
      
      public static const SHOP_XRCL:int = 23;
      
      public static const SHOP_PANTAO:int = 24;
      
      public var shopVos:Vector.<ShopVo>;
      
      public var newShopVos:Vector.<ShopVo>;
      
      public var shopItemVos:Vector.<ShopItemVo>;
      
      public var shopItemData:Object;
      
      public var secretStallNum:int;
      
      public var blackMarket:Object;
      
      public var consumeActivity:Object;
      
      private var _shopType:int = 0;
      
      public function ShopModelManager()
      {
         super();
      }
      
      public static function getIns() : ShopModelManager
      {
         return Singleton.getIns(ShopModelManager);
      }
      
      public function getShopVoById(param1:int) : ShopVo
      {
         var _loc3_:int = 0;
         var _loc2_:ShopVo = null;
         _loc3_ = 0;
         while(_loc3_ < shopVos.length)
         {
            _loc2_ = shopVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getShopItemVoById(param1:int) : ShopItemVo
      {
         var _loc3_:int = 0;
         var _loc2_:ShopItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < shopItemVos.length)
         {
            _loc2_ = shopItemVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getCurrentPageVector(param1:int, param2:int) : Vector.<ShopVo>
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Vector.<ShopVo> = new Vector.<ShopVo>();
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc3_ = _loc4_ + param2 * param1;
            if(_loc3_ < newShopVos.length)
            {
               _loc5_.push(newShopVos[_loc3_]);
            }
            _loc4_++;
         }
         return _loc5_;
      }
      
      public function filterCopyShop(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:ShopVo = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Vector.<ShopVo> = new Vector.<ShopVo>();
         _loc6_ = 0;
         while(_loc6_ < newShopVos.length)
         {
            _loc5_ = newShopVos[_loc6_];
            _loc3_ = _loc5_.dungeonId.split(";");
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               if(param1 == int(_loc3_[_loc4_]))
               {
                  _loc2_.push(_loc5_);
               }
               _loc4_++;
            }
            _loc6_++;
         }
         newShopVos = _loc2_;
      }
      
      public function get shopType() : int
      {
         return _shopType;
      }
      
      public function set shopType(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ShopVo = null;
         _shopType = param1;
         newShopVos = new Vector.<ShopVo>();
         _loc3_ = 0;
         while(_loc3_ < shopVos.length)
         {
            _loc2_ = shopVos[_loc3_];
            if(_loc2_.shelfTime == "-1" || Unify.isTimeWithin(_loc2_.shelfTime,_loc2_.underTime))
            {
               if(_loc2_.type == shopType && hasDungeon(_loc2_))
               {
                  if(_loc2_.itemType == 3)
                  {
                     selectRoleFashion(newShopVos,_loc2_);
                  }
                  else if(_loc2_.unionLevel > 0)
                  {
                     if(UnionModelManager.getIns().unionData.level >= _loc2_.unionLevel)
                     {
                        newShopVos.push(_loc2_);
                     }
                  }
                  else
                  {
                     newShopVos.push(_loc2_);
                  }
               }
            }
            _loc3_++;
         }
         if(param1 == SHOP_DCSD) filterPetOffers();
         else if(param1 == SHOP_BAOJUAN) filterVouchers();
         else filterOfflineOffers();
      }

      private function filterVouchers() : void
      {
         var offers:Object = {};
         var result:Vector.<ShopVo> = new Vector.<ShopVo>();
         // Rank by unlocked capacity, never remaining stock: reopening must not select a fresh counter.
         for each(var row:ShopVo in newShopVos)
         {
            var choices:int = 0;
            var id:String = String(row.itemId);
            if(row.itemType == 1 && row.name.indexOf("百变宝盒") >= 0)
            {
               // These same-price reruns extend the same selection list.
               id = row.name;
               choices = String(ItemVoManager.getIns().getPropVoById(row.itemId).rewardId).split(";").length;
            }
            var key:String = [row.itemType,id,row.num,row.baoQuan].join(":");
            var stock:int = row.offlineGift ? 0 : row.voucherLimit;
            var best:Object = offers[key];
            if(!best)
            {
               best = offers[key] = {index:result.length,choices:choices,stock:stock};
               result.push(row);
            }
            else if(choices > best.choices || stock > best.stock)
            {
               result[best.index] = row;
               best.choices = choices;
               best.stock = stock;
            }
         }
         newShopVos = result;
      }

      private function filterOfflineOffers() : void
      {
         // Filter after dates, progress and role. Keep different payments, tiers,
         // dungeons and event groups distinct, in first appearance order.
         var offers:Object = {};
         var result:Vector.<ShopVo> = new Vector.<ShopVo>();
         for each(var row:ShopVo in newShopVos)
         {
            var key:String = [row.itemType,row.itemId,row.num,row.usefulLife,row.changeID,
               row.consumeSpirit,row.consumeYB,row.jjcMoney,row.yuanxiaoMoney,row.baoQuan,
               row.needDevote,row.unionLevel,row.integral,row.bonusPoints,row.plantPoints,
               row.xinYuanBi,row.beiKe,row.dungeonId,row.activeId,row.extGem,row.extNum,
               row.purchaseNum].join(":");
            if(!offers.hasOwnProperty(key))
            {
               offers[key] = result.length;
               result.push(row);
               continue;
            }
            var index:int = offers[key];
            var old:ShopVo = result[index];
            var limited:Boolean = row.purchaseMaxNum > 0 || row.weekPurchaseMaxNum > 0;
            var oldLimited:Boolean = old.purchaseMaxNum > 0 || old.weekPurchaseMaxNum > 0;
            if((oldLimited && !limited) || (limited == oldLimited && row.id < old.id)) result[index] = row;
         }
         // An unlimited identical New Year exchange at a lower price supersedes a dearer rerun.
         newShopVos = new Vector.<ShopVo>();
         for each(row in result)
         {
            var skip:Boolean = false;
            if(shopType == SHOP_NIANSHOU && int(row.changeID) > 0)
            {
               for each(old in result)
               {
                  if(old.itemId == row.itemId && old.changeID == row.changeID && old.num == row.num &&
                     old.purchaseMaxNum <= 0 && old.weekPurchaseMaxNum <= 0 &&
                     int(old.purchaseNum) < int(row.purchaseNum)) skip = true;
               }
            }
            if(!skip) newShopVos.push(row);
         }
      }

      private function filterPetOffers() : void
      {
         // Only compare already available offers. Different currencies are distinct ways to obtain an item.
         var offers:Object = {};
         var result:Vector.<ShopVo> = new Vector.<ShopVo>();
         for each(var row:ShopVo in newShopVos)
         {
            var key:String = [row.itemType,row.itemId,row.changeID,row.petjjcMoney > 0,
               row.consumeSpirit > 0,row.consumeYB > 0].join(":");
            if(!offers.hasOwnProperty(key))
            {
               offers[key] = result.length;
               result.push(row);
               continue;
            }
            var index:int = offers[key];
            var old:ShopVo = result[index];
            if(row.num > old.num || (row.num == old.num && row.id < old.id)) result[index] = row;
         }
         // Put the three ticket exchanges together on page one, rare ticket first.
         newShopVos = new Vector.<ShopVo>();
         for each(var ticket:int in [105300032,105300030,105300027])
            for each(row in result) if(int(row.changeID) == ticket) newShopVos.push(row);
         for each(row in result)
            if([105300032,105300030,105300027].indexOf(int(row.changeID)) < 0) newShopVos.push(row);
      }

      private function hasDungeon(param1:ShopVo) : Boolean
      {
         var _loc3_:LevelConfigVO = null;
         var _loc7_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:int = 1;
         if(param1.visibleAfterDungeonId != "-1")
         {
            _loc5_ = param1.visibleAfterDungeonId.split(";");
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length)
            {
               _loc3_ = LevelModelManager.getIns().getLevelByID(_loc5_[_loc8_]);
               if(_loc3_.passNum > 0)
               {
                  _loc7_ = true;
               }
               _loc8_++;
            }
         }
         if(param1.hideAfterDungeonId != -1)
         {
            _loc3_ = LevelModelManager.getIns().getLevelByID(param1.hideAfterDungeonId);
            if(_loc3_.passNum > 0)
            {
               _loc6_ = true;
            }
         }
         if(param1.visibleAfterDungeonId == "-1" && param1.hideAfterDungeonId == -1)
         {
            _loc2_ = true;
         }
         if(_loc2_ == true)
         {
            return true;
         }
         if(_loc6_ == true)
         {
            return false;
         }
         if(_loc7_ == true)
         {
            return true;
         }
         return false;
      }
      
      private function selectRoleFashion(param1:Vector.<ShopVo>, param2:ShopVo) : void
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
      
      public function getShopVosByArray(param1:Array) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:ShopVo = null;
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < shopVos.length)
         {
            _loc4_ = shopVos[_loc5_];
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               if(_loc4_.id == param1[_loc3_])
               {
                  _loc2_.push(_loc4_);
               }
               _loc3_++;
            }
            _loc5_++;
         }
         return _loc2_;
      }
   }
}

