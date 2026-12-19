package viewers.entitys.man.skills.ring
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   
   public class RingSkill18 implements IAnimatable
   {
      
      private var skc:SkillConfigVO;
      
      private var time:Number = 0;
      
      private var campId:int;
      
      private var man:Entity;
      
      private var buffIdArr:Array;
      
      private var myBuffIdArr:Array;
      
      private var mpPer:Number = 0;
      
      private var _addBuffs:Array = [];
      
      private var _deleted:Boolean;
      
      private var cdTime:Number = 0;
      
      private var oldObj:Object;
      
      public function RingSkill18(param1:Entity, param2:SkillConfigVO, param3:int, param4:Object)
      {
         super();
         this.oldObj = param4;
         this.man = param1;
         this.campId = param3;
         this.skc = param2;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.add(this);
         }
         var _loc5_:Object = JSON.parse(this.skc.param);
         buffIdArr = _loc5_.buffId || [];
         myBuffIdArr = _loc5_.myBuff || [];
         mpPer = _loc5_.mpPer || 1;
         if(param4.time < 0)
         {
            this.cdTime = GameFrame.time - param2.cd;
         }
         else
         {
            this.cdTime = param4.time;
         }
         this.advanceTime(0);
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_deleted)
         {
            return;
         }
         this.time += param1;
         if(this.time >= 500)
         {
            this.time -= 500;
            if(this.man.userVo.mp / this.man.userVo.allmpMax <= mpPer && GameFrame.time - this.cdTime >= this.skc.cd)
            {
               BuffModelManager.getIns().createBuff(myBuffIdArr,[],1,this.man.userVo,this.man.userVo);
               this.cdTime = GameFrame.time;
               this.oldObj.time = this.cdTime;
            }
         }
      }
      
      public function destroy() : void
      {
         this._deleted = true;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
      }
   }
}

