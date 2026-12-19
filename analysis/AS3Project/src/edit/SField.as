package edit
{
   import com.bit101.components.HBox;
   import com.bit101.components.InputText;
   import com.bit101.components.Label;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.geom.Point;
   import models.GameEvent;
   
   public class SField extends HBox
   {
      
      private var label:String;
      
      private var data:*;
      
      private var t:InputText;
      
      private var field:String;
      
      private var type:String;
      
      public function SField(param1:String, param2:String, param3:*, param4:String, param5:*, param6:DisplayObjectContainer = null, param7:Number = 0, param8:Number = 0)
      {
         var _loc11_:SButton = null;
         _loc11_ = null;
         _loc11_ = null;
         super(param6,param7,param8);
         this.type = param4;
         this.field = param2;
         this.data = param5;
         this.label = param1;
         var _loc10_:Label = new Label(this,0,0,param1);
         _loc10_.width = 160;
         if(param3 is Point)
         {
            param3 = param3.x + "," + param3.y;
         }
         t = new InputText(this,0,0,param3);
         t.width = 100;
         t.addEventListener("change",this.onchange);
         if(param1 == "param")
         {
            _loc11_ = new SButton(this,0,0,"编辑",this.onOpenSkill);
         }
         else if(param2 == "assetLink")
         {
            _loc11_ = new SButton(this,0,0,"手选",this.onOpenAsset);
         }
         else if(param2 == "nextSkillId")
         {
            _loc11_ = new SButton(this,0,0,"查看",this.onOpenNextSkill);
         }
         _loc10_.height = _loc10_.textField.height;
         var _loc9_:Shape = new Shape();
         _loc9_.graphics.beginFill(0,0);
         _loc9_.graphics.drawRect(0,0,44,_loc10_.height);
         _loc9_.graphics.endFill();
         this.addChild(_loc9_);
      }
      
      private function onOpenAsset(param1:*) : void
      {
         this.stage.dispatchEvent(new GameEvent("openSkillAsset",this.data));
      }
      
      private function onOpenSkill(param1:*) : void
      {
         this.stage.dispatchEvent(new Event("openSkillParam"));
      }
      
      private function onOpenNextSkill(param1:*) : void
      {
         this.stage.dispatchEvent(new GameEvent("openNextSkillParam",this.data));
      }
      
      protected function onchange(param1:Event) : void
      {
         var _loc3_:Array = null;
         var _loc2_:* = undefined;
         if(data[this.label] is Point)
         {
            _loc3_ = t.text.split(",");
            data[this.field].x = _loc3_[0];
            data[this.field].y = _loc3_[1];
         }
         else
         {
            _loc2_ = t.text;
            if(this.type == "int")
            {
               data[this.field] = int(_loc2_);
            }
            else if(this.type == "array")
            {
               data[this.field] = t.text.split(",");
            }
            else
            {
               data[this.field] = _loc2_;
            }
         }
         trace("====" + this.label,"" + field,"" + data[this.field]);
         trace("====",JSON.stringify(this.data));
      }
   }
}

