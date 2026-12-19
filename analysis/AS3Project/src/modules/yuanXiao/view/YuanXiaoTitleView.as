package modules.yuanXiao.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import flash.text.TextField;
   import models.vo.module.YuanXiaoGuessVo;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class YuanXiaoTitleView extends BasicView implements IData
   {
      
      private var vo:YuanXiaoGuessVo;
      
      private var iterator:IIterator;
      
      private var mcbtns:Vector.<McButton> = new Vector.<McButton>();
      
      private var titleTxt:TextField;
      
      public function YuanXiaoTitleView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc2_:TextField = null;
         var _loc1_:McButton = null;
         this.moduleName = "yuanXiao";
         mainPanel = getMovieClip("title_panel");
         this.addChild(mainPanel);
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = createTextField(38,2,550,25,"left",18);
            _loc2_.name = "txt";
            _loc1_ = createMcButton(null,null,"btn_answer");
            _loc1_.setPosition(245,273 + _loc3_ * 40);
            _loc1_.buttonmc.addChild(_loc2_);
            this.addChild(_loc1_.buttonmc);
            mcbtns.push(_loc1_);
            _loc3_++;
         }
         titleTxt = CreateComponent.createTextMultiline(254,211,550,55,"none",20,16750848);
         this.addChild(titleTxt);
      }
      
      public function setData(param1:Object) : void
      {
         iterator = param1 as IIterator;
         if(iterator.hasNext() == false)
         {
            iterator.reset();
         }
         vo = iterator.next() as YuanXiaoGuessVo;
         initTitle();
      }
      
      public function initTitle() : void
      {
         var _loc5_:int = 0;
         var _loc1_:McButton = null;
         var _loc4_:TextField = null;
         var _loc2_:Object = null;
         titleTxt.text = vo.question;
         var _loc3_:Array = vo.titles;
         _loc5_ = 0;
         while(_loc5_ < mcbtns.length)
         {
            _loc1_ = mcbtns[_loc5_];
            _loc4_ = _loc1_.buttonmc.getChildByName("txt") as TextField;
            _loc2_ = _loc3_[_loc5_];
            _loc4_.text = _loc2_.answer;
            _loc1_.data = _loc2_.num;
            _loc5_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         var _loc3_:Object = {
            "qId":vo.id,
            "answer":_loc2_.data
         };
         this.newDispatchEvent("event-click",_loc3_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

