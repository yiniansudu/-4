package modules.yuanXiao.view
{
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import modules.basic.BasicView;
   import modules.basic.IData;
   
   public class YuanXiaoResultView extends BasicView implements IData
   {
      
      private var titleTxt:TextField;
      
      public function YuanXiaoResultView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.moduleName = "yuanXiao";
         mainPanel = getMovieClip("result_panel");
         this.addChild(mainPanel);
         titleTxt = createTextField(410,251,234,31,"left",24,16776960);
      }
      
      public function setData(param1:Object) : void
      {
         var data:Object = param1;
         var num:int = int(data.num);
         var tip:String = data.tip;
         mainPanel["icon"].gotoAndStop(num);
         titleTxt.text = tip;
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               removeFromParent();
            };
         })(),2000);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

