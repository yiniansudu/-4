package models.vo.players
{
   import com.game.utils.VoBasic;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import modules.backPack.model.BackpackModelManager;
   import modules.utils.Unify;
   
   public class BagVO extends VoBasic
   {
      
      public var itemCount:int;
      
      public var items:Array;
      
      private var _itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      private var _iterator:IIterator;
      
      public function BagVO()
      {
         super();
         _iterator = new ItemVosIterator(_itemVos);
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:ItemVo = null;
         if(!param1)
         {
            return;
         }
         if(param1.hasOwnProperty("items") == false)
         {
            itemCount = param1.itemCount;
            return;
         }
         super.buildFromObject(param1);
         if(param1.items)
         {
            _loc5_ = 0;
            while(_loc5_ < param1.items.length)
            {
               _loc3_ = param1.items[_loc5_];
               _loc4_ = new ItemVo();
               _loc4_.buildFromObject(_loc3_);
               _itemVos.push(_loc4_);
               _loc5_++;
            }
         }
         else
         {
            for(var _loc2_ in param1.items)
            {
               _loc3_ = param1.items[_loc2_];
               _loc4_ = new ItemVo();
               _loc4_.buildFromObject(_loc3_);
               _itemVos.push(_loc4_);
            }
         }
         removeNoConifg();
         startSort();
      }
      
      private function removeNoConifg() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:int = 0;
      }
      
      public function get itemVos() : Vector.<ItemVo>
      {
         return _itemVos;
      }
      
      public function addItem(param1:ItemVo) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:String = param1.id.toString().substr(0,1);
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc2_ == "1" || _loc2_ == "8")
            {
               if(_loc3_.id == param1.id)
               {
                  _loc3_.count += param1.count;
                  _loc3_.isNew = param1.isNew;
                  return;
               }
            }
            _loc4_++;
         }
         _itemVos.push(param1);
         startSort();
      }
      
      private function startSort() : void
      {
         _itemVos.sort((function():*
         {
            var onSort:Function;
            return onSort = function(param1:ItemVo, param2:ItemVo):int
            {
               var _loc3_:int = ItemVoManager.getIns().getPropQuality(param1.id);
               var _loc4_:int = ItemVoManager.getIns().getPropQuality(param2.id);
               if(param1.bagOrder >= 0 && param2.bagOrder >= 0)
               {
                  return param1.bagOrder - param2.bagOrder;
               }
               if(param1.bagOrder >= 0)
               {
                  return -1;
               }
               if(param2.bagOrder >= 0)
               {
                  return 1;
               }
               if(_loc3_ == _loc4_)
               {
                  return param1.id - param2.id;
               }
               return _loc4_ - _loc3_;
            };
         })());
      }
      
      public function removeItem(param1:ItemVo) : ItemVo
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:String = param1.id.toString().substr(0,1);
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc3_.id == param1.id)
            {
               if(param1.count == -1)
               {
                  _loc3_.count = 0;
               }
               else
               {
                  _loc3_.count -= param1.count;
               }
               if(_loc3_.count <= 0)
               {
                  _itemVos.splice(_loc4_,1);
               }
               else if(_loc2_ != "1" && _loc2_ != "8")
               {
                  _itemVos.splice(_loc4_,1);
               }
               return _loc3_;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc3_.entityId && _loc3_.entityId == param1.entityId)
            {
               _itemVos.splice(_loc4_,1);
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function addItemById(param1:int, param2:int = 1) : void
      {
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.id = param1;
         _loc3_.count = param2;
         addItem(_loc3_);
      }
      
      public function removeItemById(param1:int, param2:int = 1) : ItemVo
      {
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.id = param1;
         _loc3_.count = param2;
         return removeItem(_loc3_);
      }
      
      public function removeItemByEntityId(param1:String, param2:int = 1) : ItemVo
      {
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.entityId = param1;
         _loc3_.count = param2;
         return removeItem(_loc3_);
      }
      
      public function removeNoEnteyItemById(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < _itemVos.length)
         {
            _loc2_ = _itemVos[_loc3_];
            if(_loc2_.id == param1)
            {
               if(_loc2_.entityId == null)
               {
                  _itemVos.splice(_loc3_,1);
                  return;
               }
            }
            _loc3_++;
         }
      }
      
      public function hasItemById(param1:int) : ItemVo
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < _itemVos.length)
         {
            _loc2_ = _itemVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_.clone;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getItemLowById(param1:int) : ItemVo
      {
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc3_:Object = null;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _itemVos.length)
         {
            _loc4_ = _itemVos[_loc5_];
            if(_loc4_.id == param1)
            {
               _loc3_ = _loc4_.cloneToObject();
               _loc3_.fight = BackpackModelManager.getIns().getObjectFightPower(_loc3_);
               _loc2_.push(_loc3_);
            }
            _loc5_++;
         }
         if(_loc2_.length > 0)
         {
            Unify.arraySortByParam(_loc2_,"fight");
            _loc4_ = new ItemVo(param1,1);
            _loc4_.buildFromObject(_loc2_[0]);
            return _loc4_;
         }
         return null;
      }
      
      public function getItemNumById(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc3_.id === param1)
            {
               _loc2_ += _loc3_.count;
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getFmAndFzById(param1:int, param2:int = 1) : Object
      {
         var _loc4_:* = 0;
         var _loc3_:int = this.getItemNumById(param1);
         if(param2 > _loc3_)
         {
            _loc4_ = 16711680;
         }
         else
         {
            _loc4_ = 16777215;
         }
         return {
            "show":_loc3_ + "/" + param2,
            "color":_loc4_
         };
      }
      
      public function hasItemByEntityId(param1:String) : ItemVo
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < _itemVos.length)
         {
            _loc2_ = _itemVos[_loc3_];
            if(_loc2_.entityId == param1)
            {
               return _loc2_.clone;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getItemByPropType(param1:int) : Vector.<ItemVo>
      {
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc2_:PropVo = null;
         var _loc3_:Vector.<ItemVo> = new Vector.<ItemVo>();
         _loc5_ = 0;
         while(_loc5_ < _itemVos.length)
         {
            _loc4_ = _itemVos[_loc5_];
            _loc2_ = ItemVoManager.getIns().getPropVoById(_loc4_.id);
            if(!_loc2_)
            {
               trace("getItemByPropType","propType=" + param1,"id=" + _loc4_.id,_loc2_);
            }
            if(_loc2_.propType == param1)
            {
               _loc3_.push(_loc4_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function updateItemByObject(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         _loc3_ = 0;
         while(_loc3_ < _itemVos.length)
         {
            _loc2_ = _itemVos[_loc3_];
            if(_loc2_.entityId == param1.entityId)
            {
               _loc2_.buildFromObject(param1);
            }
            _loc3_++;
         }
      }
      
      public function get hasEmptyNum() : int
      {
         return itemCount - itemVos.length;
      }
      
      public function get iterator() : IIterator
      {
         return _iterator;
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import models.vo.players.ItemVo;

class ItemVosIterator implements IIterator
{
   
   private var _index:uint = 0;
   
   private var _collection:Vector.<ItemVo>;
   
   public function ItemVosIterator(param1:Vector.<ItemVo>)
   {
      super();
      _collection = param1;
      reset();
   }
   
   public function hasNext() : Boolean
   {
      return _index < _collection.length && _collection.length > 0;
   }
   
   public function next() : Object
   {
      return _collection[_index++];
   }
   
   public function reset() : void
   {
      _index = 0;
   }
}
