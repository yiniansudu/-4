package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3310 extends MonsterEntity
   {
      
      private var _nowLife:int = 1;
      
      private var mcs:Dictionary = new Dictionary();
      
      private var _eff3:Boolean;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _nowMc:MovieClip;
      
      private var _son:Entity;
      
      private var effect5:Boolean;
      
      public function E3310()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff3 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 73)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 15)
            {
               addEffect3();
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function onNormalTextureReady() : void
      {
         getRes();
         super.onNormalTextureReady();
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 75)
         {
            isUnbeatable = false;
            this.userVo.AddAtk(this.userVo.atk * 0.05);
            this._nowLife++;
            ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
            effect5 = false;
            this._actionState = 0;
            toIdle();
            this.isReadyCanAI = true;
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(effect5)
         {
            _actionState = 75;
            return;
         }
         super.updateAnimation(param1);
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         super.onUpdateAnimationAfter();
         if(!assetDict)
         {
            return;
         }
         if(!_normalUrl)
         {
            getRes();
         }
         var _loc1_:Class = AssetManager.getIns().getClass(_normalUrl,"mc_" + ActionState.getName(currentActionState));
         var _loc2_:MovieClip = this.mcs[ActionState.getName(currentActionState)];
         if(!_loc2_)
         {
            _loc2_ = new _loc1_();
            this.mcs[ActionState.getName(currentActionState)] = _loc2_;
         }
         updateWeiBa(_loc2_);
         nowAnimation.addChildAt(_loc2_,0);
         _nowMc = _loc2_;
      }
      
      private function updateWeiBa(param1:MovieClip) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         if(!param1)
         {
            return;
         }
         var _loc5_:int = 0;
         while(_loc5_ < param1.numChildren)
         {
            _loc2_ = param1.getChildAt(_loc5_) as MovieClip;
            if(_loc2_)
            {
               _loc3_ = _loc2_.name;
               _loc4_ = int(_loc3_.split("_")[1]);
               if(_loc4_ > this._nowLife)
               {
                  _loc2_.visible = false;
               }
               else
               {
                  _loc2_.visible = true;
               }
            }
            _loc5_++;
         }
      }
      
      override public function setToDie() : void
      {
         if(_son)
         {
            MonsterEntity(_son).goToDie();
            _son = null;
         }
         if(this._nowLife < 9)
         {
            isUnbeatable = true;
            this.userVo.isDie = false;
            this.userVo.AddHpMax(this.userVo.hpMax * 0.05);
            this.userVo.setHP(this.userVo.hpMax);
            this.isReadyCanAI = false;
            if(!effect5)
            {
               this._isAttack = false;
               this._actionState = 0;
               this.setVelocity(0,0);
               toAttack(75);
               effect5 = true;
               return;
            }
            return;
         }
         super.setToDie();
      }
      
      override protected function getNeedCheckCanRelease(param1:int) : Boolean
      {
         if(param1 == 75)
         {
            return false;
         }
         return super.getNeedCheckCanRelease(param1);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      private function addEffect3() : void
      {
         var _loc5_:Vector2D = null;
         var _loc2_:SkillConfigVO = null;
         var _loc4_:int = 0;
         if(_eff3)
         {
            return;
         }
         _eff3 = true;
         var _loc3_:Array = [-200,-150,-100,-50,0,50,100,150,200];
         var _loc1_:Array = [0,150,300,450,600,750,900,1050,1200];
         MathUtil.randArr(_loc1_);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = this.position.clone();
            _loc5_.x = _loc5_.x + _loc3_[_loc4_];
            _loc2_ = _skillConfigVo3.clone();
            _loc2_.shootSpeedY *= -1;
            GameFrame.juggler.delayCall(eff31,_loc1_[_loc4_],_loc2_,_loc5_);
            _loc4_++;
         }
         GameFrame.juggler.delayCall(addEffect32,2000);
      }
      
      private function addEffect32() : void
      {
         var _loc1_:Vector2D = null;
         var _loc7_:Vector2D = null;
         var _loc4_:SkillConfigVO = null;
         var _loc6_:int = 0;
         var _loc5_:Array = [-200,-150,-100,-50,0,50,100,150,200];
         var _loc2_:Array = [0,150,300,450,600,750,900,1050,1200];
         MathUtil.randArr(_loc2_);
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc3_)
         {
            _loc1_ = _loc3_.position.clone();
         }
         else
         {
            _loc1_ = this.position.clone();
         }
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc7_ = _loc1_.clone();
            _loc7_.x = _loc7_.x + _loc5_[_loc6_];
            _loc7_.y = 0;
            _loc4_ = _skillConfigVo3.clone();
            _loc4_.assetLink = ["effect3_2","effect3_3"];
            _loc4_.shootSpeedY;
            GameFrame.juggler.delayCall(eff32,_loc2_[_loc6_],_loc4_,_loc7_);
            _loc6_++;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         if(73 == this.currentActionState)
         {
            if(!_skillConfigVo3)
            {
               _skillConfigVo3 = skillConfigVo;
            }
         }
         super.onBeginSkil();
      }
      
      override public function addSon(param1:Entity) : void
      {
         _son = param1;
         super.addSon(param1);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(_son && _son.isDie == false)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      private function eff31(param1:SkillConfigVO, param2:Vector2D) : void
      {
         addSKillEntity("effect3_1",param1,param2,true,this.userVo.campId);
      }
      
      private function eff32(param1:SkillConfigVO, param2:Vector2D) : void
      {
         addSKillEntity("effect3_2",param1,param2,true,this.userVo.campId);
      }
   }
}

