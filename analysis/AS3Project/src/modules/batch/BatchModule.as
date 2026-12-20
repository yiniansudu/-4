package modules.batch
{
   import models.vo.module.PropVo;
   import modules.ModuleBasic;
   import modules.batch.view.ABasicBatchView;
   import modules.batch.view.BMakeView;
   import modules.batch.view.BUseView;
   import org.moon.event.MoonEvent;
   
   public class BatchModule extends ModuleBasic
   {
      
      protected var batchView:ABasicBatchView;
      public var useOne:Function;
      
      public function BatchModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "batch";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:PropVo = param1.paramData as PropVo;
         if(_loc2_)
         {
            batchView = new BMakeView();
         }
         else
         {
            _loc2_ = param1.paramData.prop as PropVo;
            useOne = param1.paramData.useOne;
            batchView = new BUseView();
            batchView.directUse = true;
         }
         batchView.setData(_loc2_);
         this.addChild(batchView);
         batchView.newAddEventListener("event-click",onClick);
         batchView.newAddEventListener("start",onStart);
      }
      
      protected function onStart(param1:MoonEvent) : void
      {
         this.newDispatchEvent("start",param1.data);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data,param1.dataType);
      }
      
      public function batchShow(param1:Object) : void
      {
         batchView.batchShow(param1);
      }
      
      override public function destroy() : void
      {
         if(batchView)
         {
            batchView.dispose();
         }
         useOne = null;
         super.destroy();
      }
   }
}

