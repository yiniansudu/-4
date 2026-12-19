package viewers.container
{
   import com.game.engine.core.GameFrame;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.managers.BattleModelManager;
   import viewers.component.Cartoon;
   import viewers.container.layers.TopLayerMediator;
   
   public class MushanshangBossBattleMap extends BattleMap
   {
      
      private var cartoon1:Bitmap;
      
      private var cartoon2:Bitmap;
      
      private var _top:TopLayerMediator;
      
      private var _first:Boolean;
      
      private var _daojishi:MovieClip;
      
      private var _nowTime:Number = 0;
      
      private var _toTalTime:Number = 60000;
      
      private var _isKillBySelf:Boolean;
      
      public function MushanshangBossBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         if(this.showCartoon)
         {
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(cartoon1)
         {
            cartoon1.bitmapData.dispose();
            cartoon1.parent.removeChild(cartoon1);
            cartoon1 = null;
         }
         if(cartoon2 && cartoon2.parent)
         {
            cartoon2.bitmapData.dispose();
            cartoon2.parent.removeChild(cartoon2);
            cartoon2 = null;
         }
         if(cartoon1 == null && cartoon2 && cartoon2.parent == null)
         {
            _top.viewer.addChild(cartoon2);
         }
         if(cartoon2 == null)
         {
            devLocal_resume();
            if(GameData.stage)
            {
               GameData.stage.removeEventListener("click",onClick);
            }
         }
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
      }
      
      override public function clearSlowEff() : void
      {
         super.clearSlowEff();
      }
      
      override public function EnterGateWay() : void
      {
         super.EnterGateWay();
         if(this.showCartoon)
         {
            this.showCartoon = BattleModelManager.getCartoonShow(this._levInfo.id);
            if(this.showCartoon)
            {
               new Cartoon(this._levInfo.manhua,null,showCartoon_skip,pausep,devLocal_resume);
            }
         }
      }
      
      private function pausep() : void
      {
         pause();
         GameFrame.getCurrentFrame().pause();
      }
      
      private function devLocal_resume() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
      }
   }
}

