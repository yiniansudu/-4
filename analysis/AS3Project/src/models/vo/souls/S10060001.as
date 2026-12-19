package models.vo.souls
{
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.module.SoulStoneVo;
   import viewers.entitys.man.RoleEntity;
   
   public class S10060001 extends TakeSoulStone
   {
      
      public function S10060001(param1:RoleEntity, param2:SoulStoneVo, param3:Object)
      {
         super(param1,param2,param3);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc4_:BuffVO = null;
         var _loc6_:Array = null;
         _loc7_ = 0;
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         if(this.cd > 0)
         {
            this.cd -= param1;
            return;
         }
         this.time += param1;
         var _loc5_:Array = BuffModelManager.getIns().getManAllBuffsByEid(this.player.userVo.entitieId) || [];
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc7_];
            if(_loc4_ && _loc4_.config.isDebuff == 1)
            {
               _loc6_ = param.triggers || [];
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  _loc2_ = _loc6_[_loc7_];
                  _loc3_ = _loc2_.addBuff;
                  BuffModelManager.getIns().createBuff(_loc3_,null,1,this.player.userVo);
                  _loc7_++;
               }
               this.cd = this.param.cd;
               break;
            }
            _loc7_++;
         }
      }
   }
}

