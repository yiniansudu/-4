package models.skills
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillBulletLocate extends SkillBullet
   {
      
      public function SkillBulletLocate(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override public function onShootBefore() : void
      {
         var _loc4_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc2_:Array = null;
         _loc2_ = null;
         var _loc7_:Number = NaN;
         _loc7_ = NaN;
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         _loc5_ = null;
         var _loc1_:Vector2D = null;
         _loc1_ = null;
         super.onShootBefore();
         if(cfg.locateTarget != 0)
         {
            if(cfg.locateTarget == 1)
            {
               _loc3_ = this.getPlayerPos();
               if(_loc3_)
               {
                  pos = _loc3_;
               }
            }
            else if(cfg.locateTarget == 12)
            {
               _loc2_ = BattleModelManager.getIns().getManByBleed(this.man,[]);
               if(_loc2_.length > 0)
               {
                  _loc4_ = _loc2_[_loc2_.length - 1];
                  pos = _loc4_.position.clone();
                  pos = getByLocateCenter(pos,_loc4_,cfg.locateCenter);
                  SimpleTextLog.getIns().log2("12血量最多敌方 target",_loc4_,"pos=" + pos);
               }
            }
            else if(cfg.locateTarget == 13)
            {
               _loc2_ = BattleModelManager.getIns().getManByDirBleed(this.man,[]);
               if(_loc2_.length > 0)
               {
                  _loc4_ = _loc2_[_loc2_.length - 1];
                  pos = _loc4_.position.clone();
                  pos = getByLocateCenter(pos,_loc4_,cfg.locateCenter);
               }
            }
            else if(cfg.locateTarget == 14)
            {
               pos = this.getLocalPosition();
               pos = getByLocateCenter(pos,_loc4_,cfg.locateCenter);
            }
            else if(cfg.locateTarget == 20)
            {
               if(this.man.direction == 1)
               {
                  pos = new Vector2D(this.man.screenRange.x,this.man.position.y);
               }
               else if(this.man.direction == -1)
               {
                  pos = new Vector2D(this.man.screenRange.x + this.man.screenRange.width,this.man.position.y);
               }
            }
            else if(cfg.locateTarget == 21)
            {
               _loc7_ = BattleModelManager.getIns().viewPort.x;
               pos = new Vector2D(_loc7_,this.man.position.y);
            }
            else if(cfg.locateTarget == 22)
            {
               _loc7_ = BattleModelManager.getIns().viewPort.x + 940;
               pos = new Vector2D(_loc7_,this.man.position.y);
            }
            else if(cfg.locateTarget == 23)
            {
               _loc5_ = new Point(940 / 2,590 / 2);
               _loc6_ = BattleMap.Ins.globalToLocal(_loc5_);
               pos = new Vector2D(_loc6_.x,_loc6_.y);
            }
            else if(cfg.locateTarget == 24)
            {
               _loc5_ = new Point(this.man.screenRange.x,this.man.screenRange.y);
               pos = new Vector2D(_loc5_.x,_loc5_.y);
            }
            else if(cfg.locateTarget == 25)
            {
               _loc1_ = this.man.getTargetNoHidePos();
               pos = new Vector2D(_loc1_.x,0);
            }
            else if(cfg.locateTarget == 33)
            {
               _loc1_ = this.man.getTargetNoHidePos(33);
               pos = new Vector2D(_loc1_.x,0);
            }
            else
            {
               pos = getLocalPosition();
            }
         }
      }
   }
}

