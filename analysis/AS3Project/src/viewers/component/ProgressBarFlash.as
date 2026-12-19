package viewers.component
{
   import flash.display.Bitmap;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.text.TextField;
   import flash.utils.clearInterval;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TipsVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class ProgressBarFlash extends Sprite
   {
      
      private var _loadingUI:MovieClip;
      
      private var _mcHead:MovieClip;
      
      private var _mcProgressBar:MovieClip;
      
      private var _txtProgress:TextField;
      
      private var _barWidth:Number;
      
      private var _headX:Number;
      
      private var _logo:MovieClip;
      
      private var longnv:Bitmap;
      
      private var _spArr:Array = [];
      
      private var _deleted:Boolean = false;
      
      private var _tuijian:Bitmap;
      
      private var bg:Bitmap;
      
      private var vs:Bitmap;
      
      private var wait:Bitmap;
      
      private var daojishi:TextField = new TextField();
      
      private var daojishiIndex:int;
      
      private var urlloader:URLLoader;
      
      private var loader:Loader;
      
      private var si:int;
      
      private var tipTxt:TextField;
      
      public function ProgressBarFlash()
      {
         super();
         __loadComplete(null);
         Unify.imageGray(this);
      }
      
      protected function __loadComplete(param1:Event) : void
      {
         _loadingUI = new LoadingUI();
         addChild(_loadingUI);
         _mcHead = _loadingUI.mc_head;
         _mcProgressBar = _loadingUI.mc_progressBar;
         _txtProgress = _loadingUI.txt_progress;
         _txtProgress.textColor = 3394815;
         _barWidth = _mcProgressBar.width;
         _headX = _mcHead.x;
         _loadingUI.loadingtip.gotoAndStop(1);
         _mcProgressBar.mc_bar.mask = _mcProgressBar.mc_mask;
         _mcProgressBar.mc_mask.scaleX = 0;
      }
      
      private function createText() : void
      {
         var _loc2_:TipsVo = null;
         var _loc1_:Array = null;
         if(tipTxt)
         {
            removeChild(tipTxt);
            tipTxt = null;
         }
         if(ItemVoManager.getIns().tipsVos && tipTxt == null)
         {
            _loc2_ = ItemVoManager.getIns().getTipsVoById(93);
            _loc1_ = _loc2_.contentText.split(";");
            tipTxt = CreateComponent.createTextField(-100,180,200,25,"center",16);
            tipTxt.text = _loc1_[Math.floor(Math.random() * _loc1_.length)];
            addChild(tipTxt);
         }
      }
      
      public function updateTip() : void
      {
         this.createText();
      }
      
      public function update(param1:Number, param2:String) : void
      {
         if(_mcProgressBar)
         {
            _mcProgressBar.mc_mask.scaleX = param1;
         }
         if(_mcHead)
         {
            _mcHead.x = _headX + param1 * _barWidth;
         }
         if(_txtProgress)
         {
            _txtProgress.text = param2;
         }
      }
      
      public function destroy() : void
      {
         this.dispatchEvent(new Event("loadComplete"));
         _deleted = true;
         clearInterval(daojishiIndex);
         clearInterval(this.si);
         while(this.numChildren > 0)
         {
            this.removeChildAt(0);
         }
         if(bg)
         {
            bg.bitmapData.dispose();
         }
         bg = null;
         if(longnv)
         {
            longnv.bitmapData.dispose();
         }
         longnv = null;
         _logo = null;
         _loadingUI = null;
         _mcHead = null;
         _txtProgress = null;
         _mcProgressBar = null;
         this._spArr.length = 0;
         this.parent.removeChild(this);
      }
      
      public function play() : void
      {
         if(_mcHead)
         {
            _mcHead.play();
         }
      }
      
      public function stop() : void
      {
         if(_txtProgress)
         {
            _txtProgress.text = "";
         }
         if(_mcHead)
         {
            _mcHead.stop();
         }
      }
      
      public function hide() : void
      {
      }
   }
}

