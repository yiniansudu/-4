package modules.wardRobe.model
{
   import com.game.utils.Singleton;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import models.managers.ClickRoleHead;
   import models.managers.LevelModelManager;
   import models.vo.UserVO;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.WardRobeVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingItemVo;
   import models.vo.wing.WingListVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class WardRobeManager extends Singleton
   {
      
      private var wardRobe:Object = {};
      
      public function WardRobeManager()
      {
         super();
      }
      
      public static function getIns() : WardRobeManager
      {
         return Singleton.getIns(WardRobeManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("wardRobe"))
         {
            wardRobe = param1.wardRobe;
         }
      }
      
      public function get wardRobeData() : Object
      {
         return wardRobe;
      }
      
      public function addActive(param1:Object) : void
      {
         var _loc3_:Object = null;
         if(param1.hasOwnProperty("wardRobe"))
         {
            _loc3_ = param1.wardRobe;
            for(var _loc2_ in _loc3_)
            {
               wardRobe[_loc2_] = _loc3_;
            }
         }
      }
      
      public function hasActiveById(param1:int) : Boolean
      {
         return wardRobe[param1];
      }
      
      public function hasPutonById(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = ClickRoleHead.userVo.equipments.wardRobe;
         _loc2_ = _loc2_.concat(ClickRoleHead.userVo.equipments.wardRobeTwo);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(param1 == _loc2_[_loc3_])
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getVosByIndex(param1:int) : Array
      {
         if(param1 == 0)
         {
            return getShowFashionIds(ClickRoleHead.userVo);
         }
         if(param1 == 1)
         {
            return getShowEquipmentIds(ClickRoleHead.userVo);
         }
         if(param1 == 2)
         {
            return getShowWingIds(ClickRoleHead.userVo);
         }
         if(param1 == 3)
         {
            return getShowTitleIds();
         }
         return getShowActives();
      }
      
      public function getShowActives() : Array
      {
         var _loc5_:int = 0;
         var _loc4_:WardRobeVo = null;
         var _loc2_:Array = Unify.vos("WardRobe.xml");
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_];
            for(var _loc1_ in wardRobe)
            {
               if(_loc4_.id == Number(_loc1_))
               {
                  _loc3_.push(_loc4_);
               }
            }
            _loc5_++;
         }
         Unify.arraySortByParam(_loc3_,"order");
         return _loc3_;
      }
      
      public function getShowFashionIds(param1:UserVO) : Array
      {
         var _loc6_:int = 0;
         var _loc5_:WardRobeVo = null;
         var _loc2_:int = Unify.getRoleFrame(param1.charID);
         var _loc3_:Array = Unify.vos("WardRobe.xml");
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_];
            if(_loc5_.type == "fashion")
            {
               if(_loc5_.roleConditions == _loc2_)
               {
                  _loc4_.push(_loc5_);
               }
            }
            _loc6_++;
         }
         Unify.arraySortByParam(_loc4_,"order");
         return _loc4_;
      }
      
      public function fashionCanActive(param1:int) : Boolean
      {
         var _loc9_:ItemVo = null;
         var _loc8_:int = 0;
         var _loc4_:FashionVo = null;
         var _loc2_:BagVO = ClickRoleHead.playerInfo.fashionsBag;
         var _loc6_:IIterator = _loc2_.iterator;
         var _loc7_:FashionVo = ItemVoManager.getIns().getFashionVoById(param1);
         _loc6_.reset();
         var _loc3_:Vector.<ItemVo> = new Vector.<ItemVo>();
         while(_loc6_.hasNext())
         {
            _loc9_ = _loc6_.next() as ItemVo;
            _loc3_.push(_loc9_);
         }
         var _loc5_:UserVO = ClickRoleHead.userVo;
         _loc3_ = _loc3_.concat(_loc5_.equipments.fashions);
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc9_ = _loc3_[_loc8_];
            _loc4_ = ItemVoManager.getIns().getFashionVoById(_loc9_.id);
            if(_loc9_.time == -1)
            {
               if(_loc4_.originalFashionId == _loc7_.originalFashionId)
               {
                  return true;
               }
            }
            _loc8_++;
         }
         return false;
      }
      
      public function getShowTitleIds() : Array
      {
         var _loc4_:int = 0;
         var _loc3_:WardRobeVo = null;
         var _loc1_:Array = Unify.vos("WardRobe.xml");
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc4_];
            if(_loc3_.type == "title")
            {
               _loc2_.push(_loc3_);
            }
            _loc4_++;
         }
         Unify.arraySortByParam(_loc2_,"order");
         return _loc2_;
      }
      
      public function getShowWingIds(param1:UserVO) : Array
      {
         var _loc8_:int = 0;
         var _loc7_:WardRobeVo = null;
         var _loc2_:int = Unify.getRoleFrame(param1.charID);
         var _loc3_:Array = Unify.vos("WardRobe.xml");
         var _loc6_:Array = [];
         var _loc5_:Array = [];
         var _loc4_:WingListVo = ClickRoleHead.playerInfo.wingListVo;
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc7_ = _loc3_[_loc8_];
            if(_loc7_.type == "wing")
            {
               _loc5_.push(_loc7_);
            }
            _loc8_++;
         }
         Unify.arraySortByParam(_loc5_,"order");
         return _loc5_;
      }
      
      private function getBodyWingFacades(param1:UserVO) : Array
      {
         var _loc2_:WingItemVo = null;
         var _loc3_:Array = [];
         if(param1)
         {
            _loc2_ = WingItemVo(param1.equipments.wing);
            if(_loc2_)
            {
            }
         }
         return _loc3_;
      }
      
      public function getShowEquipmentIds(param1:UserVO) : Array
      {
         var _loc8_:int = 0;
         var _loc7_:WardRobeVo = null;
         var _loc3_:int = Unify.getRoleFrame(param1.charID);
         var _loc5_:Array = Unify.vos("WardRobe.xml");
         Unify.arraySortByParam(_loc5_,"dungeonId");
         var _loc4_:Array = [];
         var _loc2_:Object = {};
         var _loc6_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc7_ = _loc5_[_loc8_];
            if(_loc7_.dungeonId >= 1)
            {
               if(LevelModelManager.getIns().getLevelByID(_loc7_.dungeonId).passNum > 0)
               {
                  if(_loc7_.roleConditions == _loc3_)
                  {
                     _loc6_.push(_loc7_);
                  }
               }
            }
            _loc8_++;
         }
         Unify.arraySortByParam(_loc6_,"order");
         return _loc6_;
      }
      
      public function inBodyWardBore(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:UserVO = ClickRoleHead.userVo;
         var _loc2_:Array = ClickRoleHead.heart == 0 ? _loc3_.equipments.wardRobe : _loc3_.equipments.wardRobeTwo;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(param1 == _loc2_[_loc4_])
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function inBodyWardBoreByPart(param1:String) : int
      {
         var _loc3_:UserVO = ClickRoleHead.userVo;
         return int(_loc3_.equipments[param1]);
      }
      
      public function getPartByHeart(param1:String) : String
      {
         var _loc2_:Array = param1.split(";");
         return _loc2_.length == 1 ? _loc2_[0] : _loc2_[ClickRoleHead.heart];
      }
      
      public function checkPartAndHeart(param1:String) : Boolean
      {
         if(param1.search("Two") == -1 && ClickRoleHead.heart == 0)
         {
            return true;
         }
         if(param1.search("Two") > 0 && ClickRoleHead.heart == 1)
         {
            return true;
         }
         CreateComponent.createAutoWarnBar(Unify.tip(185));
         return false;
      }
   }
}

