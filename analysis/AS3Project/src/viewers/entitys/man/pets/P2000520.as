package viewers.entitys.man.pets
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class P2000520 extends P2000500
   {
      
      private var _effect3_1:SkillEntity;
      
      public function P2000520()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect3_1")
         {
            _effect3_1 = _loc14_;
         }
         return _loc14_;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_effect3_1 && _effect3_1.deleted == false)
         {
            _effect3_1.bodyPosition.setxy(this.position.x,this.position.y);
         }
         super.advanceTime(param1);
      }
      
      override public function destory() : void
      {
         if(_effect3_1 && _effect3_1.deleted == false)
         {
            _effect3_1.destory();
            _effect3_1 = null;
         }
         super.destory();
      }
   }
}

