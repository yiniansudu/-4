package viewers.component
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import models.vo.SkillConfigVO;
   
   public class CDEffMc implements IAnimatable
   {
      
      private var _display:DisplayObject;
      
      private var sk:SkillConfigVO;
      
      private var mc:MovieClip;
      
      public function CDEffMc(param1:SkillConfigVO)
      {
         super();
         this.sk = param1;
         var _loc3_:String = "cdTime";
         var _loc2_:Class = AssetManager.getIns().getClass("mission",_loc3_);
         mc = new _loc2_();
         _display = mc;
         mc.gotoAndStop(mc.totalFrames);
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
         var _loc2_:int = (sk.cd - sk.nowCD) / sk.cd * 100;
         mc.gotoAndStop(_loc2_);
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

