package viewers.entitys.horses
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.filters.ColorMatrixFilter;
   import models.managers.BattleModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3475_3;
   import viewers.entitys.man.enemys.skills.SkillArrowGround;
   import viewers.entitys.man.enemys.skills.SkillArrowGround_huoQiLing3;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class HuoQiLingEntity extends HorseEntity
   {
      
      private var _canZ1:Boolean;
      
      private var _canZ2:Boolean;
      
      private var _effect1_1:SkillEntity;
      
      private var url:String;
      
      private var _xis:Vector.<Object> = new Vector.<Object>();
      
      private var _xi:Boolean;
      
      private var _fan:Boolean;
      
      private var _skill1Rotation:Number;
      
      private var grayFilter:ColorMatrixFilter = new ColorMatrixFilter([0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0,0,0,1,0]);
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skill3:Boolean;
      
      private var _effect4_1:SkillEntity;
      
      private var _effect4_2:SkillEntity;
      
      private var mc:MovieClip;
      
      public function HuoQiLingEntity()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      private function addeff1_1(param1:SkillConfigVO, param2:Vector2D) : SkillEntity
      {
         if(isDie || deleted)
         {
            return null;
         }
         if(!param1.assetLink || param1.assetLink.length < 1)
         {
            throw new Error(param1.name + "assetLink=null");
         }
         var _loc3_:SkillEntity = addSKillEntity(param1.assetLink[0],param1,param2,true,this.userVo.campId,1,2,2,-1,SkillArrowGround);
         _loc3_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
         return _loc3_;
      }
      
      override protected function skill2() : void
      {
         if(!this._skillConfigVo2)
         {
            this._skillConfigVo2 = this.skillConfigVo;
         }
         super.skill2();
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:SkillConfigVO = this._skillConfigVo2.clone();
         _loc1_.x = -262;
         GameFrame.juggler.delayCall(addSKillEntity,495,_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId);
         _loc1_ = this._skillConfigVo2.clone();
         _loc1_.x = 155;
         GameFrame.juggler.delayCall(addSKillEntity,792,_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId);
         _loc1_ = this._skillConfigVo2.clone();
         _loc1_.x = 327;
         GameFrame.juggler.delayCall(addSKillEntity,330,_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId);
         _loc1_ = this._skillConfigVo2.clone();
         _loc1_.x = 478;
         GameFrame.juggler.delayCall(addSKillEntity,594,_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId);
         _loc1_ = this._skillConfigVo2.clone();
         _loc1_.x = -418;
         GameFrame.juggler.delayCall(addSKillEntity,594,_loc1_.assetLink[0],_loc1_,_loc2_,true,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         if(!this._skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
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
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = skillConfigVo;
         }
         super.skill4();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:Array = null;
         var _loc17_:PlayerEntity = null;
         var _loc16_:Vector2D = null;
         if(param1 == "effect3_1")
         {
            _loc15_ = BattleModelManager.getIns().getManInNearViewByX(this,[]);
            if(_loc15_ && _loc15_.length > 0)
            {
               _loc17_ = _loc15_[0];
            }
            param3 = param3.clone();
            param3.y = -100 + BattleModelManager.getIns().viewPort.y;
            if(_loc17_)
            {
               _loc16_ = _loc17_.position.clone();
               param3.x = _loc16_.x;
            }
            param10 = SkillArrowGround_huoQiLing3;
         }
         else if(param1 == "effect2_1")
         {
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect3_1")
         {
            _loc14_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc14_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100;
         }
         return _loc14_;
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param2)
         {
            param2.x = 40 * this.direction;
            param2.y = -60;
         }
      }
      
      override protected function onUpdateBuffEffectDir(param1:BuffEffectEntity) : void
      {
         if(param1)
         {
            param1.x = 40 * param1.scaleX;
            param1.y = -60;
         }
      }
   }
}

