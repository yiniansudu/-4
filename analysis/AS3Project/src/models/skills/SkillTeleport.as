package models.skills
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.pets.PetEntity;
   
   public class SkillTeleport extends SkillControl
   {
      
      public function SkillTeleport(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override public function start() : void
      {
         super.start();
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         var _loc4_:Vector2D = null;
         _loc4_ = null;
         _loc4_ = null;
         super.doAdvanceTime(param1);
         var _loc3_:Number = cfg.x;
         if(this.cfg.locateTarget != 0)
         {
            if(this.cfg.locateTarget == 1)
            {
               _loc4_ = this.getPlayerPos();
               if(!_loc4_)
               {
                  _loc4_ = this.man.position.clone();
               }
               if(_loc4_.y < 50)
               {
                  _loc4_.y = 50;
               }
               this.cfg.cfg.pos = _loc4_;
            }
            else if(this.cfg.locateTarget == 24)
            {
               _loc4_ = new Vector2D(this.man.screenRange.x,this.man.screenRange.y);
               this.cfg.cfg.pos = _loc4_;
            }
            else
            {
               _loc4_ = getLocalPosition();
               this.cfg.cfg.pos = _loc4_;
            }
         }
         var _loc5_:Vector2D = this.cfg.pos;
         _loc5_.y = _loc5_.y + cfg.y;
         var _loc2_:Boolean = true;
         if(this.cfg.locateTarget == 24)
         {
            _loc2_ = false;
            _loc5_.x = cfg.x;
         }
         if(_loc2_)
         {
            if(man.direction == -1)
            {
               _loc5_.x -= _loc3_;
            }
            else if(man.direction == 1)
            {
               _loc5_.x += _loc3_;
            }
         }
         if(_loc5_.x >= man.screenRange.x + man.screenRange.width - 50)
         {
            _loc5_.x = man.screenRange.x + man.screenRange.width - 50;
            man.updateDirection(-1);
         }
         if(man is PetEntity)
         {
            if(_loc5_.x <= BattleModelManager.getIns().stagePort.x + 50)
            {
               _loc5_.x = BattleModelManager.getIns().stagePort.x + 50;
               man.updateDirection(1);
            }
         }
         else if(_loc5_.x <= man.screenRange.x + 50)
         {
            _loc5_.x = man.screenRange.x + 50;
            man.updateDirection(1);
         }
         if(man.body)
         {
            man.body.position = new Vec2(_loc5_.x,_loc5_.y);
         }
      }
   }
}

