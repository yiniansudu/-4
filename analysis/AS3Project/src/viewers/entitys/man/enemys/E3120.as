package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3120 extends MonsterEntity
   {
      
      private var _oldx:Object;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3120()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(isReadyCanAI == false)
         {
            return;
         }
         super.toAttack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill2() : void
      {
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc3_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            _loc3_.x += this.direction * 600;
            if(_loc3_.x < screenRange.x + screenRange.width - 50)
            {
               if(_loc3_.x < screenRange.x + 50)
               {
               }
            }
         }
         var _loc1_:Vector2D = this.position.subtract(_loc3_);
         skillConfigVo.shootSpeedX = Math.abs(_loc1_.x) / (skillConfigVo.shootTime / 1000) / 3;
         super.skill2();
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         var _loc3_:int = 0;
         var _loc4_:Vector2D = null;
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
            param1.addXPTotal = 0;
            _loc3_ = 0;
            while(_loc3_ < param1.subs.length)
            {
               param1 = param1.subs[_loc3_];
               param1.addXPTotal = 0;
               _loc3_++;
            }
            BattleModelManager.getIns().setAttackedTotalNum(this.userVo.entitieId,param1.id,0,this.userVo.type,this.userVo.campId);
            this.userVo.nowSkillHit = 0;
            this.toIdle();
            if(param1.shootDisDelay < 33)
            {
               throw new Error("shootDisDelay值不合法,多久出现");
            }
            isReadyCanAI = false;
            this.display.visible = false;
            _loc4_ = this.position.clone();
            addSKillEntity("effect3",param1,_loc4_,false,this.userVo.campId);
            GameFrame.juggler.delayCall(onDrop,param1.shootDisDelay);
         }
      }
      
      private function onDrop() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Vector2D = this.position;
         if(this.position.x >= this.screenRange.x + this.screenRange.width / 2)
         {
            _loc3_.x = this.screenRange.x + 50;
            updateDirection(1);
         }
         else
         {
            _loc3_.x = this.screenRange.x + this.screenRange.width - 50;
            updateDirection(-1);
         }
         this.bodyPosition.x = _loc3_.x;
         var _loc1_:Vector.<Texture> = _assetDict["ac"]["effect3_1"];
         var _loc2_:BitmapSprite = new BitmapSprite(_loc1_);
         _loc2_.x = _loc3_.x;
         _loc2_.y = _loc3_.y;
         GameFrame.juggler.add(_loc2_);
         _loc2_.loop = false;
         _loc2_.playCompleteRemove = true;
         BattleMap.Ins.addChild(_loc2_);
         _loc2_.scaleX = this.direction;
         GameFrame.juggler.delayCall(addEff3_2,231);
      }
      
      override public function canCollide() : Boolean
      {
         if(this.display.visible == false)
         {
            return false;
         }
         return super.canCollide();
      }
      
      private function addEff3_2() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.display.visible = true;
         this.isReadyCanAI = true;
      }
   }
}

