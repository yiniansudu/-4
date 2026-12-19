package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.ArrowSkill2;
   
   public class E3621 extends MonsterEntity
   {
      
      private var _playerPos:Vector2D;
      
      private var _effect2_1:SkillEntity;
      
      private var effect2_1Pos:Vector2D;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _zaoHuan3:Boolean;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _effect4_1:SkillEntity;
      
      private var _effect4_2:SkillEntity;
      
      private var hurtMan:PlayerEntity;
      
      private var _effect4_5:Boolean;
      
      public function E3621()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         if(currentActionState == 72)
         {
            if(!_skillConfigVo2)
            {
               _skillConfigVo2 = skillConfigVo;
            }
         }
         super.onBeginSkil();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         _zaoHuan3 = false;
         if(!_skillConfigVo3)
         {
            this._skillConfigVo3 = skillConfigVo;
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            this._skillConfigVo4 = skillConfigVo;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(_effect2_1 && _effect2_1.deleted)
         {
            _effect2_1 = null;
            _loc3_ = this._skillConfigVo2.clone();
            _loc3_.arrow = 0;
            _loc3_.assetLink = ["effect2_2"];
            _loc3_.x = _loc3_.y = 0;
            _loc3_.shootSpeedX = 0;
            _loc3_.shootSpeedY = 0;
            _loc3_.shootTime = 0;
            _loc3_.x = _loc3_.y = 0;
            addSKillEntity(_loc3_.assetLink[0],_loc3_,this.effect2_1Pos,false,this.userVo.campId,1,2,2,-1,null,this.direction);
         }
         if(currentActionState == 73 && nowAnimation)
         {
            if(nowAnimation.currentFrame >= 16 && _zaoHuan3 == false)
            {
               _zaoHuan3 = true;
               _skillConfigVo3.summonCoord = new Point(130 + Math.random() * 60,0);
               checkZhaoHuan2(_skillConfigVo3);
               _skillConfigVo3.summonCoord = new Point(130 + Math.random() * 60,0);
               checkZhaoHuan2(_skillConfigVo3);
               _skillConfigVo3.summonCoord = new Point(130 + Math.random() * 60,0);
               checkZhaoHuan2(_skillConfigVo3);
            }
         }
         else if(currentActionState == 74 && nowAnimation)
         {
            if(nowAnimation.currentFrame >= 95 && _effect4_1 && hurtMan && !_effect4_5)
            {
               _effect4_5 = true;
               BuffModelManager.getIns().createBuff([2005801],[],1,hurtMan.userVo,null);
               _loc2_ = -hurtMan.userVo.hpMax / 2;
               hurtMan.userVo.updateHP(_loc2_,true);
               _loc2_ = -hurtMan.userVo.mpMax / 2;
               hurtMan.userVo.updateMp(_loc2_,true);
            }
         }
      }
      
      private function getPlayerPos() : void
      {
         var _loc1_:PlayerEntity = null;
         _loc1_ = this.getPlayer1();
         if(!_loc1_)
         {
            _loc1_ = this.getPlayer2();
         }
         if(!_loc1_)
         {
            _loc1_ = this.getHatredEntity();
         }
         if(_loc1_)
         {
            _playerPos = _loc1_.position.clone();
         }
         else
         {
            _playerPos = this.position.add(Vector2D.weak(this.direction * 200,this.position.y));
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc17_:Vector2D = null;
         var _loc16_:Vector2D = null;
         var _loc15_:Number = NaN;
         _loc15_ = NaN;
         var _loc14_:SkillEntity = null;
         if(param1 == "effect2_1")
         {
            this.getPlayerPos();
            _loc16_ = this._playerPos.clone();
            _loc16_.y = _loc16_.y - 300;
            _loc17_ = _loc16_.subtract(this.position);
            _loc15_ = 200;
            param2.shootTime = Math.abs(_loc17_.x) / _loc15_ * 1000 / 3;
            param2.shootSpeedX = Math.abs(Math.cos(_loc17_.angle) * _loc15_);
            param2.shootSpeedY = Math.sin(_loc17_.angle) * _loc15_;
            effect2_1Pos = new Vector2D(_loc16_.x,540);
         }
         if(param1 == "effect4_1")
         {
            param2 = param2.clone();
            getPlayerPos();
            _effect2_1 = _loc14_;
            _loc16_ = this.position.clone();
            _loc16_.x = _loc16_.x + param2.x * this.direction;
            _loc16_.y += param2.y;
            _loc17_ = this._playerPos.subtract(_loc16_);
            _loc15_ = 0.1;
            param2.shootSpeedX = Math.cos(_loc17_.angle) * _loc15_;
            param2.shootSpeedY = Math.sin(_loc17_.angle) * _loc15_;
            param2.isCanMove = false;
            param4 = false;
            param11 = 1;
            param2.x = 0;
            param2.y = 0;
            param3 = _loc16_;
            param10 = ArrowSkill2;
         }
         _loc14_ = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect2_1")
         {
            _effect2_1 = _loc14_;
         }
         if(param1 == "effect4_1")
         {
            _effect4_1 = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      protected function checkZhaoHuan2(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
      }
      
      override protected function onHurt() : void
      {
         var _loc1_:Boolean = false;
         if(currentActionState == 74)
         {
            if(attackUserVo)
            {
               if(attackUserVo.charID == 439000004 || attackUserVo.charID == 449000016 || attackUserVo.charID == 469000004)
               {
                  _loc1_ = true;
               }
            }
            if(_loc1_)
            {
               this._buff_ba_ti2 = false;
               if(this._effect4_1)
               {
                  this._effect4_1.destory();
                  this._effect4_1 = null;
               }
            }
            else
            {
               this._buff_ba_ti2 = true;
            }
         }
         super.onHurt();
         this._buff_ba_ti2 = false;
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc7_:Vector2D = null;
         var _loc5_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc8_:SkillConfigVO = null;
         var _loc4_:Number = NaN;
         super.attacked(param1,param2,param3);
         if(this._skillConfigVo4 && param3.id == this._skillConfigVo4.id)
         {
            _loc7_ = param1.position.clone();
            _loc5_ = _effect4_1.position.clone();
            _loc6_ = _loc5_.subtract(_loc7_);
            _loc8_ = this._skillConfigVo4.clone();
            _loc8_.assetLink = ["effect4_2"];
            _loc8_.x = _loc8_.y = 0;
            _loc8_.shootTime = 500;
            _loc4_ = 0.1;
            _loc8_.shootSpeedX = Math.cos(_loc6_.angle) * _loc4_;
            _loc8_.shootSpeedY = Math.sin(_loc6_.angle) * _loc4_;
            _loc8_.isCanMove = false;
            _effect4_2 = addSKillEntity(_loc8_.assetLink[0],_loc8_,_loc7_,false,0,1,2,2,-1,ArrowSkill2,1);
            this.hurtMan = param1;
            _effect4_5 = false;
         }
      }
   }
}

