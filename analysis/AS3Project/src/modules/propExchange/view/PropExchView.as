package modules.propExchange.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.PropExchangeVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class PropExchView extends BasicView
   {
      
      private var vos:Array;
      
      private var vo:PropExchangeVo;
      
      private var txt1:TextField;
      
      private var txt2:TextField;
      
      private var txt3:TextField;
      
      private var mcNumberBar:McNumberBar;
      
      private var totalPage:int = 1;
      
      private var targetId:Number;
      
      private var changeId:Number;
      
      private var needNum:int = 0;
      
      private var propMessage:PropMessage;
      
      private var help:BasicHelp;
      
      public function PropExchView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("propExchangePanel");
         super.render();
         vos = Unify.vos("PropExchange.xml");
         txt1 = this.createTextField(205,91,268,23);
         txt2 = this.createTextField(205,307,268,23);
         txt3 = this.createTextField(205,500,268,23);
         propMessage = this.createPropBodyMessage(306,133,2,1,0,168);
         this.createBagView();
         this.createMcNumberBar();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1107);
      }
      
      private function createBagView() : void
      {
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,16777215);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.totalPage = totalPage;
         mcNumberBar.newAddEventListener("change",updateText);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:PropExchangeVo = null;
         needNum = param1.total;
         targetId = param1.id;
         vo = Unify.vo(targetId,"PropExchange.xml");
         var _loc4_:int = int(vos.length);
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = vos[_loc5_];
            if(vo.type == _loc2_.type)
            {
               if(_loc2_.level >= vo.level)
               {
               }
            }
            _loc5_++;
         }
         this.removePropBodyAll(propMessage);
         propMessage.propBodys[1].addPropByItemVo(new ItemVo(targetId,0));
         this.addPropBodyEvent(propMessage);
         txt1.text = txt2.text = "";
         updateText();
      }
      
      private function onBagToView(param1:MoonEvent) : void
      {
         var _loc2_:ItemVo = param1.data as ItemVo;
         if(_loc2_.id == targetId)
         {
            this.alert(1104);
            return;
         }
         propMessage.propBodys[0].addPropByItemVo(_loc2_);
         changeId = propMessage.propBodys[0].prop.ID;
         this.addPropBodyEvent(propMessage);
         totalPage = _loc2_.count;
         mcNumberBar.totalPage = totalPage;
         mcNumberBar.setCurrentPageAndUpdatePage(1);
         updateText();
      }
      
      public function updateText(param1:* = null) : void
      {
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc3_:String = propMessage.propBodys[1].prop.Name;
         txt1.htmlText = Unify.tip(1102,_loc3_);
         if(hasCanSure)
         {
            _loc2_ = mcNumberBar.currentPage;
            _loc4_ = propMessage.propBodys[0].prop.Name;
            txt2.htmlText = Unify.tip(1103,[_loc2_,_loc4_,_loc2_,_loc3_]);
         }
         needNum = needNum > 0 ? needNum : 0;
         txt3.text = Unify.tip(1105,[needNum,vo.name]);
      }
      
      public function setMax() : void
      {
         mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
      }
      
      public function update() : void
      {
         this.setData({
            "id":targetId,
            "total":needNum - mcNumberBar.currentPage
         });
         this.initTotalPage();
      }
      
      public function get hasCanSure() : Boolean
      {
         return propMessage.propBodys[0].hasProp;
      }
      
      public function get param() : Object
      {
         return {
            "tId":targetId,
            "sId":changeId,
            "num":mcNumberBar.currentPage
         };
      }
      
      private function initTotalPage() : void
      {
         if(mcNumberBar)
         {
            totalPage = 1;
            mcNumberBar.totalPage = totalPage;
            mcNumberBar.setCurrentPageAndUpdatePage(1);
         }
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         this.initTotalPage();
         super.removeFromParent(param1);
      }
   }
}

