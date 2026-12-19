package viewers.entitys.man.skills
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class TsSkill4 implements IAnimatable
   {
      
      private var _sk:SkillEntity;
      
      private var _isComplete:Boolean;
      
      private var skill:SkillConfigVO;
      
      private var _effect4_1:BitmapSprite;
      
      private var _effect4_2:BitmapSprite;
      
      public function TsSkill4(param1:Vector.<Texture>, param2:Vector.<Texture>, param3:SkillConfigVO)
      {
         super();
         this.skill = param3;
         _effect4_1 = new BitmapSprite(param1);
         _effect4_1.x = 0;
         _effect4_1.y = 0;
         _effect4_1.loop = false;
         GameFrame.juggler.add(_effect4_1);
         _effect4_2 = new BitmapSprite(param2);
         _effect4_2.x = 0;
         _effect4_2.y = -274;
         _effect4_2.loop = false;
         GameFrame.juggler.add(_effect4_2);
         GameFrame.juggler.add(this);
      }
      
      public function get effect4_2() : BitmapSprite
      {
         return _effect4_2;
      }
      
      public function get effect4_1() : BitmapSprite
      {
         return _effect4_1;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_effect4_1)
         {
            if(_effect4_1.isComplete)
            {
               _effect4_1.destroy();
               _effect4_1 = null;
               destroy();
            }
         }
         if(_effect4_2)
         {
            if(_effect4_2.isComplete)
            {
               _effect4_2.destroy();
               _effect4_2 = null;
               destroy();
            }
         }
      }
      
      public function destroy() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         if(_effect4_1)
         {
            _effect4_1.destroy();
            _effect4_1 = null;
         }
         if(_effect4_2)
         {
            _effect4_2.destroy();
            _effect4_2 = null;
         }
      }
   }
}

