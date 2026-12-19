package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3155 extends MonsterEntity
   {
      
      private var _proSkill:SkillConfigVO;
      
      private var _eff3:Boolean;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3155()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(_actionState == 73 || _eff3)
         {
            return;
         }
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override public function canCollide() : Boolean
      {
         if(_actionState == 73)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override public function canAttCollide() : Boolean
      {
         if(_actionState == 73)
         {
            return false;
         }
         return super.canAttCollide();
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         var _loc5_:Vector2D = null;
         var _loc3_:Vector.<Texture> = undefined;
         var _loc4_:BitmapSprite = null;
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
            if(_AI)
            {
               _AI.destroy();
            }
            _eff3 = true;
            this.display.alpha = 1;
            _proSkill = param1;
            isReadyCanAI = false;
            this.display.visible = false;
            GameFrame.juggler.delayCall(addsss,1089);
            _loc5_ = this.position.clone();
            _loc3_ = _assetDict["ac"]["effect3"];
            _loc4_ = new BitmapSprite(_loc3_);
            _loc4_.x = _loc5_.x;
            _loc4_.y = _loc5_.y;
            GameFrame.juggler.add(_loc4_);
            _loc4_.loop = false;
            _loc4_.playCompleteRemove = true;
            BattleMap.Ins.addChild(_loc4_);
            GameFrame.juggler.delayCall(show,1650);
         }
      }
      
      private function show() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.display.visible = true;
         _eff3 = false;
         isReadyCanAI = true;
         toIdle();
      }
      
      private function addsss() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         checkZhaoHuan(_proSkill);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 73)
         {
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function skill4() : void
      {
         if(_skillConfigVo4 == null)
         {
            _skillConfigVo4 = skillConfigVo.clone();
         }
         super.skill4();
         var _loc4_:Vector2D = this.position.clone();
         _loc4_.x = _loc4_.x + this.direction * 100;
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc3_)
         {
            _loc4_ = _loc3_.position;
         }
         var _loc2_:Vector2D = _loc4_.subtract(this.position);
         _loc2_ = _loc2_.normalize();
         var _loc1_:Number = _skillConfigVo4.shootSpeedX;
         _loc2_ = _loc2_.multiply(_loc1_);
         skillConfigVo.shootSpeedX = Math.abs(_loc2_.x);
         skillConfigVo.shootSpeedY = _loc2_.y;
      }
      
      override protected function idle() : void
      {
         if(_eff3)
         {
            return;
         }
         super.idle();
      }
   }
}

