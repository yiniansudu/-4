package controllers
{
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SellItemMoreCmd extends UICommnd
   {
      
      public static const feather:String = "feather";
      
      protected var items:Array = [];
      
      protected var view:ItemAgainSure;
      
      protected var itemVos:Vector.<ItemVo>;
      
      protected var tipId:int;
      
      protected var type:String;
      
      public function SellItemMoreCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Item = null;
         "CMD_SELL_MORE_ITEM";
         view = new ItemAgainSure();
         view.newAddEventListener("event-click",onClick);
         this.addChild(view);
         type = param1.getBody().type;
         itemVos = param1.getBody().itemVos;
         var _loc6_:String = type;
         if("feather" === _loc6_)
         {
            _loc2_ = CommonConfig.featherResolveQuality.split(";");
            tipId = 220;
         }
         var _loc3_:Sprite = new Sprite();
         view.addChild(_loc3_);
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = new Item(_loc2_[_loc5_]);
            _loc4_.newAddEventListener("event-click",onClickItem);
            _loc3_.addChild(_loc4_);
            items.push(_loc4_);
            _loc5_++;
         }
         Unify.displayRank(items,5,20,0,0,0);
         _loc3_.y = 212;
         _loc3_.x = 940 - _loc3_.width >> 1;
         updateNum(0);
      }
      
      private function updateNum(param1:int) : void
      {
         view.text.htmlText = Unify.tip(tipId,param1);
      }
      
      private function onClickItem(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:ItemVo = null;
         var _loc7_:Object = null;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = this.getQualitys();
         if(itemVos != null)
         {
            _loc4_ = 0;
            _loc8_ = 0;
            while(_loc8_ < itemVos.length)
            {
               _loc10_ = itemVos[_loc8_];
               _loc6_ = 0;
               _loc2_ = 0;
               if(type == "feather")
               {
                  _loc7_ = ItemVoManager.getIns().getFeatherVoById(_loc10_.id);
                  _loc6_ = int(_loc7_.quality);
                  _loc2_ = int(_loc7_.resolveNum);
               }
               _loc9_ = 0;
               while(_loc9_ < _loc5_.length)
               {
                  _loc3_ = int(_loc5_[_loc9_]);
                  if(_loc6_ == _loc3_)
                  {
                     _loc4_ += _loc2_;
                  }
                  _loc9_++;
               }
               _loc8_++;
            }
            updateNum(_loc4_);
         }
      }
      
      private function getQualitys() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_.hasSelect)
            {
               _loc1_.push(_loc2_.quality);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         var _loc5_:RequestProxy = null;
         var _loc4_:String = null;
         var _loc3_:Object = null;
         if(param1.data)
         {
            _loc2_ = this.getQualitys();
            _loc5_ = new RequestProxy();
            if(_loc2_.length <= 0)
            {
               _loc5_.alert(0,"请选择品质");
               return;
            }
            if(type == "feather")
            {
               _loc4_ = "scene.equipSecondHandler.oneKeyDisassembledFeather";
            }
            _loc3_ = {"qualitys":_loc2_};
            _loc5_.sendMessage(_loc4_,backFunction,_loc3_);
         }
         dispose();
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc7_:Array = param1.addItems;
         var _loc2_:Array = param1.removeItems;
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc5_.push({"entityId":_loc2_[_loc6_]});
            _loc6_++;
         }
         var _loc4_:Object = {
            "items":_loc7_,
            "removeItems":_loc5_
         };
         var _loc3_:RequestProxy = new RequestProxy();
         _loc3_.updateSaveData(_loc4_);
         facade.sendNotification("SELL_MORE_ITEM_COMPLETE");
      }
      
      private function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         view.removeFromParent(true);
         view = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items = null;
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.prop.PropColor;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class ItemAgainSure extends BasicView
{
   
   public var text:TextField;
   
   private var btnSure:McButton;
   
   private var btnCancel:McButton;
   
   public function ItemAgainSure()
   {
      super();
      this.moduleName = "material";
      this.mainPanel = this.addMovieClip("resolve_panel");
      btnSure = createMcButton(null,null,"warn_button_sure");
      btnCancel = createMcButton(null,null,"warn_button_cancel");
      mainPanel.addChild(btnSure.buttonmc);
      mainPanel.addChild(btnCancel.buttonmc);
      btnSure.buttonmc.x = 338;
      btnSure.buttonmc.y = 364;
      btnCancel.buttonmc.x = 523;
      btnCancel.buttonmc.y = 364;
      text = TextManager.createTextMultiline(279,265,380,60,18,0);
      this.addChild(text);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",param1.currentTarget == btnSure);
   }
}

class Item extends BasicView
{
   
   public var box:MovieClip;
   
   public var quality:int;
   
   public function Item(param1:int)
   {
      super();
      this.moduleName = "material";
      box = this.addMovieClip("check_box");
      box.gotoAndStop(1);
      this.buttonMode = true;
      this.addEventListener("click",onClick);
      var _loc3_:String = PropColor.TYPES[param1];
      var _loc2_:uint = uint(PropColor.COLORS[param1]);
      var _loc4_:TextField = this.createTextField(25,-2,64,30,"left",22,_loc2_,true);
      _loc4_.text = _loc3_;
      this.quality = param1;
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      box.gotoAndStop(3 - box.currentFrame);
      this.newDispatchEvent("event-click");
   }
   
   public function get hasSelect() : Boolean
   {
      return box.currentFrame == 2;
   }
   
   override public function dispose() : void
   {
      this.removeEventListener("click",onClick);
      super.dispose();
   }
}
