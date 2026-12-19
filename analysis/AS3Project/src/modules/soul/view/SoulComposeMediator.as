package modules.soul.view
{
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulComposeMediator extends SoulBasicMediator
   {
      
      public function SoulComposeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new SoulComposeView();
         super(param1,param2,param3);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         if(!viewer.isCanSend)
         {
            return;
         }
         if(SoulComposeView(viewer).isSoulBead)
         {
            proxy.soulBeadCompose(viewer.param);
            return;
         }
         if(SoulComposeView(viewer).type == 0)
         {
            proxy.compose(viewer.param);
         }
         else if(viewer.param.material.length == 3)
         {
            if(SoulComposeView(viewer).checkLevel)
            {
               proxy.composeFb(viewer.param);
            }
            else
            {
               proxy.againSure(0,"该魂器有强化等级，是否确定合成").backFunction = function():void
               {
                  proxy.composeFb(viewer.param);
               };
            }
         }
         else
         {
            proxy.alert(0,"魂器数量不足");
         }
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_COMPOSE");
         listNames.push("BOOK_TO_COMPOSE");
         listNames.push("UPDATE_VIEW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_COMPOSE":
               container.addChild(viewer);
               break;
            case "BOOK_TO_COMPOSE":
               if(viewer.parent)
               {
                  viewer.updateItem(param1.getBody());
               }
               break;
            case "UPDATE_VIEW":
               if(viewer.parent)
               {
                  if(param1.getBody() == null)
                  {
                     viewer.updateItem(null);
                  }
                  else
                  {
                     SoulComposeView(viewer).updateSoulBead();
                  }
               }
         }
      }
   }
}

