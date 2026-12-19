package models.skills
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillBulletLocateTarget2 extends SkillBullet
   {
      
      public function SkillBulletLocateTarget2(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         param2.cfg.dir = 1;
         param2.cfg.scaleVertical = 1;
         param2.cfg.arrow = 1;
         super(param1,param2,param3);
      }
      
      override public function onShootBefore() : void
      {
         var _loc1_:Vector2D = null;
         var _loc4_:Entity = null;
         var _loc3_:Vector2D = null;
         super.onShootBefore();
         var _loc5_:Vector2D = this.man.position.clone();
         if(cfg.useBulletPosition)
         {
            _loc5_ = this.pos;
         }
         var _loc2_:Number = skc.shootSpeedX;
         if(cfg.locateTarget == 1)
         {
            _loc1_ = this.getPlayerPos();
            if(!_loc1_)
            {
               _loc1_ = this.man.position.clone();
               _loc1_.x += this.man.direction * 1000;
            }
            _loc3_ = _loc1_.subtract(new Vector2D(_loc5_.x + skc.x * this.man.direction,_loc5_.y + skc.y));
            skc.shootSpeedX = Math.cos(_loc3_.angle) * _loc2_;
            skc.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
         }
         else if(cfg.locateTarget == 14)
         {
            _loc4_ = BattleModelManager.getIns().getManInNearView(this.man,[]);
            if(_loc4_)
            {
               _loc1_ = _loc4_.position.clone();
            }
            else
            {
               _loc1_ = this.man.position.clone();
            }
            _loc3_ = _loc1_.subtract(new Vector2D(_loc5_.x + skc.x * this.man.direction,_loc5_.y + skc.y));
            skc.shootSpeedX = Math.cos(_loc3_.angle) * _loc2_;
            skc.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
         }
      }
   }
}

