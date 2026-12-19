package modules.soul.view
{
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulXiLingMediator extends SoulBasicMediator
   {
      
      public function SoulXiLingMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new SoulXiLingView();
         super(param1,param2,param3);
         viewer.newAddEventListener("event-up",onWashOne);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var data:Object;
         var washDa:Object;
         var send:*;
         var btnName:String = param1;
         if(!viewer.isCanSend)
         {
            return;
         }
         data = viewer.param;
         if(btnName == "btn_sure")
         {
            data["type"] = 0;
            proxy.xiLing(data);
         }
         else if(btnName == "btn_sure_ticket")
         {
            send = function():void
            {
               proxy.xiLing(data);
            };
            data["type"] = 1;
            washDa = SoulXiLingView(viewer).resetVo.washItemAll;
            if(Unify.checkBagItemIsEnough(washDa.id,washDa.num))
            {
               send();
            }
            else
            {
               proxy.fastBuyItem({
                  "itemId":washDa.id,
                  "backFun":send,
                  "totalNum":washDa.num
               });
            }
         }
      }
      
      protected function onWashOne(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         var send:* = function():void
         {
            proxy.xiLing(data);
         };
         var data:Object = e.data;
         var washDa:Object = SoulXiLingView(viewer).resetVo.washItemOne;
         if(Unify.checkBagItemIsEnough(washDa.id,washDa.num))
         {
            send();
         }
         else
         {
            proxy.fastBuyItem({
               "itemId":washDa.id,
               "backFun":send,
               "totalNum":washDa.num
            });
         }
      }
      
      override protected function onClick(param1:MoonEvent) : void
      {
         var _loc3_:Object = param1.data;
         var _loc2_:int = int(_loc3_.replace);
         proxy.xiLingSure({"replace":_loc2_});
      }
      
      override protected function setListNames() : void
      {
         super.setListNames();
         listNames.push("OPEN_XI_LING");
         listNames.push("UPDATE_XL");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_XI_LING":
               container.addChild(viewer);
               break;
            case "UPDATE_XL":
               SoulXiLingView(viewer).showSure(param1.getBody());
         }
      }
   }
}

