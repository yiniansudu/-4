package viewers.container
{
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import viewers.entitys.others.BattleItemEntity;
   
   public class MushanshangBattleMap extends BattleMap
   {
      
      private var _items:Vector.<BattleItemEntity>;
      
      public function MushanshangBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         if(this._levInfo.difficult == 1)
         {
            _items = BattleModelManager.getIns().getItemsrByItemId(1183);
            _items = _items.concat(BattleModelManager.getIns().getItemsrByItemId(1184));
            _items = _items.concat(BattleModelManager.getIns().getItemsrByItemId(1185));
            _items = _items.concat(BattleModelManager.getIns().getItemsrByItemId(1186));
         }
         else
         {
            _items = BattleModelManager.getIns().getItemsrByItemId(1179);
            _items = _items.concat(BattleModelManager.getIns().getItemsrByItemId(1180));
            _items = _items.concat(BattleModelManager.getIns().getItemsrByItemId(1181));
            _items = _items.concat(BattleModelManager.getIns().getItemsrByItemId(1182));
         }
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.onEnter(param1);
         if(_items)
         {
            _loc2_ = 0;
            while(_loc2_ < _items.length)
            {
               if(_items[_loc2_].isDie || _items[_loc2_].deleted)
               {
                  _items.splice(_loc2_,1);
                  break;
               }
               _loc2_++;
            }
            if(_items.length == 0)
            {
               _items = null;
               this.creteExitGateway();
            }
         }
      }
   }
}

