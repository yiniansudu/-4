package models.vo.souls
{
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.module.SoulStoneVo;
   import viewers.entitys.man.RoleEntity;
   
   public class S10030001 extends TakeSoulStone
   {
      
      private var _lastPos:int;
      
      private var add:int = 0;
      
      private var currFrame:int;
      
      public function S10030001(param1:RoleEntity, param2:SoulStoneVo, param3:Object)
      {
         super(param1,param2,param3);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Object = null;
         var _loc6_:Array = null;
         var _loc3_:BuffVO = null;
         var _loc5_:Number = NaN;
         if(param.type == "do1sec")
         {
            _loc4_ = param.triggers || [];
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc2_ = _loc4_[_loc7_];
               _loc6_ = _loc2_.acs || [];
               if(_loc6_.indexOf(player.currentActionState) > -1 && player.isNotSkill())
               {
                  if(this._lastPos == 0)
                  {
                     this._lastPos = this.player.position.x;
                     this.currFrame = 0;
                  }
                  add += Math.abs(this.player.position.x - this._lastPos);
               }
               if(_loc2_.type == "addMP")
               {
                  _loc3_ = BuffModelManager.getIns().getManBuffById(player.userVo.entitieId,_loc2_.byBuff);
                  if(_loc3_)
                  {
                     if(add >= _loc3_.config.attributeV1)
                     {
                        this._lastPos = 0;
                        add = 0;
                        _loc5_ = this.player.userVo.mpMax * _loc3_.config.attributeV2;
                        this.player.userVo.updateMp(_loc5_,true);
                     }
                  }
               }
               _loc7_++;
            }
            this._lastPos = this.player.position.x;
         }
      }
   }
}

