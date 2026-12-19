package modules.union.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.basic.IData;
   import modules.union.model.UnionModelManager;
   import org.moon.event.MoonEvent;
   
   public class AddContributeView extends BasicView implements IData
   {
      
      private var unionMoney:TextField;
      
      private var personDevote:TextField;
      
      private var items:Vector.<Item> = new Vector.<Item>();
      
      public function AddContributeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "union";
         mainPanel = getMovieClip("add_contribute");
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         createText();
         createItem();
         updateMoney();
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         _loc3_ = 1;
         while(_loc3_ <= 6)
         {
            _loc1_ = new Item(getMc("week_" + _loc3_),_loc3_);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc3_++;
         }
         var _loc2_:Object = UnionModelManager.getIns().personData.everyWeek;
         if(_loc2_)
         {
            setData(_loc2_);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData(null);
            _loc3_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function createText() : void
      {
         createTextField(266.65,152.55,424.85,24.2,"center",18,16776960,true,0,"每次补贡：联盟资金+10点 个人贡献+10点");
         createTextField(127.05,186.6,656,25.1,"left",18,0,false,0,"补贡说明：每周为一个周期，前2次补签可使用灵魂，之后可使用点券补贡。");
         unionMoney = createTextField(202.2,453.4,70.45,25.1,"left",18,16776960,true);
         personDevote = createTextField(383.2,453.4,70.45,25.1,"left",18,16776960,true);
      }
      
      public function updateMoney() : void
      {
         unionMoney.text = "" + UnionModelManager.getIns().unionData.exp;
         personDevote.text = "" + UnionModelManager.getIns().personData.totalContribution;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.UnionLowIndexVo;
import models.vo.module.UnionReDevoteVo;
import modules.basic.BasicView;
import modules.basic.IData;
import modules.union.model.UnionModelManager;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var _index:int;
   
   private var icon:MovieClip;
   
   private var week:MovieClip;
   
   private var txtDec:TextField;
   
   private var txtMoney:TextField;
   
   private var btn:SimpleButton;
   
   private var day:int = 1;
   
   private var money:int;
   
   public function Item(param1:MovieClip, param2:int)
   {
      super();
      this.mainPanel = param1;
      this._index = param2;
      initview();
   }
   
   protected function initview() : void
   {
      icon = getMc("mc_icon");
      week = getMc("mc_week");
      btn = getBtn("btn_bugong");
      week.gotoAndStop(_index);
      icon.visible = false;
      txtDec = CreateComponent.createTextMultiline(9,54,93,48,"none",16,16750848);
      mainPanel.addChild(txtDec);
      updateMoney();
      var _loc1_:int = UnionModelManager.getIns().unionData.week;
      if(_index >= _loc1_)
      {
         btnIsMouseEnabled(btn,false);
      }
      else
      {
         btn.addEventListener("click",onClose);
      }
   }
   
   protected function onClose(param1:MouseEvent) : void
   {
      var _loc2_:int = 1;
      if(UnionModelManager.getIns().personData.everyWeek != null)
      {
         _loc2_ = int(UnionModelManager.getIns().personData.everyWeek.reDevoteCount);
      }
      this.newDispatchEvent("event-click",{
         "reDevoteCount":_loc2_,
         "day":_index,
         "money":money
      });
   }
   
   public function setData(param1:Object) : void
   {
      trace(param1);
      updateMoney();
      checkBtn();
   }
   
   private function updateMoney() : void
   {
      var _loc2_:Object = UnionModelManager.getIns().personData.everyWeek;
      if(_loc2_)
      {
         day = _loc2_.reDevoteCount || 1;
      }
      if(day > ItemVoManager.getIns().unionReDevoteVos.length)
      {
         day = ItemVoManager.getIns().unionReDevoteVos.length;
      }
      var _loc3_:UnionReDevoteVo = Unify.getObjByArray(ItemVoManager.getIns().unionReDevoteVos,"id",day) as UnionReDevoteVo;
      var _loc1_:int = _loc3_.type - 1;
      createTxtMoney(_loc1_);
      if(_loc1_ == 0)
      {
         txtMoney.text = "灵魂:" + _loc3_.num;
      }
      else
      {
         txtMoney.text = "点券:" + _loc3_.num;
      }
      money = _loc3_.num;
      showFuli();
   }
   
   private function checkBtn() : void
   {
      var _loc1_:Object = null;
      var _loc2_:Object = UnionModelManager.getIns().personData.everyWeek;
      if(_loc2_ && _loc2_.signIn)
      {
         _loc1_ = _loc2_.signIn;
         if(_loc1_.hasOwnProperty("" + _index))
         {
            btn.visible = false;
            icon.visible = true;
         }
      }
   }
   
   public function showFuli() : void
   {
      var _loc1_:Object = null;
      var _loc7_:UnionLowIndexVo = ItemVoManager.getIns().unionLowIndexVos[0];
      var _loc5_:int = UnionModelManager.getIns().unionData.getDay();
      var _loc3_:Number = 1;
      if(_loc5_ <= _loc7_.newUnionDay)
      {
         _loc3_ = Number(_loc7_.newUnionIndexs[2]);
      }
      var _loc2_:int = 0;
      var _loc4_:int = UnionModelManager.getIns().unionConfigVo.unionSpiritDevoteMax * _loc3_;
      var _loc6_:Object = UnionModelManager.getIns().unionData.everyWeek;
      if(_loc6_)
      {
         _loc1_ = _loc6_.spiritExp;
         if(_loc1_ && _loc1_.hasOwnProperty("" + _index))
         {
            _loc2_ = int(_loc1_[_index]);
         }
      }
      txtDec.htmlText = TipsManager.line("当日资金<br>" + _loc2_ + "/" + _loc4_,6);
   }
   
   private function createTxtMoney(param1:int) : void
   {
      var _loc2_:Array = [16777215,16776960];
      if(txtMoney)
      {
         mainPanel.removeChild(txtMoney);
         txtMoney = null;
      }
      txtMoney = createTextField(5,117,104,23,"left",16,_loc2_[param1]);
      mainPanel.addChild(txtMoney);
   }
   
   override public function dispose() : void
   {
      btn.removeEventListener("click",onClose);
      icon = null;
      week = null;
      txtDec = null;
      txtMoney = null;
      btn = null;
      super.dispose();
   }
}
