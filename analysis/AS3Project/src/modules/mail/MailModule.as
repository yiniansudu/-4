package modules.mail
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.MailVo;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.mail.model.MailManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.ScrollBar;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MailModule extends ModuleBasic
   {
      
      private var icon:MovieClip;
      
      private var mcBtn:McMoreButton;
      
      private var vo:MailVo;
      
      private var propNum:int = 5;
      
      private var txtTitle:TextField;
      
      private var txtSender:TextField;
      
      private var txtContent:TextField;
      
      private var scrollBar:ScrollBar;
      
      private var noDataMc:MovieClip;
      
      private var propMessage:PropMessage;
      
      public function MailModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         hideShowNoData();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "mail";
         mainContent = getMovieClip("mainPanel");
         this.addChild(mainContent);
         icon = mainContent["icon"];
         mcBtn = createMcMoreButton("mcBtn",mainContent);
         txtSender = createTextField(435,152,365,25,"left",17);
         txtTitle = createTextField(435,180,365,25,"left",17);
         txtContent = TextManager.createTextMultiline(435,212,325,129,17);
         this.addChild(txtContent);
         propMessage = createPropBodyMessage(462,382,propNum,propNum,5,5);
         Unify.hide(icon,mcBtn.buttonmc);
         Unify.hide(propMessage.array);
         createTextField(187,516,519,25,"left",16,16777215,false,0,Unify.tip(932));
         createScroll();
         noDataMc = getMovieClip("noDataMc");
      }
      
      public function hideShowNoData() : void
      {
         if(noDataMc)
         {
            if(MailManager.getIns().data.length == 0)
            {
               this.addChild(noDataMc);
            }
            else if(this.contains(noDataMc))
            {
               this.removeChild(noDataMc);
            }
         }
      }
      
      private function createScroll() : void
      {
         scrollBar = CreateComponent.createScroll(null,0,0,0,txtContent.height,txtContent);
         this.addChild(scrollBar);
      }
      
      public function devUpdateMail() : void
      {
         if(MailManager.getIns().data.length == 0)
         {
            Unify.hide(icon,mcBtn.buttonmc,txtSender,txtTitle,txtContent);
            Unify.hide(propMessage.array);
         }
      }
      
      public function setData(param1:Object) : void
      {
         mcBtn.visible = true;
         vo = param1 as MailVo;
         txtSender.text = "发件人：" + vo.sender;
         txtTitle.text = "主题：" + vo.title;
         txtContent.htmlText = vo.content;
         updateProp();
         if(vo.subType)
         {
            mcBtn.currentPage = 0;
            Unify.show(icon);
         }
         else
         {
            mcBtn.currentPage = 1;
            Unify.hide(icon);
         }
      }
      
      private function updateProp() : void
      {
         var _loc7_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         var _loc6_:String = null;
         Unify.hide(propMessage.array);
         if(vo.subType == null)
         {
            return;
         }
         var _loc4_:Array = vo.subTypes;
         var _loc5_:Array = vo.counts;
         removePropBodyAll(propMessage);
         if(vo.subType != "")
         {
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc1_ = int(_loc4_[_loc7_]);
               _loc3_ = int(_loc5_[_loc7_]);
               _loc2_ = propMessage.propBodys[_loc7_];
               if(_loc1_ > 0)
               {
                  this.setProp(_loc2_,_loc1_,_loc3_);
               }
               else
               {
                  _loc6_ = _loc4_[_loc7_];
               }
               _loc7_++;
            }
            addPropBodyEvent(propMessage);
         }
      }
      
      private function setProp(param1:PropBody, param2:int, param3:int) : void
      {
         CreateComponent.createAutoWarnBar(param2 + "`" + param3);
         var _loc4_:ItemVo = new ItemVo();
         _loc4_.setItemIdNum(param2,param3);
         param1.addPropByItemVo(_loc4_);
         param1.visible = true;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",vo);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

