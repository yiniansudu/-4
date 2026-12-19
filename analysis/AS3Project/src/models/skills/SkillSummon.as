package models.skills
{
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillSummon extends SkillControl
   {
      
      private var skill5_monsterIds:Array;
      
      private var summonOffsetDir:Object;
      
      public function SkillSummon(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override public function start() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.start();
         skill5_monsterIds = [];
         this.summonOffsetDir = this.cfg.summonOffsetDir;
         _loc3_ = 0;
         while(_loc3_ < this.cfg.mids.length)
         {
            _loc1_ = int(this.cfg.mids[_loc3_]);
            _loc2_ = int(this.cfg.mids[_loc3_ + 1]);
            while(_loc2_ > 0)
            {
               skill5_monsterIds.push(_loc1_);
               _loc2_--;
            }
            _loc3_++;
         }
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc3_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc2_:int = 0;
         super.doAdvanceTime(param1);
         _loc5_ = 0;
         while(_loc5_ < this.skill5_monsterIds.length)
         {
            _loc3_ = new SkillConfigVO();
            if(cfg && cfg.cfg.hasOwnProperty("summonMonsterInherit"))
            {
               _loc3_.summonMonsterInherit = cfg.cfg.summonMonsterInherit;
            }
            _loc3_.summonMonster = this.skill5_monsterIds[_loc5_];
            _loc3_.summonBuff = [];
            _loc3_.summonCoord = new Point();
            _loc4_ = this.getLocalPosition();
            if(summonOffsetDir)
            {
               _loc4_.x += this.cfg.x * this.man.direction;
            }
            else
            {
               _loc4_.x += this.cfg.x;
            }
            _loc4_.y += this.cfg.y;
            _loc2_ = 1;
            if(this.cfg.dir == 0)
            {
               _loc2_ = this.man.direction;
            }
            else
            {
               _loc2_ = int(this.cfg.dir || 1);
            }
            if(cfg.campId != 0)
            {
               _loc3_.campId = cfg.campId;
            }
            this.man.CreateSonMonster(_loc3_,_loc4_,_loc2_);
            _loc5_++;
         }
      }
   }
}

