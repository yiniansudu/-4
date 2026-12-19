package viewers.entitys.man.enemys.skills
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class RaySkill3508 implements IAnimatable
   {
      
      private var sk1:SkillEntity;
      
      private var sk2:SkillEntity;
      
      private var tar:PlayerEntity;
      
      private var _inRange:Boolean = true;
      
      private var sk3:SkillEntity;
      
      public function RaySkill3508(param1:SkillEntity, param2:SkillEntity, param3:SkillEntity, param4:PlayerEntity)
      {
         super();
         this.sk3 = param3;
         this.tar = param4;
         this.sk2 = param2;
         this.sk1 = param1;
         GameFrame.juggler.add(this);
      }
      
      public function get inRange() : Boolean
      {
         return _inRange;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vector2D = tar.position.clone();
         _loc2_.y -= 40;
         var _loc3_:Vector2D = _loc2_.subtract(sk1.position);
         var _loc4_:int = _loc3_.length;
         if(_loc4_ > 400)
         {
            _loc4_ = 400;
            this.sk1.display.visible = false;
            this.sk2.display.visible = false;
            this.sk3.display.visible = false;
            _inRange = false;
         }
         else
         {
            this.sk1.display.visible = true;
            this.sk2.display.visible = true;
            this.sk3.display.visible = true;
            _inRange = true;
         }
         this.sk1.display.rotation = 0;
         this.sk1.display.width = _loc4_;
         this.sk1.display.rotation = _loc3_.angle * 180 / 3.141592653589793;
         _loc3_ = _loc3_.normalize();
         _loc3_ = _loc3_.multiply(_loc4_);
         _loc3_ = sk1.position.add(_loc3_);
         if(this.sk2.body && this.sk2.bodyPosition)
         {
            this.sk2.bodyPosition.setxy(_loc3_.x,_loc3_.y);
         }
      }
      
      public function Destroy() : void
      {
         GameFrame.juggler.remove(this);
         if(sk1)
         {
            sk1.destory();
         }
         if(sk2)
         {
            sk2.destory();
         }
         if(sk3)
         {
            sk3.destory();
         }
      }
   }
}

