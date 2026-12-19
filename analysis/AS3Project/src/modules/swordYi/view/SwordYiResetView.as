package modules.swordYi.view
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   
   public class SwordYiResetView extends BasicView
   {
      
      protected var resetView1:ResetView1;
      
      protected var resetView2:ResetView2;
      
      protected var resetPanel1:MovieClip;
      
      protected var resetPanel2:MovieClip;
      
      protected var closeButton:Object;
      
      private var currentStep:int = 1;
      
      private var visibilityMismatchLogged:Boolean = false;
      
      public function SwordYiResetView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("resetPanel");
         super.render();
         resetPanel1 = this.getMc("resetView1");
         resetPanel2 = this.getMc("resetView2");
         closeButton = mainPanel["btn_close"];
         resetView1 = new ResetView1(resetPanel1,this.moduleName);
         resetView2 = new ResetView2(resetPanel2,this.moduleName);
         currentStep = 1;
         applyStepVisibility();
         SimpleTextLog.getIns().log("SWORDYI_VIEW_RENDER_STATEFIX panel1=" + (resetPanel1 != null) + " panel2=" + (resetPanel2 != null) + " btnReset=" + (resetPanel1 != null && resetPanel1.btnReset != null) + " btnOld=" + (resetPanel2 != null && resetPanel2.btnOld != null) + " btnNew=" + (resetPanel2 != null && resetPanel2.btnNew != null));
         resetPanel1.btnReset.addEventListener(MouseEvent.CLICK,onUpgrade);
         resetPanel2.btnOld.addEventListener(MouseEvent.CLICK,selectOld);
         resetPanel2.btnNew.addEventListener(MouseEvent.CLICK,selectNew);
         if(closeButton != null)
         {
            closeButton.addEventListener(MouseEvent.CLICK,onCloseResetView);
         }
         this.removeEventListener(Event.ENTER_FRAME,enforceStepVisibility);
         this.addEventListener(Event.ENTER_FRAME,enforceStepVisibility);
      }
      
      protected function onUpgrade(param1:MouseEvent) : void
      {
         var data:Object = resetView1.param;
         SimpleTextLog.getIns().log("SWORDYI_VIEW_CLICK action=onUpgrade data=" + describeData(data));
         this.newDispatchEvent("click",data,"onUpgrade");
      }
      
      protected function selectOld(param1:MouseEvent) : void
      {
         var data:Object = resetView1.param;
         SimpleTextLog.getIns().log("SWORDYI_VIEW_CLICK action=selectOld data=" + describeData(data));
         this.newDispatchEvent("click",data,"selectOld");
      }
      
      protected function selectNew(param1:MouseEvent) : void
      {
         var data:Object = resetView1.param;
         SimpleTextLog.getIns().log("SWORDYI_VIEW_CLICK action=selectNew data=" + describeData(data));
         this.newDispatchEvent("click",data,"selectNew");
      }
      
      protected function onCloseResetView(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.removeEventListener(Event.ENTER_FRAME,enforceStepVisibility);
         SimpleTextLog.getIns().log("SWORDYI_VIEW_CLOSE direct=true step=" + currentStep);
         this.removeFromParent();
      }
      
      protected function setStep1() : void
      {
         currentStep = 1;
         applyStepVisibility();
         SimpleTextLog.getIns().log("SWORDYI_VIEW_STEP step=1 beforeData panel1Visible=" + resetPanel1.visible + " panel2Visible=" + resetPanel2.visible);
         try
         {
            this.show("btn_close");
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log("SWORDYI_VIEW_STEP1_CLOSE_ERROR " + error.toString());
         }
         try
         {
            resetView1.setData();
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log("SWORDYI_VIEW_STEP1_DATA_ERROR " + error.toString() + " stack=" + error.getStackTrace());
         }
         applyStepVisibility();
         SimpleTextLog.getIns().log("SWORDYI_VIEW_STEP step=1 afterData panel1Visible=" + resetPanel1.visible + " panel2Visible=" + resetPanel2.visible);
      }
      
      public function setStep2(param1:Object) : void
      {
         if(!hasRenderableAttr(param1))
         {
            SimpleTextLog.getIns().log("SWORDYI_VIEW_STEP2_REJECT_EMPTY data=" + describeData(param1));
            setStep1();
            return;
         }
         currentStep = 2;
         applyStepVisibility();
         SimpleTextLog.getIns().log("SWORDYI_VIEW_STEP step=2 data=" + describeData(param1));
         try
         {
            this.show("btn_close");
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log("SWORDYI_VIEW_STEP2_CLOSE_ERROR " + error.toString());
         }
         try
         {
            resetView2.setData(param1);
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log("SWORDYI_VIEW_STEP2_DATA_ERROR " + error.toString() + " stack=" + error.getStackTrace());
            currentStep = 1;
         }
         applyStepVisibility();
         SimpleTextLog.getIns().log("SWORDYI_VIEW_STEP step=" + currentStep + " afterData panel1Visible=" + resetPanel1.visible + " panel2Visible=" + resetPanel2.visible);
      }
      
      public function update() : void
      {
         setStep1();
         try
         {
            resetView1.updateTextProp();
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log("SWORDYI_VIEW_UPDATE_PROP_ERROR " + error.toString() + " stack=" + error.getStackTrace());
         }
         applyStepVisibility();
      }
      
      private function applyStepVisibility() : void
      {
         if(resetPanel1 != null)
         {
            resetPanel1.visible = currentStep == 1;
         }
         if(resetPanel2 != null)
         {
            resetPanel2.visible = currentStep == 2;
         }
      }
      
      private function enforceStepVisibility(param1:Event) : void
      {
         if(resetPanel1 == null || resetPanel2 == null)
         {
            return;
         }
         var mismatch:Boolean = resetPanel1.visible != (currentStep == 1) || resetPanel2.visible != (currentStep == 2);
         if(mismatch && !visibilityMismatchLogged)
         {
            SimpleTextLog.getIns().log("SWORDYI_VIEW_VISIBILITY_CORRECT step=" + currentStep + " panel1=" + resetPanel1.visible + " panel2=" + resetPanel2.visible);
         }
         visibilityMismatchLogged = mismatch;
         if(mismatch)
         {
            applyStepVisibility();
         }
      }
      
      private function hasRenderableAttr(param1:Object) : Boolean
      {
         var attrs:Object = param1;
         var key:String = null;
         if(param1 == null)
         {
            return false;
         }
         if(param1.newAttr != null)
         {
            attrs = param1.newAttr;
         }
         else if(param1.attr != null)
         {
            attrs = param1.attr;
         }
         else if(param1.swordYi != null && param1.swordYi.attr != null)
         {
            attrs = param1.swordYi.attr;
         }
         for(key in attrs)
         {
            if(attrs[key] != null && !isNaN(Number(attrs[key])))
            {
               return true;
            }
         }
         return false;
      }
      
      private function describeData(param1:Object) : String
      {
         var result:String = "";
         var key:String = null;
         if(param1 == null)
         {
            return "null";
         }
         for(key in param1)
         {
            if(result.length > 0)
            {
               result += ",";
            }
            result += key + "=" + param1[key];
         }
         return result.length > 0 ? result : "empty";
      }
   }
}

