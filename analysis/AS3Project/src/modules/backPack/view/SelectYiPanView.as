package modules.backPack.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.YiPanVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class SelectYiPanView extends BasicView
   {
      
      private var itemVo:ItemVo;
      
      private var userChoose:String;
      
      private var array:Array;
      
      private var tabbar:McTabBar;
      
      private var total:int = 6;
      
      private var txtSelect:TextField;
      
      private var txtName:TextField;
      
      public function SelectYiPanView()
      {
         this.moduleName = "backpack";
         super();
      }
      
      override protected function render() : void
      {
         tipType = "mall";
         mainPanel = addMovieClipAt("selectYiPan");
         super.render();
         this.createText();
         this.newDispatchEvent("complete");
      }
      
      private function createText() : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc1_:MovieClip = null;
         var _loc4_:TextField = null;
         this.createTitleText(376,200,208,"选择一个心仪的基础属性",0,"center",18,0,false);
         txtSelect = this.createTextField(386,381,164,25,"center",18);
         txtName = this.createTextField(324,141,302,45,"center",35,16759296,true,3355443);
         txtName.filters = Unify.glowFilter();
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < total)
         {
            _loc3_ = "btn_" + _loc5_;
            _loc2_.push(_loc3_);
            _loc1_ = this.getMc(_loc3_);
            _loc4_ = this.createTextField(24,-1,102,25,"left",18);
            _loc1_.txt = _loc4_;
            _loc1_.addChild(_loc4_);
            _loc5_++;
         }
         tabbar = this.getMcTabBar(_loc2_,mainPanel);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:Object = null;
         userChoose = "";
         txtSelect.text = "";
         tabbar.tabbarIndex = -1;
         itemVo = param1 as ItemVo;
         var _loc2_:PropVo = ItemVoManager.getIns().getPropVoById(itemVo.id);
         var _loc5_:YiPanVo = Unify.vo(_loc2_.attributeT4,"YiPan.xml");
         array = AttributeValue.getNameValuesNumber(_loc5_);
         _loc6_ = 0;
         while(_loc6_ < total)
         {
            _loc4_ = tabbar.getMcButtonByIndex(_loc6_).buttonmc;
            _loc3_ = array[_loc6_];
            _loc4_.txt.text = _loc3_.name + "+" + _loc3_.num;
            _loc6_++;
         }
         txtName.text = _loc5_.name;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         var _loc4_:String = null;
         var _loc3_:int = tabbar.tabbarIndex;
         if(_loc3_ >= 0)
         {
            _loc2_ = array[_loc3_];
            userChoose = _loc2_.numName;
            _loc4_ = TipsManager.selectColor(_loc2_.name + "+" + _loc2_.num,"#FF9900");
            txtSelect.htmlText = "你已选择 " + _loc4_;
         }
      }
      
      public function get selectIndex() : String
      {
         return userChoose;
      }
      
      public function get param() : Object
      {
         return {
            "itemId":itemVo.id,
            "selectIndex":selectIndex
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

