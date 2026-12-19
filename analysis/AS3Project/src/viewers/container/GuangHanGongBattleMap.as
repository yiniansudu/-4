package viewers.container
{
   import com.game.engine.animation.Tween;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import modules.ApplicationFacade;
   import viewers.container.layers.TopLayerMediator;
   
   public class GuangHanGongBattleMap extends CatchPetBattleMap
   {
      
      public function GuangHanGongBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         super.onMapComplete(param1);
         _loc3_ = 0;
         while(_loc3_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc3_];
            if(_loc2_.name == "bg12" || _loc2_.name == "bg13" || _loc2_.name == "bg14" || _loc2_.name == "bg15")
            {
               _loc2_.visible = false;
            }
            _loc3_++;
         }
      }
      
      override public function goInNextScreen() : void
      {
         var _loc2_:TopLayerMediator = null;
         var _loc1_:Tween = null;
         super.goInNextScreen();
         removeEventListeners();
         pause();
         var _loc3_:TMXLayer = getBgByName("bg13");
         if(_loc3_)
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
            _loc2_.viewer.addChild(_loc3_);
            _loc3_.visible = true;
            _loc3_.alpha = 0;
            _loc1_ = new Tween(_loc3_,1000);
            _loc1_.animate("alpha",1);
            _loc1_.onComplete = bg13OnAlapha;
            GameFrame.juggler.add(_loc1_);
         }
         else
         {
            getBgByName("bg12").visible = true;
            getBgByName("bg11").visible = false;
            addEventListeners();
         }
      }
      
      private function bg13OnAlapha() : void
      {
         this.stage.addEventListener("click",onC);
         getBgByName("bg12").visible = true;
         getBgByName("bg11").visible = false;
         getBgByName("bg14").visible = true;
         var _loc1_:TMXLayer = getBgByName("bg15");
         if(_loc1_)
         {
            _loc1_.visible = true;
         }
      }
      
      protected function onC(param1:MouseEvent) : void
      {
         var _loc3_:TMXLayer = getBgByName("bg13");
         var _loc4_:TMXLayer = getBgByName("bg14");
         var _loc5_:TMXLayer = getBgByName("bg15");
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         if(_loc3_.visible == true)
         {
            _loc3_.visible = false;
            _loc3_.parent.removeChild(_loc3_);
            _loc2_.viewer.addChild(_loc4_);
         }
         else if(_loc4_.visible == true)
         {
            _loc4_.visible = false;
            _loc4_.parent.removeChild(_loc4_);
            if(_loc5_)
            {
               _loc2_.viewer.addChild(_loc5_);
            }
            else
            {
               this.stage.removeEventListener("click",onC);
               addEventListeners();
            }
         }
         else if(_loc5_ && _loc5_.visible == true)
         {
            _loc5_.visible = false;
            _loc2_.viewer.addChild(_loc5_);
            this.stage.removeEventListener("click",onC);
            addEventListeners();
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         if(!_map)
         {
            return null;
         }
         if(!map.layers)
         {
            return null;
         }
         _loc3_ = 0;
         while(_loc3_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc3_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
   }
}

