package modules
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class BasicModule extends ModuleBasic
   {
      
      public var renderComplete:Function;
      
      protected var onePageNum:int = 8;
      
      protected var numPagebar:McTabBar;
      
      protected var recordPage:int = 0;
      
      protected var total:int = 0;
      
      public function BasicModule(param1:Boolean = true)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.render();
      }
      
      protected function render() : void
      {
         if(this.renderComplete != null)
         {
            this.renderComplete();
         }
      }
      
      public function setModuleName(param1:String) : void
      {
         moduleName = param1;
         initModuleName();
      }
      
      protected function initModuleName() : void
      {
      }
      
      public function buttonIsGray(param1:SimpleButton, param2:Boolean) : void
      {
         imageIsGray(param1,param2);
         param1.mouseEnabled = !param2;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainPanel[param1] as SimpleButton;
      }
      
      public function alert(param1:int = 0, param2:String = "") : void
      {
         var _loc3_:String = null;
         if(param1 > 0)
         {
            _loc3_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc3_ = param2;
         }
         CreateComponent.createAutoWarnBar(_loc3_);
      }
      
      public function againSure(param1:int = 0, param2:String = "", param3:Boolean = false, param4:Boolean = false, param5:Boolean = false) : WarnBar
      {
         var _loc6_:String = null;
         if(param1 > 0)
         {
            _loc6_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc6_ = param2;
         }
         return CreateComponent.createWarnBar(_loc6_,param1,param3);
      }
      
      public function addMovieClipAt(param1:String, param2:int = 0) : MovieClip
      {
         var _loc3_:MovieClip = getMovieClip(param1);
         this.addChildAt(_loc3_,param2);
         return _loc3_;
      }
      
      public function addMovieClip(param1:String) : MovieClip
      {
         var _loc2_:MovieClip = getMovieClip(param1);
         this.addChild(_loc2_);
         return _loc2_;
      }
      
      protected function set mainPanel(param1:MovieClip) : void
      {
         mainContent = param1;
      }
      
      protected function get mainPanel() : MovieClip
      {
         return mainContent;
      }
      
      protected function createNumPageBar(param1:int, param2:int, param3:int) : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc4_:int = Math.ceil(param1 / onePageNum);
         this.total = param1;
         recordPage = 0;
         if(_loc4_ >= 2)
         {
            numPagebar = getNumMcTabBar(param2,param3,_loc4_);
            numPagebar.tabbarIndex = 0;
         }
         else
         {
            onNumTabBarHandler(null);
         }
      }
      
      protected function getArrayIndex(param1:int) : int
      {
         return param1 + onePageNum * recordPage;
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         if(numPagebar)
         {
            recordPage = numPagebar.tabbarIndex;
         }
         updateViewer(recordPage);
      }
      
      protected function updateViewer(param1:int) : void
      {
      }
      
      public function dispose() : void
      {
         this.destroy();
      }
   }
}

