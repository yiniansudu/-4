package viewers.entitys.man.skills.ts2
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.TS2Entity;
   
   public class TS2Skill4 implements IAnimatable
   {
      
      private var skill:SkillConfigVO;
      
      private var _effect4_1:BitmapSprite;
      
      private var _effect4_2:SkillEntity;
      
      private var _effect4_3:BitmapSprite;
      
      private var parent2:TS2Entity;
      
      private var pos:Vector2D;
      
      private var _totalTime:int = 2000;
      
      private var pos2:Vector2D;
      
      public function TS2Skill4(param1:Vector.<Texture>, param2:Vector.<Texture>, param3:Vector.<Texture>, param4:SkillConfigVO, param5:Vector2D, param6:TS2Entity)
      {
         var _loc7_:Armature = null;
         super();
         this.pos = param5;
         this.parent2 = param6;
         this.skill = param4;
         _effect4_1 = new BitmapSprite(param1);
         _effect4_1.x = param5.x + param4.x * parent2.direction;
         _effect4_1.y = param5.y + param4.y;
         pos2 = new Vector2D(param5.x + param4.x * parent2.direction,param5.y + param4.y);
         _effect4_1.loop = false;
         _loc7_ = param6.getSkillArmature("effect4_1");
         if(_loc7_)
         {
            _loc7_.animation.stop();
            _loc7_.animation.gotoAndPlay("effect4_1");
            _loc7_.animation.timeScale = 1;
            _effect4_1.addChild(_loc7_.display as DisplayObject);
            _effect4_1.addArmatures(_loc7_);
         }
         BattleMap.Ins.addChild1(_effect4_1);
         GameFrame.juggler.add(_effect4_1);
         _effect4_3 = new BitmapSprite(param3);
         _effect4_3.x = param5.x + param4.x * parent2.direction;
         _effect4_3.y = param5.y + param4.y;
         _effect4_3.loop = false;
         _loc7_ = param6.getSkillArmatureAlone("effect4_3");
         if(_loc7_)
         {
            _loc7_.animation.stop();
            _loc7_.animation.gotoAndPlay("effect4_3");
            _loc7_.animation.timeScale = 1;
            _effect4_3.addChild(_loc7_.display as DisplayObject);
            _effect4_3.addArmatures(_loc7_);
         }
         GameFrame.juggler.add(this);
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_totalTime >= 2000)
         {
            _totalTime -= 2000;
            addBuff();
         }
         _totalTime += param1;
         if(_effect4_1)
         {
            if(_effect4_1.isComplete)
            {
               _effect4_1.destroy();
               _effect4_1 = null;
               _effect4_2 = parent2.addSKillEntity("effect4_2",this.skill,pos,true,parent2.userVo.campId,1,2,2,parent2.layerIndex);
            }
         }
         if(_effect4_2)
         {
            if(_effect4_2.deleted)
            {
               _effect4_2 = null;
               GameFrame.juggler.add(_effect4_3);
               BattleMap.Ins.addChild1(_effect4_3);
            }
         }
         if(_effect4_3)
         {
            if(_effect4_3.isComplete)
            {
               _effect4_3 = null;
               destroy();
            }
         }
      }
      
      private function addBuff() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Entity = null;
         var _loc1_:Rectangle = new Rectangle(this.pos2.x - 270,this.pos2.y - 125,540,480);
         var _loc3_:Array = BattleModelManager.getIns().getManInRecViewBy(this.parent2,this.parent2.userVo.campId,[],_loc1_,true);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            BuffModelManager.getIns().createMyBuf(_loc2_.userVo,skill);
            _loc4_++;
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
            _effect4_2.destory();
            _effect4_2 = null;
         }
         if(_effect4_3)
         {
            _effect4_3.destroy();
            _effect4_3 = null;
         }
      }
   }
}

