package viewers.entitys.man.skills.szs
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class SZSkill_dyxz extends SZSkill
   {
      
      private var parent:PlayerEntity;
      
      public function SZSkill_dyxz(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      public function follow(param1:PlayerEntity) : void
      {
         this.parent = param1;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         try
         {
            if(parent)
            {
               if(this.bodyPosition)
               {
                  this.bodyPosition.setxy(this.parent.position.x,this.parent.position.y);
               }
            }
         }
         catch(error:Error)
         {
         }
         super.advanceTime(param1);
      }
   }
}

