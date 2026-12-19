package modules.horseCollect.view
{
   import com.ywxgame.models.manager.HorseCollectManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class HSelectPropView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var array:Array = [];
      
      public function HSelectPropView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropItem = null;
         mainPanel = addMovieClip("selectProp_panel");
         super.render();
         onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new PropItem(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,20,-5,235,140);
         array = HorseCollectManager.getIns().props;
         total = array.length;
         createNumPageBar(total,475,437);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropItem = null;
         var _loc3_:int = 0;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc2_ = items[_loc4_];
            _loc3_ = getIndex(_loc4_);
            if(_loc3_ < array.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(array[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      public function update(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropItem = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.update(param1);
            _loc3_++;
         }
      }
   }
}

import com.ywxgame.models.manager.HorseCollectManager;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.prop.PropMessage;

class PropItem extends BasicView
{
   
   protected var txtName:TextField;
   
   protected var txtLevel:TextField;
   
   protected var data:Object;
   
   protected var propMessage:PropMessage;
   
   public function PropItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("selectPropItem");
      txtName = this.createTextField(97,17,110,23,"center",16,16777215,true);
      txtLevel = this.createTextField(97,42,110,23,"center",16,0,false);
      propMessage = this.createPropBodyMessage(29,25);
      this.addSimpleBtnEvent();
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:String = param1.target.name;
      var _loc3_:String = _loc2_;
      if("btn_start" === _loc3_)
      {
         this.newDispatchEvent("event-click",data);
      }
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      this.addPropOnlyOne(propMessage,param1.id,param1.collectNum);
      txtName.text = propMessage.propBodys[0].prop.Name;
      txtLevel.text = "坐骑等级：" + param1.level;
   }
   
   public function update(param1:int) : void
   {
      var _loc2_:Object = null;
      if(data)
      {
         _loc2_ = HorseCollectManager.getIns().getHorseProp(param1);
         this.buttonIsGray(this.getBtn("btn_start"),_loc2_.horse.level < data.level);
      }
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
