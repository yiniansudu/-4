package modules.soul.model
{
   import com.game.utils.Singleton;
   import flash.display.MovieClip;
   import models.vo.module.SoulComposeVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class SoulModelManager extends Singleton
   {
      
      private var _composeVos:Array;
      
      private var _currIndex:int = 0;
      
      private var effectView:BasicView;
      
      public function SoulModelManager()
      {
         super();
      }
      
      public static function getIns() : SoulModelManager
      {
         return Singleton.getIns(SoulModelManager);
      }
      
      public function get currIndex() : int
      {
         return _currIndex;
      }
      
      public function set currIndex(param1:int) : void
      {
         _currIndex = param1;
      }
      
      public function setData(param1:Object) : void
      {
         effectView = new BasicView();
         effectView.setModuleName("soul");
      }
      
      public function getEffect() : MovieClip
      {
         return effectView.getMovieClip("effect_mc");
      }
      
      public function handBookData(param1:int = 0) : Array
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:Object = null;
         if(_composeVos == null)
         {
            _composeVos = Unify.vos("SoulCompose.xml");
         }
         var _loc9_:Array = [];
         var _loc4_:Array = getRoleTypes();
         for each(var _loc8_:SoulComposeVo in _composeVos)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc3_ = int(_loc4_[_loc7_]);
               if(_loc8_.conditions == 0)
               {
                  _loc3_ = 0;
               }
               if(_loc3_ < _loc8_.itemIds.length)
               {
                  _loc2_ = String(_loc8_.itemIds[_loc3_]).split(",");
                  _loc5_ = String(_loc8_.nums[_loc3_]).split(",");
                  _loc6_ = {
                     "id":_loc8_.id,
                     "label":_loc8_.label,
                     "itemIds":_loc2_,
                     "nums":_loc5_,
                     "order":_loc8_.order
                  };
                  if(param1 == 0 || param1 == _loc8_.label)
                  {
                     if(_loc8_.roleConditions == -1)
                     {
                        _loc9_.push(_loc6_);
                     }
                     else if(_loc8_.roleConditions == _loc4_[_loc7_] + 1)
                     {
                        _loc9_.push(_loc6_);
                     }
                  }
                  break;
               }
               _loc7_++;
            }
         }
         Unify.arraySortByParam(_loc9_,"order");
         return _loc9_;
      }
      
      public function getRoleTypes() : Array
      {
         return Unify.getRoleIndexs();
      }
      
      public function checkSameStone(param1:Number, param2:int) : Boolean
      {
         return true;
      }
   }
}

