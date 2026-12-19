package modules.personalShow.model
{
   import com.game.utils.Singleton;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.horse.HorseListVo;
   import models.vo.pet.PetListVo;
   import models.vo.players.BagVO;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingListVo;
   
   public class PSDataManager extends Singleton
   {
      
      public static const NO_ACTIVITY:String = "no activity";
      
      private var array:Array;
      
      private var uid:Number;
      
      private var rid:String;
      
      private var fashionsBag:BagVO;
      
      private var magicweaponsBag:BagVO;
      
      private var titleBag:BagVO;
      
      private var petListVo:PetListVo;
      
      private var horseListVo:HorseListVo;
      
      private var wingListVo:WingListVo;
      
      private var personData:Object = {};
      
      private var _likeUid:Object = {};
      
      private var _hideList:Array = [];
      
      public var criticism:Object = {
         "like":0,
         "hate":0
      };
      
      public function PSDataManager()
      {
         super();
      }
      
      public static function getIns() : PSDataManager
      {
         return Singleton.getIns(PSDataManager);
      }
      
      public function get hideList() : Array
      {
         return _hideList;
      }
      
      public function set hideList(param1:Array) : void
      {
         _hideList = param1;
      }
      
      public function get likeUid() : Object
      {
         return _likeUid;
      }
      
      public function set likeUid(param1:Object) : void
      {
         _likeUid = param1;
      }
      
      public function pushPersonData(param1:Object) : void
      {
         if(param1 && param1.uid)
         {
            personData[param1.uid + "-" + param1.rid] = param1;
         }
      }
      
      public function getPersonData(param1:*, param2:String, param3:int) : Object
      {
         var _loc5_:String = param1 + "-" + param2;
         var _loc4_:Object = personData[_loc5_];
         if(_loc4_)
         {
            if(param3 == 1)
            {
               _loc4_.info.p1 && (_loc4_.data = _loc4_.info.p1);
            }
            else if(param3 == 2)
            {
               _loc4_.info.p2 && (_loc4_.data = _loc4_.info.p2);
            }
            _loc4_.info;
         }
         return _loc4_;
      }
      
      public function initData(param1:Object) : void
      {
         LocalHold.showMsg("子类2");
         array = [];
         LocalHold.showMsg("子类2");
         var user:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         LocalHold.showMsg("子类2");
         wingListVo = user.wingListVo;
         LocalHold.showMsg("子类32");
         magicweaponsBag = user.equipsBag;
         LocalHold.showMsg("子类24");
         fashionsBag = user.fashionsBag;
         LocalHold.showMsg("子类25");
         horseListVo = user.horseListVo;
         LocalHold.showMsg("子类26");
         petListVo = user.petListVo;
         LocalHold.showMsg("子类27");
         titleBag = user.titleBag;
         LocalHold.showMsg("子类28");
         array.push(titleBag);
         array.push(wingListVo);
         array.push(magicweaponsBag);
         array.push(petListVo);
         array.push(horseListVo);
         array.push(fashionsBag);
         removeSameObject();
         LocalHold.showMsg("子类289");
      }
      
      private function addBodyData(param1:Object) : void
      {
         var _loc2_:Equipment = null;
         var _loc3_:Object = null;
         var _loc4_:ItemVo = null;
         trace(param1);
         if(param1)
         {
            _loc2_ = new Equipment();
            _loc3_ = param1.amulet;
            if(_loc3_)
            {
               _loc4_ = new ItemVo();
               _loc4_.buildFromObject(_loc3_);
               magicweaponsBag.addItem(_loc4_);
            }
            _loc3_ = param1.suit;
            if(_loc3_)
            {
               _loc4_ = new ItemVo();
               _loc4_.buildFromObject(_loc3_);
               fashionsBag.addItem(_loc4_);
            }
            _loc3_ = param1.fashionWeapon;
            if(_loc3_)
            {
               _loc4_ = new ItemVo();
               _loc4_.buildFromObject(_loc3_);
               fashionsBag.addItem(_loc4_);
            }
         }
      }
      
      private function removeSameObject() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:Object = {};
         _loc3_ = 0;
         while(_loc3_ < fashionsBag.itemVos.length)
         {
            _loc2_ = fashionsBag.itemVos[_loc3_];
            if(_loc1_[_loc2_.id])
            {
               fashionsBag.removeItemByEntityId(_loc2_.entityId);
               _loc3_--;
            }
            else
            {
               _loc1_[_loc2_.id] = _loc2_;
            }
            _loc3_++;
         }
      }
      
      private function getItems(param1:Object) : Object
      {
         var _loc2_:Array = [];
         for(var _loc3_ in param1)
         {
            if(isNaN(param1[_loc3_]))
            {
               _loc2_.push(param1[_loc3_]);
            }
         }
         return {"items":_loc2_};
      }
      
      private function removeP2Data(param1:BagVO) : void
      {
         var _loc3_:ItemVo = null;
         var _loc2_:Array = [];
         var _loc4_:IIterator = param1.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc3_ = _loc4_.next() as ItemVo;
         }
         while(_loc2_.length > 0)
         {
            _loc3_ = _loc2_.splice(0,1)[0];
            param1.removeItem(_loc3_);
         }
      }
      
      private function getMyBagHandler(param1:BagVO, param2:BagVO) : BagVO
      {
         var _loc3_:ItemVo = null;
         var _loc4_:IIterator = param2.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc3_ = _loc4_.next() as ItemVo;
         }
         return param1;
      }
      
      public function getBag(param1:int) : Object
      {
         return array[param1];
      }
      
      public function getLike(param1:Number) : int
      {
         var _loc2_:Object = personData[param1 + "-" + rid];
         var _loc3_:int = 0;
         return int(LocalServerMethod.curSave.criticism.like || 0);
      }
      
      public function pushLike(param1:Object) : void
      {
         _likeUid = param1.likeUid;
         var _loc2_:Object = personData[uid + "-" + rid];
         if(_loc2_)
         {
            _loc2_.criticism = param1.criticism;
         }
      }
      
      public function clear() : void
      {
         personData = {};
      }
   }
}

