package modules.teacherStudent.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.module.AccountInfoVo;
   import org.puremvc.as3.interfaces.INotification;
   
   public class XueyiMediator extends TSMediator
   {
      
      public function XueyiMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new XueyiView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_mrxy").addEventListener("click",onClick);
         _viewer.getBtn("btn_ycsj").addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               view.removeFromParent();
               break;
            case "btn_mrxy":
               proxy.setLearnSkill(view.data1);
               break;
            case "btn_ycsj":
               proxy.setLearnSkill(view.data2);
         }
      }
      
      override protected function setList() : void
      {
         super.setList();
         list.push("OPEN_XUEYI");
         list.push("scene.socialHandler.learnSkill");
      }
      
      override public function listNotificationInterests() : Array
      {
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("scene.socialHandler.learnSkill" === _loc2_)
         {
            if(view.parent)
            {
               view.update(proxy.accountInfoVo.learnSkill);
            }
         }
      }
      
      override protected function setData() : void
      {
         var _loc2_:AccountInfoVo = proxy.accountInfoVo;
         var _loc1_:Array = proxy.learnSkill;
         view.setData({
            "vo":_loc2_,
            "learnSkill":_loc1_
         });
      }
      
      private function get view() : XueyiView
      {
         return XueyiView(_viewer);
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_mrxy").removeEventListener("click",onClick);
         _viewer.getBtn("btn_ycsj").removeEventListener("click",onClick);
         super.onRemove();
      }
   }
}

