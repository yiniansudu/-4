package modules.union.view
{
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.union.model.UnionLogVo;
   import modules.utils.Unify;
   
   public class PersonLogView extends BasicViewNumPage
   {
      
      private var logList:Array = [];
      
      private var items:Array;
      
      public function PersonLogView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         super.initialization();
         this.moduleName = "union";
         mainPanel = getMovieClip("personLog");
         this.addChild(mainPanel);
         var _loc2_:TextField = createTextField(178,475,594,25,"center",18);
         _loc2_.text = "只保留近10条贡献日志（从24年9月5日开始）";
         items = [];
         onePageNum = 10;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(items,1,0,31,178,122);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:UnionLogVo = null;
         var _loc2_:String = null;
         trace(param1);
         var _loc5_:Array = param1 as Array;
         logList.length = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_ = new UnionLogVo();
            _loc2_ = _loc5_[_loc4_];
            if(_loc2_.indexOf("0(unkonw") == -1)
            {
               _loc3_.buildFromString(_loc5_[_loc4_]);
               logList.push(_loc3_);
            }
            _loc4_++;
         }
         createNumPageBar(logList.length,451,498);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + onePageNum * param1;
            if(_loc3_ < logList.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(logList[_loc3_]);
            }
            _loc4_++;
         }
      }
   }
}

import flash.text.TextField;
import modules.basic.BasicView;
import modules.union.model.UnionLogVo;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   private var vo:UnionLogVo;
   
   private var btn:McButton;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      txt = createText(0,860);
   }
   
   private function createText(param1:Number, param2:int, param3:uint = 6233605) : TextField
   {
      return createTextField(param1,7,param2,25,"left",16,param3,false);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as UnionLogVo;
      txt.htmlText = vo.log;
   }
   
   override public function dispose() : void
   {
      if(txt)
      {
         txt = null;
         vo = null;
      }
   }
}
