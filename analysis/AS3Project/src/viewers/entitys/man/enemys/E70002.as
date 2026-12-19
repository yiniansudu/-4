package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.E3222_Attack;
   
   public class E70002 extends MonsterEntity
   {
      
      private var _eff2:Boolean;
      
      public function E70002()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 72)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 20)
            {
               eff2();
            }
         }
         super.advanceTime(param1);
      }
      
      private function eff2() : void
      {
         if(_eff2 || isDie || deleted)
         {
            return;
         }
         _eff2 = true;
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc2_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
         }
         this.bodyPosition.setxy(_loc2_.x,_loc2_.y - 70);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         _eff2 = false;
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,currentActionState == 73 ? E3222_Attack : null,param11);
      }
   }
}

