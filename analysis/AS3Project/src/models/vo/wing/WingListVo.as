package models.vo.wing
{
   import com.game.utils.VoBasic;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   
   public class WingListVo extends VoBasic
   {
      
      public var p1:Vector.<WingItemVo> = new Vector.<WingItemVo>();
      
      public var p2:Vector.<WingItemVo> = new Vector.<WingItemVo>();
      
      public function WingListVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(param1.p1)
         {
            p1 = new Vector.<WingItemVo>();
            pushList(param1.p1,p1);
         }
         if(param1.p2)
         {
            p2 = new Vector.<WingItemVo>();
            pushList(param1.p2,p2);
         }
      }
      
      private function pushList(param1:Object, param2:Vector.<WingItemVo>) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:WingItemVo = null;
         if(param1.length >= 1)
         {
            _loc5_ = 0;
            while(_loc5_ < param1.length)
            {
               _loc4_ = param1[_loc5_];
               _loc3_ = new WingItemVo();
               _loc3_.buildFromObject(_loc4_);
               _loc3_.id > 1 && param2.push(_loc3_);
               _loc5_++;
            }
         }
         else
         {
            _loc3_ = new WingItemVo();
            _loc3_.buildFromObject(param1);
            _loc3_.id > 1 && param2.push(_loc3_);
         }
      }
      
      public function get currentList() : Vector.<WingItemVo>
      {
         var _loc1_:int = UserModelManager.getIns().getCurretPlayerInfo().pNum;
         if(_loc1_ == 1)
         {
            return p1;
         }
         return p2;
      }
      
      public function changeStatus(param1:Object) : void
      {
         var _loc3_:Equipment = null;
         var _loc2_:WingItemVo = null;
         var _loc4_:int = 0;
         if(param1.pNum == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1.equipments;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p2.equipments;
         }
         _loc4_ = 0;
         while(_loc4_ < currentList.length)
         {
            _loc2_ = currentList[_loc4_];
            if(_loc2_.status > 0)
            {
               _loc3_.removeItem(_loc2_);
               removeUserChildrenItem(_loc2_,param1.pNum);
               _loc2_.status = 0;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < currentList.length)
         {
            _loc2_ = currentList[_loc4_];
            if(param1.wingId == _loc2_.id)
            {
               _loc2_.status = param1.status;
               if(param1.status > 0)
               {
                  _loc3_.addItem(_loc2_);
                  addUserChildrenItem(_loc2_,param1.pNum);
               }
            }
            _loc4_++;
         }
      }
      
      private function addUserChildrenItem(param1:ItemVo, param2:int) : void
      {
         var _loc3_:Equipment = null;
         if(param2 == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1.children.equipments;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p2.children.equipments;
         }
         if(_loc3_)
         {
            _loc3_.addItem(param1);
         }
         _loc3_ = null;
         if(param2 == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1.children2.equipments;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p2.children2.equipments;
         }
         if(_loc3_)
         {
            _loc3_.addItem(param1);
         }
      }
      
      private function removeUserChildrenItem(param1:ItemVo, param2:int) : void
      {
         var _loc3_:Equipment = null;
         if(param2 == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1.children.equipments;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p2.children.equipments;
         }
         if(_loc3_)
         {
            _loc3_.removeItem(param1);
         }
         _loc3_ = null;
         if(param2 == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1.children2.equipments;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p2.children2.equipments;
         }
         if(_loc3_)
         {
            _loc3_.removeItem(param1);
         }
      }
      
      public function changeWingItemVo(param1:Object) : void
      {
         var _loc2_:WingItemVo = getWingItemVoById(param1.wing.id);
         _loc2_.buildFromObject(param1.wing);
      }
      
      public function pushWingItemVo(param1:Object) : void
      {
         if(p1 == null)
         {
            p1 = new Vector.<WingItemVo>();
         }
         pushList(param1.wing1,p1);
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            if(p2 == null)
            {
               p2 = new Vector.<WingItemVo>();
            }
            pushList(param1.wing2,p2);
         }
      }
      
      public function setChangeWingItemVo(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc2_:WingVo = null;
         var _loc3_:Equipment = null;
         var _loc5_:WingItemVo = new WingItemVo();
         _loc5_.buildFromObject(param1.wing);
         var _loc4_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < currentList.length)
         {
            _loc2_ = ItemVoManager.getIns().getWingVoById(currentList[_loc6_].id);
            if(_loc5_.id == _loc2_.nextWingId)
            {
               _loc4_ = _loc2_.id;
               currentList.splice(_loc6_,1,_loc5_);
               break;
            }
            _loc6_++;
         }
         if(param1.pNum == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1.equipments;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p2.equipments;
         }
         if(_loc3_.wing)
         {
            if(_loc4_ == _loc3_.wing.id)
            {
               _loc3_.wing = _loc5_.clone;
               if(param1.pNum == 1)
               {
                  _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1.children.equipments;
               }
               else
               {
                  _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p2.children.equipments;
               }
               if(_loc3_)
               {
                  _loc3_.wing = _loc5_.clone;
               }
            }
         }
      }
      
      public function getWingItemVoById(param1:int) : WingItemVo
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < currentList.length)
         {
            if(param1 == currentList[_loc2_].id)
            {
               return currentList[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function setActivateFace(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:WingItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < currentList.length)
         {
            if(param1.wingId == currentList[_loc3_].id)
            {
               _loc2_ = currentList[_loc3_];
               _loc2_.faceList.push(param1.face);
               break;
            }
            _loc3_++;
         }
      }
      
      public function setChangeFace(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:WingItemVo = null;
         var _loc3_:Equipment = null;
         var _loc2_:Equipment = null;
         _loc5_ = 0;
         while(_loc5_ < currentList.length)
         {
            if(param1.wingId == currentList[_loc5_].id)
            {
               _loc4_ = currentList[_loc5_];
               _loc4_.face = param1.face;
               break;
            }
            _loc5_++;
         }
         if(param1.pNum == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1.equipments;
            if(UserModelManager.hasOpenProfession(UserModelManager.getIns().getCurretPlayerInfo().p1.charID))
            {
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().p1.children.equipments;
            }
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p2.equipments;
            if(UserModelManager.hasOpenProfession(UserModelManager.getIns().getCurretPlayerInfo().p2.charID))
            {
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().p2.children.equipments;
            }
         }
         if(_loc3_.wing)
         {
            if(param1.wingId == _loc3_.wing.id)
            {
               _loc3_.wing.face = param1.face;
            }
         }
         if(_loc2_ && _loc2_.wing)
         {
            if(param1.wingId == _loc2_.wing.id)
            {
               _loc2_.wing.face = param1.face;
            }
         }
      }
   }
}

