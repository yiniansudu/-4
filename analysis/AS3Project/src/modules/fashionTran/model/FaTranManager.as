package modules.fashionTran.model
{
   import com.game.utils.Singleton;
   import models.managers.UserModelManager;
   import models.vo.module.FashionTransformVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class FaTranManager extends Singleton
   {
      
      public var doVo:FashionTransformVo;
      
      public function FaTranManager()
      {
         super();
      }
      
      public static function getIns() : FaTranManager
      {
         return Singleton.getIns(FaTranManager);
      }
      
      public function getSameRoleVos() : Vector.<FashionTransformVo>
      {
         var _loc5_:FashionTransformVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = Unify.getRoleFrame(UserModelManager.getIns().getCurretPlayerInfo().p1.charID);
         var _loc1_:int = -1;
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            _loc1_ = Unify.getRoleFrame(UserModelManager.getIns().getCurretPlayerInfo().p2.charID);
         }
         var _loc2_:Vector.<FashionTransformVo> = new Vector.<FashionTransformVo>();
         _loc4_ = 0;
         while(_loc4_ < ItemVoManager.getIns().fashionTransformVos.length)
         {
            _loc5_ = ItemVoManager.getIns().fashionTransformVos[_loc4_];
            if(_loc3_ == _loc5_.roleConditions || _loc1_ == _loc5_.roleConditions)
            {
               _loc2_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getData(param1:int = 0) : Vector.<FashionTransformVo>
      {
         var _loc6_:FashionTransformVo = null;
         var _loc5_:int = 0;
         var _loc2_:Vector.<FashionTransformVo> = new Vector.<FashionTransformVo>();
         var _loc4_:Vector.<FashionTransformVo> = new Vector.<FashionTransformVo>();
         var _loc3_:Vector.<FashionTransformVo> = getSameRoleVos();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc5_];
            if(_loc6_.quality == 0)
            {
               _loc4_.push(_loc6_);
            }
            _loc5_++;
         }
         if(param1 == 0)
         {
            _loc2_ = _loc4_;
         }
         else if(param1 == 1)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc6_ = _loc4_[_loc5_];
               if(_loc6_.part == "fashionWeapon")
               {
                  _loc2_.push(_loc6_);
               }
               _loc5_++;
            }
         }
         else if(param1 == 2)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc6_ = _loc4_[_loc5_];
               if(_loc6_.part == "suit")
               {
                  _loc2_.push(_loc6_);
               }
               _loc5_++;
            }
         }
         return _loc2_;
      }
      
      public function getCurrentPageVector(param1:Vector.<FashionTransformVo>, param2:int, param3:int) : Vector.<FashionTransformVo>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<FashionTransformVo> = new Vector.<FashionTransformVo>();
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
      
      public function getListSameVos(param1:int) : Vector.<FashionTransformVo>
      {
         var _loc5_:int = 0;
         var _loc4_:FashionTransformVo = null;
         var _loc3_:Vector.<FashionTransformVo> = new Vector.<FashionTransformVo>();
         var _loc2_:Vector.<FashionTransformVo> = getSameRoleVos();
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_];
            if(param1 == _loc4_.quality && _loc4_.fashionList == doVo.fashionList)
            {
               _loc3_.push(_loc4_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function getVoById(param1:int) : FashionTransformVo
      {
         var _loc4_:int = 0;
         var _loc3_:FashionTransformVo = null;
         var _loc2_:Vector.<FashionTransformVo> = getSameRoleVos();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.originalFashionId == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getSameFashionList(param1:Vector.<ItemVo>) : Vector.<ItemVo>
      {
         var _loc7_:int = 0;
         var _loc6_:FashionTransformVo = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Vector.<FashionTransformVo> = getSameRoleVos();
         var _loc3_:Vector.<ItemVo> = new Vector.<ItemVo>();
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc7_];
            _loc5_ = 0;
            while(_loc5_ < param1.length)
            {
               _loc2_ = param1[_loc5_].id;
               if(_loc6_.originalFashionId == _loc2_)
               {
                  _loc3_.push(param1[_loc5_]);
               }
               _loc5_++;
            }
            _loc7_++;
         }
         return _loc3_;
      }
   }
}

