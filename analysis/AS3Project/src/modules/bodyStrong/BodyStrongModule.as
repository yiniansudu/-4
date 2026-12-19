package modules.bodyStrong
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import modules.ModuleBasic;
   import modules.bodyStrong.model.BodyStrongModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class BodyStrongModule extends ModuleBasic
   {
      
      protected var items:Array = [];
      
      protected var txtAttr:TextField;
      
      public function BodyStrongModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         initPlayerHead(false,new Point(23,171),new Point(23,300));
      }
      
      override public function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc2_:SimpleButton = null;
         var _loc1_:int = 0;
         var _loc3_:Item = null;
         this.moduleName = "bodyStrong";
         mainContent = getMovieClip("mainPanel");
         this.addChild(mainContent);
         _loc4_ = 0;
         while(_loc4_ < mainContent.numChildren)
         {
            _loc2_ = mainContent.getChildAt(_loc4_) as SimpleButton;
            if(_loc2_)
            {
               _loc2_.addEventListener("click",onClick);
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 12)
         {
            _loc1_ = 10001 + _loc4_;
            _loc3_ = new Item(mainContent["b_" + _loc1_]);
            _loc3_.newAddEventListener("event-click",onClickItem);
            items.push(_loc3_);
            _loc4_++;
         }
         txtAttr = CreateComponent.createTextMultiline(795,268,110,100,"none",18,16776960,true);
         this.addChild(txtAttr);
      }
      
      public function updateRedPoint() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].updateRedPoint();
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc3_:Item = null;
         var _loc4_:Object = null;
         var _loc1_:Object = BodyStrongModelManager.getIns().curr;
         var _loc2_:Object = {
            "hpMax":0,
            "mpMax":0,
            "phyDef":0,
            "atk":0
         };
         _loc5_ = 0;
         while(_loc5_ < items.length)
         {
            _loc3_ = items[_loc5_];
            _loc3_.update();
            _loc4_ = _loc1_[_loc3_.levelVo.id];
            if(_loc4_)
            {
               var _loc6_:String = _loc3_.levelVo.attributeT;
               var _loc7_:Number = _loc2_[_loc6_] + Unify.getArrayValueByCount(_loc3_.levelVo.attributV.split(";"),_loc4_.level);
               _loc2_[_loc6_] = _loc7_;
            }
            _loc5_++;
         }
         txtAttr.text = "";
         txtAttr.appendText("生命+" + _loc2_["hpMax"] + "\n");
         txtAttr.appendText("魔法+" + _loc2_["mpMax"] + "\n");
         txtAttr.appendText("攻击+" + _loc2_["atk"] + "\n");
         txtAttr.appendText("防御+" + _loc2_["phyDef"] + "\n");
         updateRedPoint();
      }
      
      protected function onClickItem(param1:MoonEvent) : void
      {
         this.backFunction(param1.data);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name.split("_")[1];
         this.backFunction(_loc3_);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         if(mainContent)
         {
            _loc2_ = 0;
            while(_loc2_ < mainContent.numChildren)
            {
               _loc1_ = mainContent.getChildAt(_loc2_) as SimpleButton;
               if(_loc1_)
               {
                  _loc1_.removeEventListener("click",onClick);
               }
               _loc2_++;
            }
            mainContent = null;
         }
         super.destroy();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.module.BodyLevVo;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.bodyStrong.model.BodyStrongModelManager;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var btn:SimpleButton;
   
   private var light:MovieClip;
   
   private var txt:TextField;
   
   public var levelVo:BodyLevVo;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.name = mainPanel.name.split("_")[1];
      btn = param1["btn"];
      light = param1["light"];
      txt = this.createTextField(32,88,38,23,"left",16,16777062);
      param1.addChild(txt);
      light.visible = false;
      btn.addEventListener("click",onClick);
      btn.addEventListener("mouseOver",onMOver);
      levelVo = ItemVoManager.getIns().getBodyLevId(int(name));
      this.update();
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      this.newDispatchEvent("event-click",name);
   }
   
   protected function onMOver(param1:MouseEvent) : void
   {
      var _loc5_:Array = null;
      var _loc7_:SimpleButton = param1.currentTarget as SimpleButton;
      var _loc3_:int = 138 + int(name) - 10001;
      var _loc4_:Object = BodyStrongModelManager.getIns().curr;
      var _loc6_:int = 0;
      var _loc2_:int = 0;
      if(_loc4_.hasOwnProperty(name))
      {
         _loc6_ = int(_loc4_[name].level);
         _loc5_ = levelVo.attributV.split(";");
         _loc2_ = Unify.getArrayValueByCount(_loc5_,_loc6_);
      }
      var _loc8_:String = TipsManager.white(ItemVoManager.getIns().getTipReplaces(_loc3_,[_loc6_,_loc2_]));
      TipsManager.getIns().showSimple(_loc8_,_loc7_);
   }
   
   public function update() : void
   {
      var _loc1_:Object = BodyStrongModelManager.getIns().curr;
      var _loc2_:int = 0;
      if(_loc1_.hasOwnProperty(name))
      {
         _loc2_ = int(_loc1_[name].level);
      }
      txt.text = "Lv." + _loc2_;
      var _loc3_:int = int(levelVo.propNum);
      var _loc4_:int = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(levelVo.propId);
      light.visible = false;
      if(_loc2_ < levelVo.levelMax)
      {
         light.visible = _loc4_ >= _loc3_;
      }
   }
   
   public function updateRedPoint() : void
   {
      var _loc1_:Boolean = BodyStrongModelManager.getIns().getRedPoint(Number(this.name));
      var _loc2_:Sprite = mainPanel.getChildByName("redPoint") as Sprite;
      if(_loc2_)
      {
         mainPanel.removeChild(_loc2_);
      }
      if(_loc1_)
      {
         _loc2_ = Unify.redPoint(30,30);
         _loc2_.name = "redPoint";
         mainPanel.addChild(_loc2_);
      }
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEventListener("click",onClick);
         btn.removeEventListener("mouseOver",onMOver);
      }
   }
}
