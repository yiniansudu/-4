package viewers.component
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   
   public class NeZhaEffMc implements IAnimatable
   {
      
      private var _display:DisplayObject;
      
      private var sk:SkillConfigVO;
      
      private var mc:MovieClip;
      
      private var userVo:UserVO;
      
      private var man:*;
      
      public function NeZhaEffMc(param1:UserVO)
      {
         super();
         var _loc3_:String = "nz_openEff";
         var _loc2_:Class = AssetManager.getIns().getClass("mission",_loc3_);
         mc = new _loc2_();
         _display = mc;
         mc.mouseChildren = mc.mouseEnabled = false;
         this.userVo = param1;
         this.man = BattleModelManager.getIns().getPlayerByEntityId(param1.entitieId);
         if(GameFrame.juggler)
         {
            GameFrame.juggler.add(this);
         }
      }
      
      public function get display() : DisplayObject
      {
         return _display;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(this.man)
         {
            if(this.man.isSkill4Open)
            {
               this.display.visible = true;
            }
            else
            {
               this.display.visible = false;
            }
         }
      }
      
      public function destroy() : void
      {
         if(_display.parent && _display.parent.contains(_display))
         {
            _display.parent.removeChild(_display);
         }
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
      }
   }
}

