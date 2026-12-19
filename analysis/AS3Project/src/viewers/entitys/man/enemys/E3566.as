package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.ArrowSkill2;
   
   public class E3566 extends MonsterEntity
   {
      
      public function E3566()
      {
         super();
      }
      
      override public function attack(param1:int = 41) : void
      {
         var _loc3_:Vector2D = null;
         super.attack(param1);
         var _loc5_:Vector2D = this.position.clone();
         var _loc4_:SkillConfigVO = skillConfigVo;
         _loc4_.arrow = 1;
         var _loc2_:Vector2D = _loc5_.clone();
         _loc3_ = Vector2D.right;
         _loc4_.assetLink = ["attack1_1"];
         if(this.direction == -1)
         {
            _loc4_.assetLink = ["attack1_2"];
         }
         _loc5_ = _loc2_.clone();
         _loc5_.x = _loc5_.x + -88 * this.direction;
         _loc5_.y += -82;
         addSkillEntity2(_loc4_,_loc5_,_loc3_,null,561,getHatredEntity());
         _loc3_ = Vector2D.right;
         _loc5_ = _loc2_.clone();
         _loc5_.x = _loc5_.x + -88 * this.direction;
         _loc5_.y += -35;
         addSkillEntity2(_loc4_,_loc5_,_loc3_,null,891,getHatredEntity());
         _loc3_ = Vector2D.right;
         _loc5_ = _loc2_.clone();
         _loc5_.x = _loc5_.x + -43 * this.direction;
         _loc5_.y += -123;
         addSkillEntity2(_loc4_,_loc5_,_loc3_,null,1221,getHatredEntity());
         _loc3_ = Vector2D.right;
         _loc5_ = _loc2_.clone();
         _loc5_.x = _loc5_.x + 20 * this.direction;
         _loc5_.y += -101;
         addSkillEntity2(_loc4_,_loc5_,_loc3_,null,1551,getHatredEntity());
         _loc3_ = Vector2D.right;
         _loc5_ = _loc2_.clone();
         _loc5_.x = _loc5_.x + 38 * this.direction;
         _loc5_.y += -46;
         addSkillEntity2(_loc4_,_loc5_,_loc3_,null,1749,getHatredEntity());
         _loc3_ = Vector2D.right;
         _loc5_ = _loc2_.clone();
         _loc5_.x = _loc5_.x + -3 * this.direction;
         _loc5_.y += 5;
         addSkillEntity2(_loc4_,_loc5_,_loc3_,null,2013,getHatredEntity());
         _loc3_ = Vector2D.right;
         _loc5_ = _loc2_.clone();
         _loc5_.x = _loc5_.x + -59 * this.direction;
         _loc5_.y += -4;
         addSkillEntity2(_loc4_,_loc5_,_loc3_,null,2508,getHatredEntity());
      }
      
      protected function addSkillEntity2(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number = NaN, param6:ManEntity = null) : void
      {
         var _loc8_:Vector2D = new Vector2D(param6.position.x,param6.position.y - 40).subtract(param2);
         var _loc7_:Number = _loc8_.angle;
         if(this.direction == -1)
         {
         }
         param1 = param1.clone();
         param1.shootSpeedY = Math.sin(_loc7_) * param1.shootSpeedX;
         param1.shootSpeedX = Math.cos(_loc7_) * param1.shootSpeedX;
         GameFrame.juggler.delayCall(addSKillEntity,param5,param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,ArrowSkill2,1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(_loc14_)
         {
            _loc14_.setD(this.direction);
         }
         return _loc14_;
      }
   }
}

