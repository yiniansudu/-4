package modules.unionDecorate.model
{
   import com.game.utils.Singleton;
   import models.configs.DecorConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.WoodShopVo;
   import modules.union.model.UnionModelManager;
   
   public class UnionDecModelManager extends Singleton
   {
      
      public var decorationList:Object = {};
      
      public var curDecoration:Object = {};
      
      public var startDeList:Array = [];
      
      public function UnionDecModelManager()
      {
         super();
      }
      
      public static function getIns() : UnionDecModelManager
      {
         return Singleton.getIns(UnionDecModelManager);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:Object = null;
         if(param1.hasOwnProperty("decorationList"))
         {
            decorationList = param1.decorationList;
         }
         if(param1.hasOwnProperty("curDecoration"))
         {
            curDecoration = {};
            for(var _loc2_:String in param1.curDecoration)
            {
               _loc3_ = param1.curDecoration[_loc2_];
               curDecoration[_loc3_.itemId] = _loc3_;
            }
         }
         if(param1.hasOwnProperty("startDeList"))
         {
            startDeList = param1.startDeList;
         }
      }
      
      public function get woodShopVos() : Vector.<WoodShopVo>
      {
         var vo:WoodShopVo;
         var vos:Vector.<WoodShopVo> = ItemVoManager.getIns().woodShopVos;
         var filters:Vector.<WoodShopVo> = new Vector.<WoodShopVo>();
         var i:int = 0;
         while(i < vos.length)
         {
            vo = vos[i];
            if(vo.unionLevel <= UnionModelManager.getIns().unionData.level)
            {
               if(vo.unionCamp == 0 || vo.unionCamp == UnionModelManager.getIns().unionData.camp)
               {
                  filters.push(vo);
                  vo.sort = 1;
                  if(checkIsBuyById(vo.id))
                  {
                     vo.sort = 0;
                  }
                  else if(checkIsLibById(vo.itemId))
                  {
                     vo.sort = 2;
                  }
               }
            }
            i = i + 1;
         }
         filters.sort((function():*
         {
            var onSort:Function;
            return onSort = function(param1:WoodShopVo, param2:WoodShopVo):int
            {
               if(param1.sort > param2.sort)
               {
                  return 1;
               }
               if(param1.sort < param2.sort)
               {
                  return -1;
               }
               return 0;
            };
         })());
         return filters;
      }
      
      public function getCurrentPageVector(param1:Vector.<WoodShopVo>, param2:int, param3:int) : Vector.<WoodShopVo>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<WoodShopVo> = new Vector.<WoodShopVo>();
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
      
      public function getCurrentPageArray(param1:Array, param2:int, param3:int) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Array = [];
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
      
      public function checkIsFqgmById(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < startDeList.length)
         {
            _loc2_ = startDeList[_loc3_];
            if(_loc2_.id == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function checkIsLibById(param1:int) : Boolean
      {
         var _loc3_:Object = null;
         for(var _loc2_:String in decorationList)
         {
            _loc3_ = decorationList[_loc2_];
            if(_loc3_.itemId == param1)
            {
               return true;
            }
         }
         for(_loc2_ in curDecoration)
         {
            _loc3_ = curDecoration[_loc2_];
            if(_loc3_.itemId == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      private function checkIsBuyById(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < startDeList.length)
         {
            _loc2_ = startDeList[_loc3_];
            if(_loc2_.id == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function pushStartDeList(param1:Object) : void
      {
         if(startDeList.length <= 3)
         {
            startDeList.push(param1);
         }
      }
      
      public function replaceStartDeList(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Boolean = false;
         _loc4_ = 0;
         while(_loc4_ < startDeList.length)
         {
            _loc3_ = startDeList[_loc4_];
            if(_loc3_.id == param1.id)
            {
               _loc2_ = true;
               startDeList.splice(_loc4_,1,param1);
            }
            _loc4_++;
         }
         if(_loc2_ == false)
         {
            pushStartDeList(param1);
         }
      }
      
      public function removeStartDelist(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < startDeList.length)
         {
            _loc2_ = startDeList[_loc3_];
            if(_loc2_.id == param1.id)
            {
               startDeList.splice(_loc3_,1);
            }
            _loc3_++;
         }
      }
      
      public function updateDecorationList(param1:Object) : void
      {
         var _loc2_:DecorConfigVO = ItemVoManager.getIns().getDecorById(param1.itemId);
         if(param1.type == 1)
         {
            pushCurDecoration(param1.itemId);
            removeDecorationList(param1.itemId);
         }
         else
         {
            pushDecorationList(param1.itemId);
            removeCurDecoration(param1.itemId);
         }
      }
      
      public function pushDecorationList(param1:*) : void
      {
         decorationList[param1] = {"itemId":param1};
      }
      
      private function pushCurDecoration(param1:*) : void
      {
         curDecoration[param1] = {"itemId":param1};
      }
      
      private function removeDecorationList(param1:int) : void
      {
         delete decorationList[param1];
      }
      
      private function removeCurDecoration(param1:int) : void
      {
         delete curDecoration[param1];
      }
   }
}

