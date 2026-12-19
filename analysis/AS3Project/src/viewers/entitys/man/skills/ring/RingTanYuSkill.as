package viewers.entitys.man.skills.ring
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   
   public class RingTanYuSkill implements IAnimatable
   {
      
      private var skc:SkillConfigVO;
      
      private var time:Number = 0;
      
      private var campId:int;
      
      private var man:Entity;
      
      private var buffIdArr:Array;
      
      private var myBuffIdArr:Array;
      
      private var hasTrigger:Boolean;
      
      private var hpPer:Number = 0;
      
      private var _addBuffs:Array = [];
      
      private var _deleted:Boolean;
      
      public function RingTanYuSkill(param1:Entity, param2:SkillConfigVO, param3:int)
      {
         super();
         this.man = param1;
         this.campId = param3;
         this.skc = param2;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.add(this);
         }
         var _loc4_:Object = JSON.parse(this.skc.param);
         buffIdArr = _loc4_.buffId;
         myBuffIdArr = _loc4_.myBuff;
         hpPer = _loc4_.hpPer || 1;
         this.advanceTime(0);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Entity = null;
         if(_deleted)
         {
            return;
         }
         this.time += param1;
         if(this.time >= 1000)
         {
            this.time -= 1000;
            if(this.man.userVo.hp / this.man.userVo.allhpMax <= hpPer && !this.hasTrigger)
            {
               this.hasTrigger = true;
               BuffModelManager.getIns().createBuff(myBuffIdArr,[],1,this.man.userVo,this.man.userVo);
            }
            else if(this.man.userVo.hp / this.man.userVo.allhpMax > hpPer && this.hasTrigger)
            {
               this.hasTrigger = false;
               this.removeBuffs();
            }
            if(this.hasTrigger)
            {
               _loc3_ = BattleModelManager.getIns().getManNoCamp(this.campId);
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  _loc2_ = _loc3_[_loc4_];
                  if(_addBuffs.indexOf(_loc2_.userVo.entitieId) == -1)
                  {
                     _addBuffs.push(_loc2_.userVo.entitieId);
                     BuffModelManager.getIns().createBuff(buffIdArr,[],1,_loc2_.userVo,this.man.userVo);
                  }
                  _loc4_++;
               }
            }
         }
      }
      
      public function destroy() : void
      {
         this._deleted = true;
         this.removeBuffs();
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
      }
      
      private function removeBuffs() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < myBuffIdArr.length)
         {
            _loc1_ = int(myBuffIdArr[_loc3_]);
            BuffModelManager.getIns().delByconfigId(this.man.userVo.entitieId,_loc1_,this.man.userVo.entitieId);
            _loc3_++;
         }
         _loc2_ = 0;
         while(_loc2_ < buffIdArr.length)
         {
            _loc1_ = int(buffIdArr[_loc2_]);
            _loc4_ = 0;
            while(_loc4_ < _addBuffs.length)
            {
               BuffModelManager.getIns().delByconfigId(_addBuffs[_loc4_],_loc1_,this.man.userVo.entitieId);
               _loc4_++;
            }
            _loc2_++;
         }
         _addBuffs.length = 0;
      }
   }
}

