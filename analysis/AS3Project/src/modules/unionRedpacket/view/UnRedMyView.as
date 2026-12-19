package modules.unionRedpacket.view
{
   import models.managers.DateModelManager;
   import modules.utils.CreateComponent;
   
   public class UnRedMyView extends UnRedBasic
   {
      
      public function UnRedMyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "unionRedpacet";
         mainPanel = getMovieClip("myRed_panel");
         this.addChild(mainPanel);
         text = CreateComponent.createTextMultiline(299,150,330,350,"none",14);
         text.mouseEnabled = true;
         this.addChild(text);
      }
      
      public function setData(param1:Object) : void
      {
         var colors:Array;
         var i:int;
         var data:Object;
         var time:String;
         var name:String;
         var _data:Object = param1;
         var str:String = "";
         var redPacketList:Array = _data.redPacketInfo;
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
         colors = ["#FFFFFF","#FFFF00"];
         i = 0;
         while(i < redPacketList.length)
         {
            data = redPacketList[i];
            time = DateModelManager.getIns().getFullDatetime(data.time,"/");
            if(data.type == 1)
            {
               str = str + "<font color=\'" + colors[0] + "\'>" + time + " 发出" + data.totalGem + "点券红包" + "</font><br>";
            }
            else
            {
               name = data.name.length > 4 ? data.name.substr(0,4) : data.name;
               str = str + "<font color=\'" + colors[1] + "\'>" + time + " 抢到" + name + "的" + data.getGem + "点券红包" + "</font><br>";
            }
            i = i + 1;
         }
         str = "<textformat leading=\'5\'>" + str + "</textformat>";
         text.htmlText = str;
         createScroll(330,346);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

