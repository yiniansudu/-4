package modules.pet.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.vo.PetConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetItemVo;
   import models.vo.pet.PetTrainVo;
   import modules.pet.model.PetModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class PetFosterView extends PetFeedView
   {
      
      protected var smMc:MovieClip;
      
      protected var ql_progress:McProgressBar;
      
      protected var gg_progress:McProgressBar;
      
      protected var ll_progress:McProgressBar;
      
      protected var eatItem:EatItem;
      
      public var isMore:Boolean;
      
      public function PetFosterView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "pet";
         mainPanel = getMovieClip("foster_panel");
         createText();
         smMc = mainPanel.smMc;
         smMc.addEventListener("mouseOver",onMOver);
         this.initEatItem();
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         ql_progress = getMcProgress(mainPanel["ql_progress"]);
         gg_progress = getMcProgress(mainPanel["gg_progress"]);
         ll_progress = getMcProgress(mainPanel["ll_progress"]);
         update();
      }
      
      override public function update() : void
      {
         super.update();
         if(eatItem)
         {
            eatItem.update();
         }
      }
      
      protected function initEatItem() : void
      {
         eatItem = new EatItem();
         eatItem.setData(2);
         eatItem.displayRank(490,376,10);
         eatItem.newAddEventListener("event-click",onSend);
         this.addChild(eatItem);
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         clickPropBody = param1.data as PropBody;
         isMore = Boolean(param1.dataType);
         this.menuBackFunction("4");
      }
      
      private function createText() : void
      {
         var _loc1_:TextField = CreateComponent.createTextField(626,232,127,20);
         var _loc2_:TextField = CreateComponent.createTextField(626,263,127,20);
         var _loc3_:TextField = CreateComponent.createTextField(626,292,127,20);
         mainPanel.addChild(_loc1_);
         mainPanel.addChild(_loc2_);
         mainPanel.addChild(_loc3_);
         mainPanel["txt_sm"] = _loc1_;
         mainPanel["txt_gj"] = _loc2_;
         mainPanel["txt_fy"] = _loc3_;
      }
      
      protected function onMOver(param1:MouseEvent) : void
      {
         var _loc2_:String = TipsManager.white(ItemVoManager.getIns().getTipsContentById(104));
         TipsManager.getIns().showSimple(TipsManager.line(_loc2_,3),smMc);
      }
      
      override protected function changeProp() : void
      {
      }
      
      override public function updateProperty() : void
      {
         var _loc5_:PetConfigVO = PetModelManager.getIns().currentPet.petConfigVo;
         var _loc1_:PetItemVo = PetModelManager.getIns().currentPet.petItemVo;
         var _loc2_:Object = getFosterData(0);
         var _loc3_:Object = getFosterData(1);
         var _loc4_:Object = getFosterData(2);
         ql_progress.value = _loc2_.v;
         gg_progress.value = _loc3_.v;
         ll_progress.value = _loc4_.v;
         mainPanel.txt_sm.text = _loc2_.t;
         mainPanel.txt_gj.text = _loc3_.t;
         mainPanel.txt_fy.text = _loc4_.t;
      }
      
      private function getFosterData(param1:int) : Object
      {
         var _loc9_:PetTrainVo = null;
         var _loc4_:Boolean = false;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = PetModelManager.getIns().currentPet.petItemVo.fosters;
         var _loc7_:Array = PetModelManager.getIns().currentPet.petItemVo.fosterList;
         var _loc6_:int = int(_loc7_[param1]);
         var _loc5_:Object = {
            "v":0,
            "t":""
         };
         _loc8_ = 0;
         while(_loc8_ < ItemVoManager.getIns().petTrainVos.length)
         {
            _loc9_ = ItemVoManager.getIns().petTrainVos[_loc8_];
            _loc2_ = int(_loc3_[param1]) + 1;
            if(_loc9_.id == _loc2_)
            {
               _loc4_ = true;
               break;
            }
            _loc8_++;
         }
         if(_loc4_)
         {
            _loc5_.v = _loc6_ / _loc9_.trainValue;
            _loc5_.t = _loc6_ + "/" + _loc9_.trainValue;
         }
         else
         {
            _loc5_.v = 1;
            _loc5_.t = "培养进度已满";
         }
         return _loc5_;
      }
      
      override protected function removePropAll() : void
      {
      }
      
      public function getBtnPos(param1:int) : Point
      {
         return eatItem.getBtnPos(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         smMc.removeEventListener("mouseOver",onMOver);
      }
   }
}

