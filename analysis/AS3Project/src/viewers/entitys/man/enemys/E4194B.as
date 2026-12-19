package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4194B extends MonsterEntity
   {
      
      private var effect5_1:SkillEntity;
      
      private var _hideTime:int;
      
      public function E4194B()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(_armature)
         {
            _armature.display.visible = false;
            _hideTime = 1200;
         }
      }
      
      override public function isWudiAction() : Boolean
      {
         if(_hideTime > 0)
         {
            return true;
         }
         return super.isWudiAction();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_hideTime > 0)
         {
            _hideTime -= param1;
            if(_hideTime <= 0)
            {
               _hideTime = 0;
               if(_armature)
               {
                  _armature.display.visible = true;
               }
            }
         }
         if(effect5_1)
         {
            if(!effect5_1.deleted)
            {
               try
               {
                  this.bodyPosition.setxy(effect5_1.bodyPosition.x,effect5_1.bodyPosition.y);
               }
               catch(error:Error)
               {
               }
            }
            else
            {
               effect5_1 = null;
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect5_1")
         {
            effect5_1 = _loc14_;
         }
         return _loc14_;
      }
   }
}

