package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import dragonBones.events.FrameEvent;
   import flash.display.Sprite;
   import models.managers.BuffModelManager;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4050 extends E404950
   {
      
      private var skill1_2:Armature;
      
      private var buffIds:Array = [9902201];
      
      private var tar:PlayerEntity;
      
      private var skill2MaxLength:int = 400;
      
      private var lineoffset:Array;
      
      public function E4050()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.buffIds = this.userVo.configVo.param2.skill2.buffIds;
               this.skill2MaxLength = this.userVo.configVo.param2.skill2.lineMaxLength;
               this.lineoffset = this.userVo.configVo.param2.skill2.offset;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!this.buffIds)
         {
            this.buffIds = [9902201];
         }
         if(skill2MaxLength < 1)
         {
            skill2MaxLength = 400;
         }
         if(!lineoffset)
         {
            lineoffset = [0,0];
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toLine")
         {
            drawLine();
         }
      }
      
      private function drawLine() : void
      {
         breakLine();
         if(currentActionState == 72)
         {
            if(!tar)
            {
               tar = this.getPlayer();
               BuffModelManager.getIns().createBuff(buffIds,null,1,tar.userVo,this.userVo);
            }
            if(tar)
            {
               skill1_2 = this.getSkillArmatureAlone("effect2_1");
               skill1_2.animation.stop();
               skill1_2.animation.gotoAndPlay("effect2_1");
               this.display.parent.addChild(skill1_2.display as Sprite);
               updateLine();
            }
         }
      }
      
      private function breakLine() : void
      {
         var _loc1_:int = 0;
         if(tar)
         {
            _loc1_ = 0;
            while(_loc1_ < this.buffIds.length)
            {
               BuffModelManager.getIns().delByconfigId(tar.entitieId,this.buffIds[_loc1_]);
               _loc1_++;
            }
         }
         if(skill1_2)
         {
            skill1_2.display.parent.removeChild(skill1_2.display);
         }
         skill1_2 = null;
         tar = null;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(tar)
         {
            skill1_2.advanceTime(param1 / 1000);
            updateLine();
         }
      }
      
      private function updateLine() : void
      {
         skill1_2.display.x = this.position.x + lineoffset[0];
         skill1_2.display.y = this.position.y + lineoffset[1];
         var _loc1_:Vector2D = tar.position.clone();
         _loc1_.x += lineoffset[0];
         _loc1_.y += lineoffset[1];
         var _loc2_:Vector2D = tar.position.subtract(this.position);
         skill1_2.display.rotation = 0;
         skill1_2.display.width = 1;
         skill1_2.display.width = _loc2_.length;
         skill1_2.display.rotation = _loc2_.angle2;
         if(_loc2_.length >= this.skill2MaxLength || tar.isDie || tar.deleted)
         {
            breakLine();
         }
      }
      
      override public function destory() : void
      {
         breakLine();
         super.destory();
      }
      
      override public function setToDie() : void
      {
         breakLine();
         super.setToDie();
      }
   }
}

