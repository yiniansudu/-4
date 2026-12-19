package modules.backPack.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class SelectPropBoxView extends BasicView
   {
      
      protected var itemVo:ItemVo;
      
      protected var mcNumberBar:McNumberBar;
      
      protected var onePageNum:int = 5;
      
      protected var itemIds:Array = [];
      
      protected var itemNums:Array = [];
      
      protected var currPage:int = 0;
      
      protected var light:MovieClip;
      
      protected var userChoose:int = -1;
      
      protected var txtName:TextField;
      
      protected var propMessage:PropMessage;
      
      public function SelectPropBoxView()
      {
         this.moduleName = "backpack";
         super();
      }
      
      override protected function render() : void
      {
         tipType = "mall";
         mainPanel = addMovieClipAt("selectPropBox");
         light = MaterialManager.getIns().getMovieClip("selectLight");
         light.gotoAndStop(2);
         txtName = this.createTextField(380,380,199,30,"center",25);
         super.render();
         this.newDispatchEvent("complete");
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:RewardVo = null;
         if(propMessage == null)
         {
            propMessage = this.createPropBodyMessage(290,245,5,5,22);
            this.createMcNumberBar();
         }
         itemVo = param1 as ItemVo;
         var _loc3_:PropVo = ItemVoManager.getIns().getPropVoById(itemVo.id);
         var _loc4_:Array = _loc3_.rewardId.split(";");
         itemIds.length = 0;
         itemNums.length = 0;
         for each(var _loc2_:int in _loc4_)
         {
            _loc5_ = ItemVoManager.getIns().getRewardById(_loc2_);
            itemIds = itemIds.concat(_loc5_.itemIds);
            itemNums = itemNums.concat(_loc5_.nums);
         }
         mcNumberBar.setTotalPageUpdate(itemIds.length,onePageNum);
         mcNumberBar.reset();
      }
      
      protected function createMcNumberBar() : void
      {
         var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         _loc1_.restrict = "0-9";
         mcNumberBar = new McNumberBar();
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("chage",onChange);
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         currPage = int(param1.data) - 1;
         this.updateItem();
         this.selectProp();
      }
      
      protected function updateItem() : void
      {
         var _loc5_:int = 0;
         var _loc3_:PropBody = null;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         this.removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = propMessage.propBodys[_loc5_];
            _loc4_ = _loc5_ + currPage * onePageNum;
            if(_loc4_ < itemIds.length)
            {
               _loc1_ = int(itemIds[_loc4_]);
               _loc2_ = int(itemNums[_loc4_]);
               _loc3_.data = _loc4_;
               _loc3_.addPropByItemVo(new ItemVo(_loc1_,_loc2_));
            }
            _loc5_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop)
         {
            if(param1.type == "mouseOver")
            {
               TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
            }
            else if(_loc2_.filters == null || _loc2_.filters.length == 0)
            {
               userChoose = int(_loc2_.data);
               this.addSelect(_loc2_);
            }
         }
      }
      
      protected function addSelect(param1:PropBody) : void
      {
         var _loc2_:String = null;
         if(param1.prop)
         {
            if(param1.data == userChoose)
            {
               propMessage.addChild(light);
               light.x = param1.x - 2;
               light.y = param1.y - 2;
               _loc2_ = param1.prop.Name + "x" + param1.prop.itemVo.count;
               txtName.htmlText = "你已选择" + TipsManager.selectColor(_loc2_,"#FF4526");
            }
         }
      }
      
      protected function selectProp() : void
      {
         if(propMessage.contains(light))
         {
            propMessage.removeChild(light);
         }
         for each(var _loc1_:PropBody in propMessage.propBodys)
         {
            this.addSelect(_loc1_);
         }
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         super.removeFromParent(param1);
         if(txtName)
         {
            txtName.text = "";
            userChoose = -1;
         }
      }
      
      public function get selectIndex() : int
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
         trace(mainPanel);
         if(propMessage)
         {
            this.removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
         }
         super.dispose();
      }
   }
}

