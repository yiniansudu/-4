package modules.union.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.union.model.UnionModelManager;
   import modules.utils.Unify;
   
   public class UnionWelfareView extends UnionBasicView
   {
      
      private var txtSm:TextField;
      
      private var txtTop:TextField;
      
      private var txtMoney:TextField;
      
      private var items:Array = [];
      
      private var num:int = 4;
      
      public function UnionWelfareView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         mainPanel = getMovieClip("union_welfare");
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BuffItem = null;
         super.render();
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < num)
         {
            _loc1_ = new BuffItem(this.moduleName,_loc2_);
            _loc1_.buttonMode = true;
            _loc1_.addEventListener("mouseOver",onMouseOver);
            _loc1_.addEventListener("mouseOut",onMouseOut);
            _loc1_.addEventListener("mouseDown",onMouseDown);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,num,-3,0,88,192);
         txtSm = this.createTextField(346,417,241,25,"center",18);
         txtTop = this.createTextField(380,146,164,25,"center",18,16776960);
         txtMoney = this.createTextField(93,471,241,25,"left",18,16776960);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:BuffItem = param1.currentTarget as BuffItem;
         if(_loc2_.light.currentFrame == 1)
         {
            _loc2_.light.visible = false;
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BuffItem = null;
         _loc3_ = 0;
         while(_loc3_ < num)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_.light.currentFrame == 1)
            {
               _loc2_.light.visible = false;
            }
            _loc3_++;
         }
         _loc2_ = param1.currentTarget as BuffItem;
         _loc2_.light.visible = true;
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BuffItem = null;
         _loc3_ = 0;
         while(_loc3_ < num)
         {
            _loc2_ = items[_loc3_];
            _loc2_.light.gotoAndStop(1);
            _loc2_.light.visible = false;
            _loc3_++;
         }
         _loc2_ = param1.currentTarget as BuffItem;
         _loc2_.light.visible = true;
         _loc2_.light.gotoAndStop(2);
         setBtn(true);
         txtSm.text = "你选择了" + _loc2_.txtName.text;
      }
      
      public function initData() : void
      {
         txtSm.text = "请选择一项祝福";
         setBtn(false);
         this.update();
      }
      
      public function setBtn(param1:Boolean) : void
      {
         this.buttonIsGray(this.getBtn("btn_sure"),!param1);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:BuffItem = null;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = items[_loc3_];
            _loc2_.light.gotoAndStop(1);
            _loc2_.light.visible = false;
            _loc2_.update();
            _loc3_++;
         }
         setBtn(false);
         txtSm.text = "";
         var _loc1_:int = UnionModelManager.getIns().personData.canFreeGetBuff ? 464 : 465;
         txtTop.text = Unify.tip(_loc1_);
         txtMoney.visible = false;
         if(!UnionModelManager.getIns().personData.canFreeGetBuff)
         {
            txtMoney.visible = true;
            txtMoney.text = "联盟贡献 " + UnionModelManager.getIns().personData.totalContribution;
         }
      }
      
      public function get param() : Object
      {
         var _loc3_:int = 0;
         var _loc1_:BuffItem = null;
         var _loc2_:Object = {"buffId":0};
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = items[_loc3_];
            if(_loc1_.light.visible)
            {
               _loc2_.buffId = _loc1_.buffId;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function removeBtnEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BuffItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.buttonMode = false;
            _loc1_.removeEventListener("mouseOver",onMouseOver);
            _loc1_.removeEventListener("mouseOut",onMouseOut);
            _loc1_.removeEventListener("mouseDown",onMouseDown);
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         if(items)
         {
            removeBtnEvent();
            items = null;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.vo.BuffSceneConfigVo;
import models.vo.module.ItemVoManager;
import models.vo.module.UnionVo;
import modules.basic.BasicView;
import modules.union.model.UnionModelManager;
import modules.utils.MaterialManager;
import modules.utils.buff.PropBodyBuff;
import modules.utils.buff.PropBuff;
import modules.utils.buff.PropBuffMessage;

class BuffItem extends BasicView
{
   
   public var txtName:TextField;
   
   private var txtAttribute:TextField;
   
   private var txtTime:TextField;
   
   private var txtConsume:TextField;
   
   private var buffMessage:PropBuffMessage;
   
   public var light:MovieClip;
   
   public var index:int;
   
   public var buffId:int;
   
   public function BuffItem(param1:String, param2:int)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("welfareItem");
      this.mainPanel.gotoAndStop(param2 + 1);
      this.index = param2;
      this.light = this.mainPanel.light;
      this.light.visible = false;
      this.light.gotoAndStop(1);
      this.createBuffMessage();
      this.txtName = this.createTextField(9,18,168,27,"center",20);
      this.txtAttribute = this.createTextField(11,125,164,23,"center",16,16776960);
      this.txtTime = this.createTextField(11,151,164,23,"center",16,16776960);
      this.txtConsume = this.createTextField(11,178,164,23,"center",16,16777215);
      this.setData(param2);
   }
   
   protected function createBuffMessage() : void
   {
      buffMessage = new PropBuffMessage(MaterialManager.getIns().getClass("min_body"),1);
      buffMessage.x = 66;
      buffMessage.y = 58;
      this.addChild(buffMessage);
   }
   
   public function setData(param1:int) : void
   {
      var _loc5_:* = null;
      var _loc6_:UnionVo = UnionModelManager.getIns().currentUnionVo;
      var _loc4_:BuffSceneConfigVo = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc6_.buffSceneIds[param1]);
      var _loc2_:Array = _loc4_.describe.split("：");
      txtName.text = _loc2_[0];
      txtAttribute.text = _loc2_[1].split("{")[0] + getEffect(_loc4_.buffEffect);
      txtTime.text = "持续时间" + _loc4_.consumeParam + "分钟";
      txtConsume.text = "消耗贡献：" + CommonConfig.consumDevote;
      buffId = _loc4_.id;
      var _loc3_:PropBodyBuff = buffMessage.propBodys[0];
      _loc3_.addProp(new PropBuff(_loc4_.id,true));
   }
   
   public function update() : void
   {
      txtConsume.visible = !UnionModelManager.getIns().personData.canFreeGetBuff;
   }
   
   public function getEffect(param1:Number) : String
   {
      if(param1 > 1)
      {
         return param1 + "点";
      }
      return Math.round(param1 * 100) + "%";
   }
}
