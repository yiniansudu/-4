package modules.task
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.TaskVo;
   import models.vo.task.TaskInfoVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class IconBtn extends BasicView
   {
      
      private var vo:TaskVo;
      
      private var mcButton:McButton;
      
      private var icon:Bitmap;
      
      private var url:String;
      
      private var container:MovieClip;
      
      private var text:TextField;
      
      private var btnName:String;
      
      public var index:int = 1;
      
      public function IconBtn(param1:MovieClip)
      {
         super();
         mcButton = new McButton();
         mcButton.buttonmc = param1;
         mcButton.buttonmc.com_icon.visible = false;
         container = param1.container;
         this.addChild(param1);
         text = CreateComponent.createTextField(15,5,204,25,"left",18,0,false);
         this.addChild(text);
      }
      
      public function addData(param1:TaskVo) : void
      {
         this.vo = param1;
         mcButton.isButtonModel = true;
         mcButton.addEvent();
         mcButton.newAddEventListener("event-up",onMouseUp);
         btnName = param1.name;
         setBtnName();
         mcButton.buttonmc.com_icon.visible = false;
         var _loc2_:TaskInfoVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo.getTaskInfoById(param1.id);
         if(_loc2_)
         {
            if(_loc2_.taskState == 1)
            {
               mcButton.buttonmc.com_icon.gotoAndStop(1);
               mcButton.buttonmc.com_icon.visible = true;
            }
            else if(_loc2_.taskState == 0)
            {
               mcButton.buttonmc.com_icon.gotoAndStop(2);
               mcButton.buttonmc.com_icon.visible = true;
            }
         }
      }
      
      public function updateState(param1:int) : void
      {
         if(param1 == 1)
         {
            mcButton.buttonmc.com_icon.gotoAndStop(1);
            mcButton.buttonmc.com_icon.visible = true;
         }
         else if(param1 == 0)
         {
            mcButton.buttonmc.com_icon.gotoAndStop(2);
            mcButton.buttonmc.com_icon.visible = true;
         }
         else if(param1 == -1)
         {
            mcButton.buttonmc.com_icon.visible = false;
         }
         this.newDispatchEvent("UPDATE_TASK_CHILD",vo);
      }
      
      private function onMouseUp(param1:MoonEvent) : void
      {
         releaseEvent();
      }
      
      private function setGlowFilter(param1:Boolean = false, param2:uint = 0) : void
      {
         this.removeChild(text);
         text = null;
         text = CreateComponent.createTextField(15,5,204,25,"left",18,param2,param1);
         this.addChild(text);
         setBtnName();
      }
      
      private function setBtnName() : void
      {
         text.htmlText = TextManager.size(btnName,btnName.length >= 10 ? 16 : 18);
         text.y = btnName.length >= 10 ? 7 : 5;
      }
      
      public function releaseEvent() : void
      {
         removeEvent();
         this.newDispatchEvent("UPDATE_TASK_CHILD",vo);
      }
      
      public function addEvent() : void
      {
         mcButton.isButtonModel = true;
         mcButton.addEvent();
         mcButton.newAddEventListener("event-up",onMouseUp);
         mcButton.buttonmc.gotoAndStop(1);
         setGlowFilter();
      }
      
      public function removeEvent() : void
      {
         mcButton.isButtonModel = false;
         mcButton.removeEvent();
         mcButton.newRemoveEventListener("event-up",onMouseUp);
         mcButton.buttonmc.gotoAndStop(3);
         setGlowFilter(true,16777113);
      }
      
      public function removeData() : void
      {
         if(icon && container.contains(icon))
         {
            container.removeChild(icon);
            icon = null;
         }
         mcButton.isButtonModel = false;
         mcButton.removeEvent();
         mcButton.newRemoveEventListener("event-up",onMouseUp);
         vo = null;
      }
      
      override public function dispose() : void
      {
         removeData();
         mcButton.dispose();
         mcButton = null;
      }
   }
}

