package viewers.entitys.horses
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3475_3;
   
   public class QingLuanEntity extends HorseEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function QingLuanEntity()
      {
         super();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         var _loc1_:Array = [{
            "x":183,
            "y":-58,
            "r":10
         },{
            "x":135,
            "y":45,
            "r":38
         }];
         GameFrame.juggler.delayCall(addeff2_1,330,_loc1_);
         var _loc2_:Array = [{
            "x":227,
            "y":-118,
            "r":10
         },{
            "x":174,
            "y":-25,
            "r":22
         },{
            "x":100,
            "y":84,
            "r":51
         }];
         GameFrame.juggler.delayCall(addeff2_1,825,_loc2_);
         var _loc3_:Array = [{
            "x":227,
            "y":-118,
            "r":10
         },{
            "x":195,
            "y":-48,
            "r":22
         },{
            "x":146,
            "y":34,
            "r":37
         },{
            "x":103,
            "y":124,
            "r":50
         }];
         GameFrame.juggler.delayCall(addeff2_1,1386,_loc3_);
      }
      
      private function addeff2_1(param1:Array) : void
      {
         var _loc7_:int = 0;
         var _loc5_:SkillConfigVO = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:Vector2D = null;
         var _loc2_:SkillEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 72)
         {
            return;
         }
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc5_ = _skillConfigVo2.clone();
            _loc3_ = _loc5_.shootSpeedX;
            _loc4_ = param1[_loc7_].r * 3.141592653589793 / 180;
            _loc5_.shootSpeedX = Math.cos(_loc4_) * _loc3_;
            _loc5_.shootSpeedX = Math.abs(_loc5_.shootSpeedX);
            _loc5_.shootSpeedY = Math.sin(_loc4_) * _loc3_;
            _loc6_ = this.position.clone();
            _loc6_.x = _loc6_.x + param1[_loc7_].x * this.direction;
            _loc6_.y += param1[_loc7_].y;
            _loc2_ = addSKillEntity("effect2_1",_loc5_,_loc6_,true,this.userVo.campId);
            _loc7_++;
         }
      }
      
      override protected function skill3() : void
      {
         var _loc6_:int = 0;
         var _loc5_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc1_:int = 0;
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = _skillConfigVo;
            _skillConfigVo3.shootTime = 10000;
         }
         var _loc4_:Array = [500,600,700,800,900,1000,1100,1200,1300,1400];
         _loc4_ = [];
         var _loc3_:Number = 94;
         var _loc8_:Number = _loc3_ + BattleModelManager.getIns().viewPort.x;
         _loc6_ = 0;
         while(_loc6_ < 10)
         {
            _loc4_.push(_loc8_);
            _loc8_ += _loc3_;
            _loc6_++;
         }
         var _loc2_:Array = MathUtil.randNum(0,9);
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc1_ = int(_loc2_[_loc7_]);
            _loc5_ = _skillConfigVo3.clone();
            GameFrame.juggler.delayCall(addeff3_1,_loc7_ * 30 * 33,_loc5_,new Vector2D(_loc4_[_loc1_],-100 + BattleModelManager.getIns().viewPort.y));
            _loc7_++;
         }
      }
      
      private function addeff3_1(param1:SkillConfigVO, param2:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(!param1.assetLink || param1.assetLink.length < 1)
         {
            throw new Error(param1.name + "assetLink=null");
         }
         var _loc3_:SkillEntity = addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,Skill3475_3);
         _loc3_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
      }
      
      override protected function skill4() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Entity = null;
         var _loc4_:Vector2D = null;
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = _skillConfigVo;
         }
         var _loc3_:Number = 165;
         var _loc2_:Array = BattleModelManager.getIns().getManNoCamp(this.userVo.campId);
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc5_];
            _loc4_ = _loc1_.position.clone();
            GameFrame.juggler.delayCall(addSkill4_1,_loc3_,_loc4_);
            _loc5_++;
         }
      }
      
      private function addSkill4_1(param1:Vector2D) : void
      {
         addSKillEntity(_skillConfigVo4.assetLink[0],_skillConfigVo4,param1,true,this.userVo.campId);
      }
   }
}

