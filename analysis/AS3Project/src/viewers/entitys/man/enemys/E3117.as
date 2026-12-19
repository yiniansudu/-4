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
   import viewers.entitys.man.SkillEntity;
   
   public class E3117 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _eff2:Boolean;
      
      private var _skillConfigvo2:SkillConfigVO;
      
      private var _skillConfigVo1speed:Number;
      
      public function E3117()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 16)
            {
               addEff2();
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         GameFrame.juggler.delayCall(addEff1_2,561);
         GameFrame.juggler.delayCall(addEff1_2,825);
         GameFrame.juggler.delayCall(addEff1_2,1122);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _eff2 = false;
      }
      
      private function addEff1_2() : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Number = NaN;
         var _loc1_:SkillEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
            _skillConfigVo1speed = _skillConfigVo1.shootSpeedX;
         }
         var _loc5_:Vector2D = this.position.clone();
         _loc5_.x = _loc5_.x + _skillConfigVo1.x * direction;
         _loc5_.y += _skillConfigVo1.y;
         var _loc4_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc4_)
         {
            _loc3_ = _loc4_.position.subtract(_loc5_);
            _loc2_ = _skillConfigVo1speed;
            _skillConfigVo1.shootSpeedX = Math.cos(_loc3_.angle) * _loc2_;
            _skillConfigVo1.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
            _loc1_ = addSKillEntity("effect1_1",_skillConfigVo1,_loc5_,true,this.userVo.campId);
            _loc1_.updateDirection(1);
         }
      }
      
      private function addEff2() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Vector2D = null;
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc3_:Number = 110;
         _skillConfigvo2 = this.skillConfigVo;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = new Vector2D();
            _loc1_.y = screenRange.x + 150;
            _loc1_.x = _loc3_ + 180 * _loc2_;
            GameFrame.juggler.delayCall(addEff2_1,Math.random() * 12 * 33,_loc1_);
            _loc2_++;
         }
      }
      
      private function addEff2_1(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Vector.<Texture> = _assetDict["ac"]["effect2_1"];
         var _loc3_:BitmapSprite = new BitmapSprite(_loc2_);
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         GameFrame.juggler.add(_loc3_);
         _loc3_.loop = false;
         _loc3_.playCompleteRemove = true;
         BattleMap.Ins.addChild(_loc3_);
         GameFrame.juggler.delayCall(addEff2_2,396,param1);
      }
      
      private function addEff2_2(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity("effect2_2",_skillConfigvo2,param1,true,this.userVo.campId);
      }
   }
}

