package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3873 extends MonsterEntity
   {
      
      private var _skillEntity:SkillEntity;
      
      public function E3873()
      {
         super();
         this.isHide = true;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         var _loc1_:SkillConfigVO = getSkillConfigVo(41);
         addSKillEntity(_loc1_.assetLink[0],_loc1_,this.position,true,this.userVo.campId);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vec2 = null;
         super.advanceTime(param1);
         if(this._skillEntity && this._skillEntity.body)
         {
            _loc2_ = this._skillEntity.body.position;
            _loc2_.x = this.position.x;
            _loc2_.y = this.position.y;
            this._skillEntity.body.position = _loc2_;
            this._skillEntity.updateDirection(this.direction);
            if(this.isDie || this.deleted)
            {
               this._skillEntity.destory();
               this._skillEntity = null;
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param2 != this.dieSkillConfigVo)
         {
            this._skillEntity = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(param1 == this.dieSkillConfigVo)
         {
            this.addSKillEntity(param1.assetLink[0],param1,position.clone(),false,this.userVo.campId);
            return;
         }
         super.checkZhaoHuan(param1);
      }
   }
}

