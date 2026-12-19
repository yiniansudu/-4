package viewers.entitys.man.skills.ts2
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.TS2Entity;
   
   public class TS2Skill3 implements IAnimatable
   {
      
      private var skill:SkillConfigVO;
      
      private var _effect3_1:BitmapSprite;
      
      private var _effect4_2:SkillEntity;
      
      private var _effect3_3:BitmapSprite;
      
      private var parent2:TS2Entity;
      
      private var pos:Vector2D;
      
      private var dir:int = 0;
      
      public function TS2Skill3(param1:Vector.<Texture>, param2:Vector.<Texture>, param3:Vector.<Texture>, param4:SkillConfigVO, param5:Vector2D, param6:TS2Entity)
      {
         super();
         this.pos = param5;
         this.parent2 = param6;
         this.skill = param4;
         this.dir = this.parent2.direction;
         _effect3_1 = new BitmapSprite(param1);
         _effect3_1.x = param5.x + param4.x * parent2.direction;
         _effect3_1.y = param5.y + param4.y;
         _effect3_1.loop = false;
         var _loc7_:Armature = param6.getSkillArmature("effect3_1");
         if(_loc7_)
         {
            _loc7_.animation.stop();
            _loc7_.animation.gotoAndPlay("effect3_1");
            _loc7_.animation.timeScale = 1;
            _effect3_1.addChild(_loc7_.display as DisplayObject);
            _effect3_1.addArmatures(_loc7_);
         }
         BattleMap.Ins.addChild2(_effect3_1);
         GameFrame.juggler.add(_effect3_1);
         _effect3_3 = new BitmapSprite(param3);
         _effect3_3.x = param5.x + param4.x * parent2.direction;
         _effect3_3.y = param5.y + param4.y;
         _effect3_3.loop = false;
         _loc7_ = param6.getSkillArmatureAlone("effect3_3");
         if(_loc7_)
         {
            _loc7_.animation.stop();
            _loc7_.animation.gotoAndPlay("effect3_3");
            _loc7_.animation.timeScale = 1;
            _effect3_3.addChild(_loc7_.display as DisplayObject);
            _effect3_3.addArmatures(_loc7_);
         }
         GameFrame.juggler.add(this);
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_effect3_1)
         {
            if(_effect3_1.isComplete)
            {
               _effect3_1.destroy();
               _effect3_1 = null;
               _effect4_2 = parent2.addSKillEntity("effect3_2",this.skill,pos,true,parent2.userVo.campId,2,2,2,1,null,this.dir);
            }
         }
         if(_effect4_2)
         {
            if(_effect4_2.deleted)
            {
               _effect4_2 = null;
               GameFrame.juggler.add(_effect3_3);
               BattleMap.Ins.addChild2(_effect3_3);
            }
         }
         if(_effect3_3)
         {
            if(_effect3_3.isComplete)
            {
               _effect3_3 = null;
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
         if(_effect3_1)
         {
            _effect3_1.destroy();
            _effect3_1 = null;
         }
         if(_effect4_2)
         {
            _effect4_2.destory();
            _effect4_2 = null;
         }
         if(_effect3_3)
         {
            _effect3_3.destroy();
            _effect3_3 = null;
         }
      }
   }
}

