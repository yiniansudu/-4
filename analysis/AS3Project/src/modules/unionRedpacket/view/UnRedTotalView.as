package modules.unionRedpacket.view
{
   import flash.events.TextEvent;
   import models.managers.DateModelManager;
   import modules.unionRedpacket.model.UnRedModelManager;
   import modules.utils.CreateComponent;
   
   public class UnRedTotalView extends UnRedBasic
   {
      
      public function UnRedTotalView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "unionRedpacet";
         mainPanel = getMovieClip("totalRed_panel");
         this.addChild(mainPanel);
         text = CreateComponent.createTextMultiline(299,150,330,350,"none",14);
         text.mouseEnabled = true;
         this.addChild(text);
      }
      
      public function setData() : void
      {
         var i:int;
         var data:Object;
         var time:String;
         var name:String;
         var str:String = "";
         var redPacketList:Array = UnRedModelManager.getIns().redPacketList;
         redPacketList.sort((function():*
         {
            var onSortByOrder:Function;
            return onSortByOrder = function(param1:Object, param2:Object):Number
            {
               var _loc4_:Number = Number(param1.time);
               var _loc3_:Number = Number(param2.time);
               if(_loc4_ < _loc3_)
               {
                  return -1;
               }
               if(_loc4_ > _loc3_)
               {
                  return 1;
               }
               return 0;
            };
         })());
         redPacketList.reverse();
         i = 0;
         while(i < redPacketList.length)
         {
            data = redPacketList[i];
            time = DateModelManager.getIns().getFullDatetime(data.time,"/");
            time = time.split(" ")[0];
            time = time.substr(5);
            name = data.name.length > 4 ? data.name.substr(0,4) : data.name;
            str = str + "<font color=\'#FFFFFF\'>" + time + " " + name + "发出" + data.totalGem + "点券红包" + "</font>";
            str = str + "<font color=\'#FFFF00\'><u><a href=\'event:" + data.curIndex + "\'>【查看详情】</a></u></font><br>";
            i = i + 1;
         }
         str = "<textformat leading=\'5\'>" + str + "</textformat>";
         text.htmlText = str;
         text.addEventListener("link",linkhandle);
         createScroll(330,346);
      }
      
      private function linkhandle(param1:TextEvent) : void
      {
         var _loc2_:int = int(param1.text);
         this.newDispatchEvent("OPEN_UN_RED_GET",_loc2_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

