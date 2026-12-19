package viewers.component
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.BattleModelManager;
   import modules.ApplicationFacade;
   import viewers.container.layers.TopLayerMediator;
   
   public class Cartoon
   {
      
      private var _top:TopLayerMediator;
      
      private var container:Sprite;
      
      private var manhua:Array;
      
      private var cartoon1:Bitmap;
      
      private var pausep:Function;
      
      private var resume:Function;
      
      private var mc_skip:MovieClip;
      
      private var bitmapDatas:Array;
      
      public function Cartoon(param1:Array, param2:Array, param3:Boolean, param4:Function, param5:Function)
      {
         var _loc6_:Class = null;
         super();
         this.bitmapDatas = param2;
         BattleModelManager.getIns().levelInfo.isCanNotUseShortKey = true;
         this.resume = param5;
         this.pausep = param4;
         _top = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         container = new Sprite();
         _top.viewer.addChild(container);
         _top.viewer.createMask();
         if(param3)
         {
            _loc6_ = AssetManager.getIns().getClass("mission","mc_cartoon_skip");
            mc_skip = new _loc6_();
            _top.viewer.addChild(mc_skip);
            mc_skip.x = 940 - mc_skip.width / 2;
            mc_skip.y = 590 - mc_skip.height / 2;
            mc_skip.btn_show.gotoAndStop(1);
            mc_skip.btn_show.addEventListener("click",this.onBtnShowClick);
            mc_skip.btn_skip.addEventListener("click",this.onBtnSkipClick);
         }
         if(param1 && param1.length > 1)
         {
            container.addEventListener("click",onClick);
            this.manhua = param1.concat();
            this.manhua.shift();
            cartoon1 = new Bitmap();
            buildCartoon();
            container.addChild(cartoon1);
            this.pausep && this.pausep();
         }
         if(param2)
         {
            cartoon1 = new Bitmap();
            this.buildCartoonBitmapData();
            container.addChild(cartoon1);
            this.pausep && this.pausep();
            container.addEventListener("click",onClick2);
         }
      }
      
      protected function onClick2(param1:MouseEvent) : void
      {
         if(cartoon1)
         {
            cartoon1.bitmapData.dispose();
         }
         if(this.bitmapDatas.length == 0)
         {
            this.destroy();
         }
         buildCartoonBitmapData();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(cartoon1)
         {
            cartoon1.bitmapData.dispose();
         }
         if(this.manhua.length == 0)
         {
            this.destroy();
         }
         buildCartoon();
      }
      
      protected function onBtnShowClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 1;
         if(mc_skip.btn_show.currentFrame == 1)
         {
            _loc2_ = 2;
         }
         mc_skip.btn_show.gotoAndStop(_loc2_);
         BattleModelManager.saveCartoonShow(0,_loc2_ == 2);
      }
      
      protected function onBtnSkipClick(param1:MouseEvent) : void
      {
         this.destroy();
      }
      
      private function buildCartoon() : void
      {
         if(this.manhua.length == 0)
         {
            return;
         }
         var _loc1_:String = AssetsURL.getMapCartoonURL(this.manhua.shift());
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(_loc1_);
         if(_loc2_)
         {
            cartoon1.bitmapData = _loc2_.bitmap.bitmapData;
         }
      }
      
      private function buildCartoonBitmapData() : void
      {
         if(this.bitmapDatas.length == 0)
         {
            return;
         }
         var _loc1_:BitmapData = this.bitmapDatas.shift();
         if(_loc1_)
         {
            cartoon1.bitmapData = _loc1_;
         }
      }
      
      private function destroy() : void
      {
         BattleModelManager.getIns().levelInfo.isCanNotUseShortKey = false;
         this.resume && this.resume();
         if(cartoon1)
         {
            cartoon1.bitmapData.dispose();
         }
         container.removeEventListener("click",onClick);
         _top.viewer.removeMask();
         if(container && container.parent && container.parent.contains(container))
         {
            container.parent.removeChild(container);
            container = null;
         }
         if(mc_skip && mc_skip.parent && mc_skip.parent.contains(mc_skip))
         {
            mc_skip.parent.removeChild(mc_skip);
            mc_skip = null;
         }
      }
   }
}

