package modules.refine.model
{
   import com.game.utils.Singleton;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   
   public class RefineTypeManager extends Singleton
   {
      
      private var _type:int;
      
      public function RefineTypeManager()
      {
         super();
      }
      
      public static function getIns() : RefineTypeManager
      {
         return Singleton.getIns(RefineTypeManager);
      }
      
      public function get type() : int
      {
         return _type;
      }
      
      public function set type(param1:int) : void
      {
         _type = param1;
      }
      
      public function getItemVoEquips() : Vector.<ItemVo>
      {
         var _loc6_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc3_:EquipmentVo = null;
         var _loc5_:Vector.<ItemVo> = new Vector.<ItemVo>();
         var _loc1_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         var _loc4_:int = int(_loc1_.equipsBag.itemVos.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc2_ = _loc1_.equipsBag.itemVos[_loc6_];
            _loc3_ = ItemVoManager.getIns().getEquipmentVoById(_loc2_.id);
            if(_loc3_)
            {
               while(true)
               {
                  if(_loc3_.equType != 0)
                  {
                     if(_loc3_.equType != 3)
                     {
                        break;
                     }
                  }
                  _loc5_.push(_loc2_);
                  break;
               }
            }
            else if(type == 1)
            {
               _loc5_.push(_loc2_);
            }
            _loc6_++;
         }
         return _loc5_;
      }
      
      public function getItemVoProps() : Vector.<ItemVo>
      {
         var _loc6_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc1_:PropVo = null;
         var _loc5_:Vector.<ItemVo> = new Vector.<ItemVo>();
         var _loc2_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         var _loc4_:int = int(_loc2_.itemsBag.itemVos.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc3_ = _loc2_.itemsBag.itemVos[_loc6_];
            _loc1_ = ItemVoManager.getIns().getPropVoById(_loc3_.id);
            if(isShowProp(_loc1_.propType))
            {
               if(type == 5)
               {
                  if(_loc1_.propType == 5)
                  {
                     _loc5_.push(_loc3_);
                  }
               }
               else if(type == 6)
               {
                  if(_loc1_.propType == 79)
                  {
                     _loc5_.push(_loc3_);
                  }
               }
               else
               {
                  _loc5_.push(_loc3_);
               }
            }
            _loc6_++;
         }
         return _loc5_;
      }
      
      public function isShowProp(param1:int) : Boolean
      {
         var _loc2_:String = CommonConfig.Furnace;
         var _loc3_:Array = _loc2_.split(";");
         return _loc3_.indexOf(String(param1)) == -1 ? true : false;
      }
   }
}

