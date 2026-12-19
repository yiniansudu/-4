package viewers.entitys.man.enemys
{
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3269 extends MonsterEntity
   {
      
      public function E3269()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.shapes.at(0).filter.collisionMask = 0x0400 | 0x0800 | 0x2000 | 0x040000 | 0x080000;
         param1.shapes.at(1).filter.collisionMask = 0x0400 | 0x0800 | 0x2000 | 0x040000 | 0x080000;
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(nowAnimation)
         {
            nowAnimation.loop = true;
         }
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         BuffModelManager.getIns().createBuff([27000401],[],1,this.userVo);
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.id == 27000401 && isDie == false)
         {
            BuffModelManager.getIns().createBuff([27000401],[],1,this.userVo);
         }
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.setxy(0,0);
         super.onHurtVelocity(param1);
      }
   }
}

