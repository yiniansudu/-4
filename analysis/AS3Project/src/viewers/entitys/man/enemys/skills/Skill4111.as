package viewers.entitys.man.enemys.skills
{
   import viewers.entitys.man.SkillEntity;
   
   public class Skill4111
   {
      
      private var sk:SkillEntity;
      
      private var posArr:Array;
      
      private var ind:int;
      
      private var cx:Number;
      
      private var cy:Number;
      
      private var deleted:Boolean;
      
      private var isNoVertical:*;
      
      public function Skill4111(param1:Number, param2:Number, param3:SkillEntity, param4:Array, param5:Boolean)
      {
         super();
         this.isNoVertical = param5;
         this.cy = param2;
         this.cx = param1;
         this.posArr = param4;
         ind = 0;
         this.sk = param3;
         if(param5)
         {
            param3.display.scaleY = -1;
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(this.deleted)
         {
            return;
         }
         var _loc2_:* = this.posArr[ind];
         if(!_loc2_)
         {
            this.destroy();
            return;
         }
         this.sk.body.position.setxy(cx + _loc2_[0],cy + _loc2_[1]);
         if(isNoVertical)
         {
         }
         sk.display.rotation = _loc2_[2];
         if(_loc2_[2])
         {
            ind = ind + 1;
         }
      }
      
      public function destroy() : void
      {
         if(this.deleted)
         {
            return;
         }
         this.deleted = true;
         this.sk.destory();
         this.posArr = null;
         this.sk = null;
      }
   }
}

