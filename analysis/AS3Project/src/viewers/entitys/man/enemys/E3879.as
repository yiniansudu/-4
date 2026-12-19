package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3879 extends MonsterEntity
   {
      
      private var passive:Object;
      
      private var _attackedMans:Object = {};
      
      public function E3879()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.passive = this.userVo.configVo.param2.passive;
         }
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc7_:BuffVO = null;
         var _loc5_:int = 0;
         var _loc4_:* = null;
         var _loc8_:Vector.<ICollide> = undefined;
         var _loc11_:int = 0;
         var _loc6_:SkillEntity = null;
         super.attacked2(param1,param2,param3);
         if(!this._attackedMans.hasOwnProperty(param1.entitieId))
         {
            this._attackedMans[param1.entitieId] = {
               "man":param1,
               "addBuffTime":0
            };
         }
         var _loc9_:Number = Number(this._attackedMans[param1.entitieId].addBuffTime);
         var _loc10_:Number = GameFrame.time - _loc9_;
         if(_loc10_ >= passive.buffInterval)
         {
            BuffModelManager.getIns().createBuff([passive.buffId],[],1,param1.userVo);
            this._attackedMans[param1.entitieId].addBuffTime = GameFrame.time;
            _loc7_ = BuffModelManager.getIns().getManBuffById(param1.entitieId,passive.buffId);
            if(_loc7_)
            {
               _loc5_ = 1;
               if(_loc7_.children && _loc7_.children.length > 0)
               {
                  _loc5_ += _loc7_.children.length;
               }
               if(_loc5_ >= passive.stackMax)
               {
                  BuffModelManager.getIns().del(_loc7_);
                  BattleModelManager.getIns().setAttackedTotalNum(this.userVo.entitieId,this.passive.releaseSkillId,0,this.userVo.type,this.userVo.campId);
                  this.releaseSkc(SkillModelManager.getIns().getSkillConfigVOByID(this.passive.releaseSkillId).clone(),true,param1.position.clone());
                  _loc8_ = BattleModelManager.getIns().getCamp2Att();
                  _loc11_ = 0;
                  while(_loc11_ < _loc8_.length)
                  {
                     _loc6_ = _loc8_[_loc11_] as SkillEntity;
                     if(_loc6_ && _loc6_.effName == "passive" && _loc6_.userVo == this.userVo)
                     {
                        _loc6_.hurtOnlyMan = param1;
                        break;
                     }
                     _loc11_++;
                  }
               }
            }
         }
      }
   }
}

