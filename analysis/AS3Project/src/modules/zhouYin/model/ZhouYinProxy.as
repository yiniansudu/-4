package modules.zhouYin.model
{
   import models.managers.BuffSceneManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ZhouYinVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class ZhouYinProxy extends RequestProxy
   {
      
      public static const NAME:String = "ZhouYinProxy";
      
      public function ZhouYinProxy(param1:String = null, param2:Object = null)
      {
         super("ZhouYinProxy",param2);
      }
      
      public static function get datas() : Array
      {
         var _loc5_:ZhouYinVo = null;
         var _loc6_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc1_:Array = [];
         LocalHold.showMsg("[ZYCHK] D1 data-begin");
         var _loc7_:Array = Unify.vos("ZhouYin.xml");
         LocalHold.showMsg("[ZYCHK] D2 config-count=" + (_loc7_ ? _loc7_.length : -1));
         Unify.arraySortByParam(_loc7_,"id");
         LocalHold.showMsg("[ZYCHK] D3 config-sorted");
         var _loc4_:Object = {};
         var _loc2_:Vector.<ItemVo> = Unify.currPlayer.zhouYinBag.itemVos;
         LocalHold.showMsg("[ZYCHK] D4 bag-count=" + (_loc2_ ? _loc2_.length : -1));
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc6_];
            _loc5_ = Unify.vo(_loc3_.id,"ZhouYin.xml");
            if(_loc5_ && _loc5_.is2pShow != 1)
            {
               _loc1_.push(_loc5_);
               _loc4_[_loc5_.series] = true;
            }
            _loc6_++;
         }
         _loc3_ = Unify.currPlayer.p1.equipments.zhouYin;
         if(_loc3_)
         {
            _loc5_ = Unify.vo(_loc3_.id,"ZhouYin.xml");
            if(_loc5_ && _loc5_.is2pShow != 1)
            {
               _loc1_.push(_loc5_);
               _loc4_[_loc5_.series] = true;
            }
         }
         if(Unify.hasP2)
         {
            _loc3_ = Unify.currPlayer.p2.equipments.zhouYin;
            if(_loc3_)
            {
               _loc5_ = Unify.vo(_loc3_.id,"ZhouYin.xml");
               if(_loc5_ && _loc5_.is2pShow != 1)
               {
                  _loc1_.push(_loc5_);
                  _loc4_[_loc5_.series] = true;
               }
            }
         }
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc6_];
            if(_loc5_.isOpen)
            {
               if(_loc5_.id == _loc5_.originalZhouYinId)
               {
                  if(!_loc4_[_loc5_.series])
                  {
                     if(_loc5_.is2pShow != 1)
                     {
                        _loc1_.push(_loc5_);
                        _loc4_[_loc5_.series] = true;
                     }
                  }
               }
            }
            _loc6_++;
         }
         LocalHold.showMsg("[ZYCHK] D5 result-count=" + _loc1_.length);
         return _loc1_;
      }
      
      public static function checkPNum(param1:ZhouYinVo) : int
      {
         var _loc3_:ItemVo = Unify.currPlayer.p1.equipments.zhouYin;
         var _loc2_:int = 0;
         if(_loc3_ && _loc3_.id == param1.id)
         {
            _loc2_ = 1;
         }
         else if(Unify.hasP2)
         {
            _loc3_ = Unify.currPlayer.p2.equipments.zhouYin;
            if(_loc3_ && _loc3_.id == param1.id)
            {
               _loc2_ = 2;
            }
         }
         _loc3_ = findBagItemBySeries(param1.series);
         if(_loc3_)
         {
            _loc2_ = 3;
         }
         return _loc2_;
      }
      
      public static function findBagItemBySeries(param1:Number) : ItemVo
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc4_:Vector.<ItemVo> = Unify.currPlayer.zhouYinBag.itemVos;
         if(!_loc4_)
         {
            return null;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            if(_loc2_ && _loc2_.orgData && Number(_loc2_.orgData.series) == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public static function checkRedPoint(param1:ZhouYinVo = null) : Boolean
      {
         var _loc4_:* = null;
         var _loc5_:int = 0;
         var _loc3_:* = null;
         var _loc2_:Array = datas;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            if(param1)
            {
               _loc3_ = param1;
            }
            if(checkPNum(_loc3_) <= 0)
            {
               return Unify.getItemNumById(_loc3_.itemId) >= _loc3_.num;
            }
            if(_loc3_.nextZhouYin > 0)
            {
               _loc3_ = Unify.vo(_loc3_.nextZhouYin,"ZhouYin.xml");
               return Unify.getItemNumById(_loc3_.itemId) >= _loc3_.num;
            }
            _loc5_++;
         }
         return false;
      }
      
      public function active(param1:Object) : void
      {
         this.sendMessage("scene.equipHandler.upZhouYinLv",activeBack,param1);
      }
      
      protected function activeBack(param1:Object) : void
      {
         LocalHold.showMsg("[ZYCHK] active-back code=" + param1.code + " id=" + (param1.zhouYin ? param1.zhouYin.id : -1));
         var _loc2_:Array = [{
            "id":param1.itemId,
            "num":param1.needNum
         }];
         var _loc3_:Object = param1.zhouYin || param1.equipZhouYin;
         this.pushItem(_loc3_,param1.pNum);
         this.updateSaveData({"removeItems":_loc2_});
         if(param1.buffs)
         {
            BuffSceneManager.getIns().data = param1;
         }
         facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function equip(param1:Object) : void
      {
         this.sendMessage("scene.equipHandler.equipZhouYin",equipBack,param1);
      }
      
      protected function equipBack(param1:Object) : void
      {
         var _loc2_:ItemVo = null;
         var _loc3_:ItemVo = null;
         if(param1.equipZhouYin)
         {
            if(param1.oldEquipId)
            {
               _loc2_ = new ItemVo();
               if(param1.pNum == 1)
               {
                  _loc2_.buildFromObject(Unify.currPlayer.p1.equipments.zhouYin.orgData);
               }
               else
               {
                  _loc2_.buildFromObject(Unify.currPlayer.p2.equipments.zhouYin.orgData);
               }
               Unify.currPlayer.removeBodyById(_loc2_.id,param1.pNum);
               Unify.currPlayer.zhouYinBag.addItem(_loc2_);
            }
            _loc3_ = new ItemVo();
            _loc3_.buildFromObject(param1.equipZhouYin);
            Unify.currPlayer.addBodyItemByVo(_loc3_,param1.pNum);
            Unify.currPlayer.zhouYinBag.removeItem(_loc3_);
         }
         else
         {
            _loc3_ = new ItemVo();
            _loc3_.buildFromObject(param1.zhouYin);
            Unify.currPlayer.removeBodyById(_loc3_.id,param1.pNum);
            Unify.currPlayer.zhouYinBag.addItem(_loc3_);
         }
         if(param1.buffs)
         {
            BuffSceneManager.getIns().data = param1;
         }
         facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function pushItem(param1:Object, param2:int) : void
      {
         var _loc4_:ItemVo = Unify.currPlayer.p1.equipments.zhouYin;
         var _loc3_:int = 0;
         if(_loc4_ && _loc4_.entityId == param1.entityId)
         {
            Unify.currPlayer.removeBodyById(_loc4_.id,param2);
            _loc4_.buildFromObject(param1);
            Unify.currPlayer.addBodyItemByVo(_loc4_,param2);
            _loc3_ = 1;
         }
         else if(Unify.hasP2)
         {
            _loc4_ = Unify.currPlayer.p2.equipments.zhouYin;
            if(_loc4_ && _loc4_.entityId == param1.entityId)
            {
               Unify.currPlayer.removeBodyById(_loc4_.id,param2);
               _loc4_.buildFromObject(param1);
               Unify.currPlayer.addBodyItemByVo(_loc4_,param2);
               _loc3_ = 1;
            }
         }
         if(Unify.currPlayer.zhouYinBag.hasItemByEntityId(param1.entityId))
         {
            Unify.currPlayer.zhouYinBag.updateItemByObject(param1);
            _loc3_ = 1;
         }
         if(_loc3_ == 0)
         {
            _loc4_ = new ItemVo();
            _loc4_.buildFromObject(param1);
            Unify.currPlayer.zhouYinBag.addItem(_loc4_);
            _loc3_ = 0;
         }
         var _loc5_:Array = ["恭喜你激活成功","恭喜你进阶成功"];
         this.alert(0,_loc5_[_loc3_]);
      }
   }
}

