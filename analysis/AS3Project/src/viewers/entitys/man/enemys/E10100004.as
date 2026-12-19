package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.boats.BoatEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E10100004 extends BoatEntity
   {
      
      public function E10100004()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         trace("onShootByVel");
         switch(faceDirection - 1)
         {
            case 0:
               param1.x = _speed;
               param1.y = 0;
               break;
            case 1:
               param1.x = 0;
               param1.y = _speed;
               break;
            case 2:
               param1.x = -_speed;
               param1.y = 0;
               break;
            case 3:
               param1.x = 0;
               param1.y = -_speed;
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(currentActionState == 72)
         {
            addeff21();
            addeff22();
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      private function addeff21() : void
      {
         var _loc1_:SkillConfigVO = skillConfigVo;
         if(!_loc1_)
         {
            return;
         }
         if(faceDirection == 1)
         {
            _loc1_.x = _xy.x - 20;
            _loc1_.y = _xy.y - 20;
         }
         else if(faceDirection == 2)
         {
            _loc1_.x = 20;
            _loc1_.y = _xy.y - 20;
         }
         else if(faceDirection == 3)
         {
            _loc1_.x = -_xy.x + 20;
            _loc1_.y = _xy.y + 20;
         }
         else if(faceDirection == 4)
         {
            _loc1_.x = -20;
            _loc1_.y = -40;
         }
         addSKillEntity2(_loc1_.assetLink[0],_loc1_,this.position.clone(),true,this.userVo.campId);
      }
      
      private function addeff22() : void
      {
         var _loc1_:SkillConfigVO = skillConfigVo;
         if(!_loc1_)
         {
            return;
         }
         if(faceDirection == 1)
         {
            _loc1_.x = _xy.x - 20;
            _loc1_.y = _xy.y + 20;
         }
         else if(faceDirection == 2)
         {
            _loc1_.x = -20;
            _loc1_.y = _xy.y - 20;
         }
         else if(faceDirection == 3)
         {
            _loc1_.x = -_xy.x + 20;
            _loc1_.y = _xy.y - 20;
         }
         else if(faceDirection == 4)
         {
            _loc1_.x = 20;
            _loc1_.y = -40;
         }
         addSKillEntity2(_loc1_.assetLink[0],_loc1_,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
   }
}

