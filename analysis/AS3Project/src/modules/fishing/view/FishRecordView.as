package modules.fishing.view
{
   import flash.events.MouseEvent;
   import modules.basic.BasicViewNumPage;
   import modules.fishing.model.FishingProxy;
   import modules.utils.Unify;
   
   public class FishRecordView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var logs:Array;
      
      public function FishRecordView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("record_panel");
         super.render();
         this.addBtnEventByName("btn_close");
         this.createItem();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 10;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item();
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,1,1,171,127);
         Unify.hide(items);
      }
      
      public function setData() : void
      {
         logs = FishingProxy.logs;
         createNumPageBar(logs.length,460,484);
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
            if(_loc3_ < logs.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(logs[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
   }
}

import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.fishing.model.FishingProxy;
import modules.utils.Unify;
import org.moon.basic.BasicUI;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   public function Item()
   {
      super();
      this.addChild(BasicUI.getRect(591,34,0,0,0,0));
      txt = this.createTextField(70,3,400,25,"left",18,0,false);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:String = DateModelManager.getIns().getFullDateTime(param1[0]);
      var _loc2_:int = int(param1[1]);
      var _loc4_:Object = JSON.parse(FishingProxy.config["fish" + _loc2_]);
      var _loc6_:String = _loc4_.name;
      var _loc5_:String = ItemVoManager.getIns().getPropName(_loc4_.giveId);
      txt.text = Unify.tip(298,[_loc3_,_loc6_,_loc5_]);
   }
}
