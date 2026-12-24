package modules.horse.view.refine
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.wing.model.WingModelManager;
   import org.moon.TextManager;
   
   public class EquipWashSureView extends HorseEquQHView
   {
      
      private var txtOld:TextField;
      
      private var txtNew:TextField;
      
      private var arrows:Array = [];
      
      private var btnOld:SimpleButton;
      
      private var btnNew:SimpleButton;
      
      public function EquipWashSureView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         createView("washSure");
      }
      
      override protected function createView(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         mainPanel = getMovieClip(param1);
         this.addChild(mainPanel);
         txtOld = TextManager.createTextMultiline(253,342,151,100,16,16776960,true);
         txtNew = TextManager.createTextMultiline(534,342,151,100,16,16776960,true);
         mainPanel.addChild(txtOld);
         mainPanel.addChild(txtNew);
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc2_ = mainPanel["a" + _loc3_];
            if(_loc2_)
            {
               _loc2_.gotoAndStop(3);
               arrows.push(_loc2_);
            }
            _loc3_++;
         }
         if(arrows.length == 4)
         {
            txtOld.y = txtNew.y = 318;
         }
         btnOld = this.getBtn("btn_old");
         btnNew = this.getBtn("btn_new");
         btnOld.addEventListener("click",onClick);
         btnNew.addEventListener("click",onClick);
      }
      
      private function isFeather(param1:*) : Boolean
      {
         return String(param1).substr(0,1) == "6";
      }
      
      public function getConfigVo(param1:Number) : Object
      {
         if(isFeather(param1))
         {
            return ItemVoManager.getIns().getFeatherVoById(param1).cloneFeather;
         }
         return ItemVoManager.getIns().getEquipmentVoById(param1).clone;
      }
      
      public function setData(param1:Object, param2:Object) : void
      {
         var _loc10_:int = 0;
         var _loc18_:Object = null;
         var _loc16_:String = null;
         var _loc3_:* = undefined;
         var _loc15_:String = null;
         var _loc6_:Object = null;
         var _loc5_:String = null;
         var _loc13_:* = undefined;
         var _loc4_:MovieClip = null;
         Unify.hide(arrows);
         txtOld.text = txtNew.text = "";
         var _loc11_:Number = Number(param1.id);
         var _loc14_:int = int(param1.level);
         var _loc19_:ItemVo = param1 as ItemVo;
         var _loc8_:Object = getConfigVo(_loc11_);
         var _loc17_:Object = getConfigVo(_loc11_);
         _loc8_.buildFromObject(_loc19_.orgData);
         _loc17_.buildFromObject(param2);
         var _loc12_:Array = AttributeValue.getNameValues(_loc8_,_loc14_);
         var _loc9_:Array = AttributeValue.getNameValues(_loc17_,_loc14_);
         // Older saves can have fewer affixes than the new roll.
         if(isFeather(_loc11_))
         {
            for each(var before:Object in _loc12_) txtOld.htmlText += setTextColor(before);
            for each(var after:Object in _loc9_) txtNew.htmlText += setTextColor(after);
            return;
         }
         var _loc7_:int = int(_loc12_.length);
         _loc10_ = 0;
         while(_loc10_ < _loc7_)
         {
            _loc18_ = _loc12_[_loc10_];
            _loc16_ = _loc18_.num.split("(")[0];
            _loc3_ = _loc16_.search("%") == -1 ? Unify.roundFdInt(Number(_loc16_)) : _loc16_;
            _loc15_ = _loc18_.name + _loc18_.sign + _loc3_ + "\n";
            txtOld.htmlText += _loc15_;
            _loc6_ = _loc9_[_loc10_];
            _loc5_ = _loc6_.num.split("(")[0];
            _loc13_ = _loc5_.search("%") == -1 ? Unify.roundFdInt(Number(_loc5_)) : _loc5_;
            _loc15_ = _loc6_.name + _loc6_.sign + _loc13_ + "\n";
            txtNew.htmlText += _loc15_;
            if(arrows.length > 0)
            {
               _loc3_ = _loc16_.search("%") == -1 ? Unify.roundFdInt(_loc16_) : Unify.roundFdInt(_loc16_.split("%")[0]);
               _loc13_ = _loc5_.search("%") == -1 ? Unify.roundFdInt(_loc5_) : Unify.roundFdInt(_loc5_.split("%")[0]);
               _loc4_ = arrows[_loc10_];
               _loc4_.visible = true;
               _loc4_.gotoAndStop(Unify.round(_loc13_) > Unify.round(_loc3_) ? 1 : (Unify.round(_loc13_) < Unify.round(_loc3_) ? 2 : 3));
            }
            _loc10_++;
         }
      }
      
      private function setTextColor(param1:Object) : String
      {
         var _loc4_:Number = NaN;
         var _loc3_:String = "";
         if(param1.num.split("%").length == 2)
         {
            _loc4_ = Number(param1.num.split("%")[0]);
            _loc4_ = _loc4_ / 100;
            _loc3_ = "%";
         }
         else
         {
            _loc4_ = Number(param1.num);
         }
         return WingModelManager.getIns().changeColor(param1.numName,param1.name + param1.sign,_loc4_,_loc3_);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(param1.target == btnNew)
         {
            this.newDispatchEvent("event-click",{"isReplace":1});
         }
         else if(this.moduleName == "wing")
         {
            this.newDispatchEvent("keep-feather");
         }
         this.removeFromParent();
      }
      
      public function setTextPosition(param1:Point, param2:Point) : void
      {
         txtOld.x = param1.x;
         txtOld.y = param1.y;
         txtNew.x = param2.x;
         txtNew.y = param2.y;
      }
   }
}

