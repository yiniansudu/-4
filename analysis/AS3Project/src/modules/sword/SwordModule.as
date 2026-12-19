package modules.sword
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SwordLevVo;
   import modules.ModuleBasic;
   import modules.sword.view.SwordItem;
   import modules.utils.CreateComponent;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class SwordModule extends ModuleBasic
   {
      
      private var items:Vector.<SwordItem> = new Vector.<SwordItem>();
      
      private var tipEvent:TipEvent;
      
      private var devLocal_pNum:MovieClip;
      
      public function SwordModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "sword";
         mainContent = getMovieClip("mainPanel");
         devLocal_pNum = mainContent.pNum;
         this.addChild(mainContent);
         this.createItem();
         initPlayerHead(true,new Point(16,0),new Point(117,0));
         tipEvent = new TipEvent(mainContent);
         tipEvent.addDisplayEvent("btn_help",158);
         this.updatePNum(1);
         this.addMcButton(700,38);
      }
      
      public function addMcButton(param1:int, param2:int) : void
      {
         var x:int = param1;
         var y:int = param2;
         CreateComponent.createMcButton("材料获取",x,y,this,function(param1:*):void
         {
            Unify.openModule("propExchange","sword");
         });
      }
      
      private function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc3_:SwordLevVo = null;
         var _loc1_:SwordItem = null;
         var _loc2_:Array = ItemVoManager.getIns().swordLevVos;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc1_ = new SwordItem(mainContent["item_" + _loc3_.id],_loc3_);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc4_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.backFunction(param1.data);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SwordItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      public function updatePNum(param1:int) : void
      {
         devLocal_pNum.gotoAndStop(param1);
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SwordItem = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
            tipEvent.dispose();
            tipEvent = null;
         }
         super.destroy();
      }
   }
}

