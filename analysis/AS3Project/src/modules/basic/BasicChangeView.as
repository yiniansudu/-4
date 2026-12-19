package modules.basic
{
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.utils.ArrayManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class BasicChangeView extends BasicViewNumPage
   {
      
      protected var propMessage:PropMessage;
      
      protected var itemVos:Vector.<ItemVo>;
      
      public function BasicChangeView()
      {
         super();
      }
      
      public function setTitle(param1:String) : void
      {
         var _loc2_:TextField = CreateComponent.createTextField(315,195,211,25,"left",18,16776960);
         _loc2_.text = param1;
         this.addChild(_loc2_);
      }
      
      override protected function initialization() : void
      {
         mainPanel = MaterialManager.getIns().getMovieClip("prop_panel");
         this.addChild(mainPanel);
         onePageNum = 10;
         propMessage = createPropBodyMessage(315,236,onePageNum,5,11,5);
         this.addChild(propMessage);
         this.initNum();
         this.updateProp();
         addPropBodyEvent(propMessage);
      }
      
      protected function initNum() : void
      {
         var _loc1_:int = int(itemVos.length);
         initNumPageBar(_loc1_);
      }
      
      protected function initNumPageBar(param1:int, param2:int = 475, param3:int = 358) : void
      {
         createNumPageBar(param1,475,358);
      }
      
      public function updateProp() : void
      {
         var _loc1_:Vector.<ItemVo> = undefined;
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            _loc1_ = ArrayManager.getIns().getCurrentPageItemVos(itemVos,onePageNum,recordPage);
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc3_];
               if(_loc2_.count >= 1)
               {
                  propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_);
               }
               _loc3_++;
            }
            addPropBodyEvent(propMessage);
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         this.recordPage = param1;
         updateProp();
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            sendEvent(_loc2_.prop);
            TipsManager.getIns().removeTips();
         }
      }
      
      protected function sendEvent(param1:Prop) : void
      {
      }
      
      override public function dispose() : void
      {
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
         }
      }
   }
}

