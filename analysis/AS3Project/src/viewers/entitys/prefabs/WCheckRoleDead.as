package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.ywxgame.models.manager.EventManager;
   import models.vo.UserVO;
   
   public class WCheckRoleDead extends WTrigger
   {
      
      private var _time:Number = 0;
      
      private var _hideBgs:Array = [];
      
      public function WCheckRoleDead(param1:ObjectVO)
      {
         super(param1);
         EventManager.on("onUserDead",this.onUserDead);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         EventManager.off("onUserDead",this.onUserDead);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(_hideBgs.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _hideBgs.length)
            {
               _hideBgs[_loc2_].alpha -= 0.1;
               _loc2_++;
            }
            if(_hideBgs[0].alpha <= 0)
            {
               _hideBgs.length = 0;
               this.destroy();
            }
         }
      }
      
      private function onUserDead(param1:UserVO) : void
      {
         this.onEnter(null);
         if(this.objvo.properties.hideBgs)
         {
            hideBgs(this.objvo.properties.hideBgs.split(","));
         }
         if(this.objvo.properties.showBgs)
         {
            showBgs(this.objvo.properties.showBgs.split(","));
         }
      }
      
      private function showBgs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = this.getBgByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
      }
      
      private function hideBgs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = this.getBgByName(param1[_loc3_]);
            if(_loc2_)
            {
               _hideBgs.push(_loc2_);
            }
            _loc3_++;
         }
      }
   }
}

