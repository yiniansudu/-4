package modules.swordYi
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.sword.model.SwordModelManager;
   import modules.swordYi.view.AttrItem;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class AttrItem2 extends AttrItem
   {
      
      protected var lock:MovieClip;
      
      protected var swords:Array = [];
      
      protected var txtActive:TextField;
      
      public function AttrItem2(param1:String, param2:String)
      {
         super(param1,param2);
      }
      
      override protected function renderNext() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         lock = this.getMc("lock");
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = this.getMc("swordIcon" + _loc2_);
            _loc1_.gotoAndStop(2);
            swords.push(_loc1_);
            _loc2_++;
         }
         txtActive = this.createTitleText(181,2,65,"已激活",0,"center",16,3313948);
         txtActive.visible = false;
         lock.addEventListener("mouseOver",onOver);
      }
      
      override public function setData(param1:Object) : void
      {
         super.setData(param1);
         lock.visible = false;
         txtActive.visible = true;
         Unify.hide(swords);
      }
      
      public function setClose(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         this.unOpen();
         var _loc6_:Object = this.getAttrData();
         txtKey.text = _loc6_.keyName;
         txtValue.text = _loc6_.value;
         var _loc4_:Object = SwordModelManager.getIns().getSwordShi();
         _loc5_ = param1 + 1;
         while(_loc5_ < swords.length)
         {
            swords[_loc5_].visible = false;
            _loc5_++;
         }
         _loc5_ = 0;
         for(var _loc2_ in _loc4_)
         {
            _loc3_ = _loc4_[_loc2_];
            if(_loc3_ && _loc3_.lv == 10)
            {
               swords[_loc5_++].gotoAndStop(1);
            }
         }
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         var _loc2_:int = 429 + (index - 2);
         TipsManager.getIns().showSimpleById(_loc2_,lock);
      }
      
      override public function dispose() : void
      {
         lock.removeEventListener("mouseOver",onOver);
         super.dispose();
      }
   }
}

