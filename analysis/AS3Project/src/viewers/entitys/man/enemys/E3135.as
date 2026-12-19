package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3135 extends MonsterEntity
   {
      
      private var _sons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _sonIds:Array = [3137,3138,3139,3140,3141,3142,3143];
      
      private var _sonIds1:Array = [3137,3138,3139,3140,3141];
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:Object;
      
      private var _dieTotal:int = 0;
      
      private var _sonAllAdded:Boolean;
      
      public function E3135()
      {
         super();
      }
      
      override public function canCollide() : Boolean
      {
         return false;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:MonsterEntity = null;
         var _loc3_:int = 0;
         if(_sons.length < 7 && _sonAllAdded == false)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds[_sons.length]) as MonsterEntity;
            if(_loc2_)
            {
               _sons.push(_loc2_);
            }
         }
         else
         {
            _sonAllAdded = true;
         }
         if(_sonAllAdded)
         {
            _loc3_ = 0;
            while(_loc3_ < _sons.length)
            {
               if(_sons[_loc3_].isDie || _sons[_loc3_].deleted)
               {
                  _dieTotal = _dieTotal + 1;
                  _sons.splice(_loc3_,1);
                  break;
               }
               _loc3_++;
            }
            if(_dieTotal == _sonIds.length)
            {
               goToDie();
               ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this.userVo);
               return;
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         super.addHurtEffect(param1);
         var _loc2_:Vector.<Texture> = _assetDict["ac"]["hurtStand"];
         var _loc3_:BitmapSprite = new BitmapSprite(_loc2_);
         _loc3_.x = this.position.x;
         _loc3_.y = this.position.y;
         GameFrame.juggler.add(_loc3_);
         _loc3_.loop = false;
         _loc3_.playCompleteRemove = true;
         this.display.addChild(_loc3_);
      }
      
      override protected function getNeedReleaseDieSkill() : Boolean
      {
         return true;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill1() : void
      {
         var _loc6_:Vector2D = null;
         var _loc1_:MonsterEntity = null;
         var _loc5_:int = 0;
         super.skill1();
         if(this.isDie || this.deleted)
         {
            return;
         }
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         var _loc3_:SkillConfigVO = _skillConfigVo1;
         var _loc4_:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
         _loc5_ = 0;
         while(_loc5_ < _sons.length)
         {
            if(_sonIds1.indexOf(_sons[_loc5_].manConfigVo.id) != -1)
            {
               _loc4_.push(_sons[_loc5_]);
            }
            _loc5_++;
         }
         var _loc2_:Array = MathUtil.randNum(0,_loc4_.length - 1);
         if(_loc4_.length > 0)
         {
            _loc1_ = _loc4_[_loc2_[0]];
            _loc1_.toIdle();
            _loc1_.toAttack(71);
            _loc6_ = _loc1_.position.clone();
            _loc6_.y = 550;
            GameFrame.juggler.delayCall(addSKillEntity,1188,"effect1_1",_loc3_,_loc6_,true,this.userVo.campId,1,2,2,this.layerIndex + 10);
         }
         if(_loc4_.length > 1)
         {
            _loc1_ = _loc4_[_loc2_[1]];
            _loc1_.toIdle();
            _loc1_.toAttack(71);
            _loc6_ = _loc1_.position.clone();
            _loc6_.y = 550;
            GameFrame.juggler.delayCall(addSKillEntity,1188,"effect1_1",_loc3_,_loc6_,true,this.userVo.campId,1,2,2,this.layerIndex + 10);
         }
         _loc4_ = null;
      }
      
      override protected function skill2() : void
      {
         var _loc1_:MonsterEntity = null;
         var _loc2_:int = 0;
         super.skill2();
         if(this.isDie || this.deleted)
         {
            return;
         }
         _skillConfigVo2 = skillConfigVo;
         var _loc3_:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
         _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds[_sonIds.length - 2]) as MonsterEntity;
         if(_loc1_)
         {
            _loc3_.push(_loc1_);
         }
         _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_sonIds[_sonIds.length - 1]) as MonsterEntity;
         if(_loc1_)
         {
            _loc3_.push(_loc1_);
         }
         if(_loc3_.length > 0)
         {
            _loc2_ = Math.random() * _loc3_.length;
            _loc1_ = _loc3_[_loc2_];
            GameFrame.juggler.delayCall(skill21,0,_loc1_);
         }
      }
      
      private function skill21(param1:MonsterEntity) : void
      {
         var _loc7_:Vector2D = null;
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc6_:SkillConfigVO = _skillConfigVo2.clone();
         var _loc5_:PlayerEntity = this.userVo.getHatredEntity();
         _loc7_ = new Vector2D(param1.position.x + direction * 100,param1.position.y);
         if(_loc5_)
         {
            _loc7_ = _loc5_.position.clone();
         }
         var _loc4_:Vector2D = _loc7_.subtract(param1.position);
         _loc4_ = _loc4_.normalize();
         var _loc3_:Number = _loc6_.shootSpeedX;
         _loc4_ = _loc4_.multiply(_loc3_);
         _loc6_.shootSpeedX = _loc4_.x;
         _loc6_.shootSpeedY = _loc4_.y;
         param1.toIdle();
         param1.toAttack(71);
         _loc7_ = param1.position.clone();
         var _loc2_:int = 1;
         GameFrame.juggler.delayCall(addSKillEntitys2,1188,_loc6_,_loc7_,_loc2_);
      }
      
      private function addSKillEntitys2(param1:SkillConfigVO, param2:Vector2D, param3:int) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc4_:SkillEntity = addSKillEntity("effect2_1",param1,param2,true,this.userVo.campId,1,2,2,this.layerIndex + 10,null,param3);
      }
   }
}

