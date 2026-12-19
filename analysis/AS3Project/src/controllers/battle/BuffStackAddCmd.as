package controllers.battle
{
   import com.game.engine.utils.SimpleTextLog;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class BuffStackAddCmd extends SimpleCommand
   {
      
      public function BuffStackAddCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:int = 0;
         var _loc8_:BuffEffectEntity = null;
         var _loc6_:int = 0;
         var _loc3_:UserVO = null;
         var _loc2_:Number = NaN;
         "cmdBuffStackAdd";
         var _loc4_:BuffVO = param1.getBody() as BuffVO;
         var _loc7_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(_loc4_.targetId) as PlayerEntity;
         SimpleTextLog.getIns().log2("cmdBuffStackAdd",_loc4_.config.id,"id=" + _loc4_.id);
         if(_loc7_)
         {
            if(_loc7_.userVo)
            {
               if(_loc4_.config.changeType != 32)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc7_.getDisplayLayer(1).numChildren)
                  {
                     _loc8_ = _loc7_.getDisplayLayer(1).getChildAt(_loc5_) as BuffEffectEntity;
                     if(_loc8_ && _loc8_.ID == _loc4_.id)
                     {
                        if(!(_loc4_.config.id == 8027401 || _loc4_.config.id == 8027201))
                        {
                           _loc6_ = 1;
                           _loc6_ = _loc4_.children.length + 1;
                           _loc8_.GotoAndStop(_loc6_);
                           break;
                        }
                        _loc5_++;
                     }
                     else
                     {
                        _loc5_++;
                     }
                  }
                  _loc3_ = _loc7_.userVo;
                  if(_loc3_ && _loc4_.config.type == 44 && _loc4_.config.attributeT == "hp" && _loc4_.children.length >= _loc4_.config.stackMax - 1)
                  {
                     _loc2_ = _loc4_.config.attributeV1 * _loc3_.hpMax * _loc3_.getCalDamageHpper() + _loc4_.config.attributeV2;
                     if(_loc3_.isPk || _loc3_.isQc)
                     {
                        _loc2_ *= CommonConfig.pkReHpRate;
                     }
                     _loc2_ = checkCanNotUpdateHp(_loc3_,_loc2_);
                     if(isNaN(_loc2_))
                     {
                        _loc2_ = 0;
                     }
                     if(isNaN(_loc3_.buff_reduce_hpPer))
                     {
                        _loc3_.buff_reduce_hpPer = 1;
                     }
                     if(_loc2_ < 0)
                     {
                        _loc2_ *= _loc3_.buff_reduce_hpPer;
                        if(_loc3_.propertyVo && _loc4_.config.attributeV1 > 0)
                        {
                           _loc2_ *= _loc3_.propertyVo.reduce_hp_damge_per;
                        }
                        _loc2_ *= _loc7_.getBuff89V1();
                        _loc3_.buff_reduce_hpTotal += _loc2_;
                     }
                     _loc3_.updateHP(_loc2_,false);
                     ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
                        "userVo":_loc3_,
                        "hp":_loc2_,
                        "from":"buff 44"
                     });
                     _loc4_.time = _loc4_.totalTime - 1000;
                     BuffModelManager.getIns().del(_loc4_);
                  }
               }
            }
            if(RoleEntity(_loc7_))
            {
               RoleEntity(_loc7_).showBuffIcon(_loc4_);
            }
         }
      }
      
      private function checkCanNotUpdateHp(param1:UserVO, param2:int) : int
      {
         if(param1.isDie)
         {
            return 0;
         }
         if(param2 < 0)
         {
            return param2;
         }
         if(param1.canAddHp == false)
         {
            return 0;
         }
         return param2;
      }
   }
}

