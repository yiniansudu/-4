package viewers.component
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   
   public class YutuEffMc implements IAnimatable
   {
      
      private var _display:DisplayObject;
      
      private var sk:SkillConfigVO;
      
      private var mc:MovieClip;
      
      private var userVo:UserVO;
      
      public function YutuEffMc(param1:SkillConfigVO, param2:UserVO)
      {
         super();
         this.sk = param1;
         var _loc4_:String = "yutuskilleff";
         var _loc3_:Class = AssetManager.getIns().getClass("mission",_loc4_);
         mc = new _loc3_();
         _display = mc;
         this.userVo = param2;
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
         if(this.userVo)
         {
            if(this.userVo.getLuoBoPercent() >= 1)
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

