package modules.teacherStudent.view
{
   import flash.display.Sprite;
   import modules.basic.BasicView;
   import modules.teacherStudent.model.TSRequestProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TSMediator extends Mediator
   {
      
      protected var _viewer:BasicView;
      
      protected var proxy:TSRequestProxy;
      
      protected var container:Sprite;
      
      protected var list:Array = [];
      
      public function TSMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         setList();
         proxy = facade.retrieveProxy("PROXY_REQUEST") as TSRequestProxy;
      }
      
      protected function setList() : void
      {
         list.push("CLOSE_VIEW");
      }
      
      override public function listNotificationInterests() : Array
      {
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
               break;
            case "OPEN_TEACHER":
            case "OPEN_TJ_TEACHER":
            case "OPEN_STUDENT":
            case "OPEN_SH_STUDENT":
            case "OPEN_SET_STUDENT":
            case "OPEN_LEVEL_REWARD":
            case "OPEN_XUEYI":
               container.addChild(_viewer);
               setData();
         }
      }
      
      protected function setData() : void
      {
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         proxy = null;
         container = null;
         list = null;
         super.onRemove();
      }
   }
}

