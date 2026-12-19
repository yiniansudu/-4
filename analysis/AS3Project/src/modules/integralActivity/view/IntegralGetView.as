package modules.integralActivity.view
{
   import flash.display.Bitmap;
   import models.vo.module.IntegralGetVo;
   import models.vo.module.ItemVoManager;
   import modules.activity.model.ActivityModelManager;
   import modules.basic.BasicView;
   import modules.integralActivity.utils.IntegralConst;
   import org.moon.event.MoonEvent;
   
   public class IntegralGetView extends BasicView
   {
      
      private var items:Vector.<Item>;
      
      public function IntegralGetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "integralActivity";
      }
      
      override protected function render() : void
      {
         var _loc4_:Vector.<IntegralGetVo> = undefined;
         var _loc5_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:Bitmap = null;
         var _loc1_:int = IntegralConst.SJJF;
         var _loc6_:Boolean = ActivityModelManager.getIns().activityIsOpenById(_loc1_);
         items = new Vector.<Item>();
         if(_loc6_)
         {
            _loc4_ = ItemVoManager.getIns().integralGetVos;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc3_ = new Item(_loc4_[_loc5_]);
               _loc3_.x = 135;
               _loc3_.y = 143 + 67 * _loc5_;
               this.addChild(_loc3_);
               _loc3_.newAddEventListener("GET",onGetFun);
               items.push(_loc3_);
               _loc5_++;
            }
         }
         else
         {
            _loc2_ = getBitmap("icon_over");
            _loc2_.x = 330;
            _loc2_.y = 290;
            this.addChild(_loc2_);
         }
      }
      
      private function onGetFun(param1:MoonEvent) : void
      {
         this.newDispatchEvent("GET",param1.data);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].update();
            _loc1_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("GET",onGetFun);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items = null;
         super.dispose();
      }
   }
}

import models.vo.module.IntegralGetVo;
import modules.basic.BasicView;
import modules.integralActivity.model.IntegralModelManager;
import modules.utils.IconLoad;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var mcBtn:McButton;
   
   private var vo:IntegralGetVo;
   
   private var icon:IconLoad;
   
   public function Item(param1:IntegralGetVo)
   {
      this.vo = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "integralActivity";
      mainPanel = getMovieClip("getMc");
      this.addChild(mainPanel);
      mcBtn = createMcButton("btn",mainPanel);
      if(vo.type == 1)
      {
         mcBtn.buttonmc.icon.gotoAndStop(1);
      }
      else
      {
         mcBtn.buttonmc.icon.gotoAndStop(3);
      }
      icon = new IconLoad();
      icon.type = "integralActivity";
      icon.load(vo.iconId);
      icon.x = 68;
      icon.y = 4;
      mainPanel.addChild(icon);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("GET",vo.id);
   }
   
   public function update() : void
   {
      var _loc1_:int = 0;
      var _loc2_:int = 0;
      var _loc3_:Object = IntegralModelManager.getIns().integralGet;
      for(var _loc4_:String in _loc3_)
      {
         _loc1_ = int(_loc4_);
         _loc2_ = int(_loc3_[_loc4_]);
         if(_loc1_ == vo.type)
         {
            mcBtn.isButtonModel = true;
            imageIsGray(mcBtn.buttonmc,false);
            if(_loc2_ == 0)
            {
               mcBtn.isButtonModel = false;
               imageIsGray(mcBtn.buttonmc,true);
            }
            else if(_loc2_ == 2)
            {
               mcBtn.isButtonModel = false;
               if(vo.type == 1)
               {
                  mcBtn.buttonmc.icon.gotoAndStop(2);
               }
               else
               {
                  mcBtn.buttonmc.icon.gotoAndStop(4);
               }
            }
         }
      }
   }
   
   override public function dispose() : void
   {
      mcBtn.newRemoveEventListener("event-down",onMoonHandler);
      mcBtn.dispose();
      mcBtn = null;
      icon.removeFromParent(true);
      icon = null;
      super.dispose();
   }
}
