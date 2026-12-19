package org.moon.sun
{
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import modules.utils.CreateComponent;
   import org.moon.tree.TreeCellRenderer;
   
   public class McTreeCellRenderer extends TreeCellRenderer
   {
      
      public static var skinData:Dictionary = new Dictionary();
      
      protected var newSkin:MovieClip;
      
      protected var labelMc:MovieClip;
      
      protected var iconMc:MovieClip;
      
      public function McTreeCellRenderer()
      {
         super();
      }
      
      override protected function initUI() : void
      {
         this.bg = new Sprite();
         this.addChild(this.bg);
         this.mouseArea = new Sprite();
         this.icon = new Sprite();
         this.labelTextField = CreateComponent.createTextField(0,0,123,28,"center",18,16777113);
      }
      
      override protected function drawData() : void
      {
         var _loc1_:Sprite = this.icon as Sprite;
         var _loc2_:Graphics = _loc1_.graphics;
         if(this.hasChildNodes)
         {
            _loc2_.beginFill(0,1);
         }
         else
         {
            _loc2_.beginFill(16777215,1);
         }
         _loc2_.drawCircle(0,0,3);
         _loc2_.endFill();
         _loc1_.x = 3;
         _loc1_.y = 8;
         _loc1_.height = 6;
         this.labelTextField.tabEnabled = false;
         this.labelTextField.multiline = false;
         this.labelTextField.selectable = false;
         this.labelTextField.text = this.data.label;
         this.labelTextField.x = _loc1_.x + 3;
         this.labelTextField.y = _loc1_.y - 8;
         this.addChild(this.labelTextField);
         if(this.hasChildNodes)
         {
            labelTextField.text = "";
            newSkin = new skinData[1]() as MovieClip;
            labelMc = new skinData[3]() as MovieClip;
            labelMc.x = (newSkin.width - labelMc.width) / 2;
            labelMc.y = (newSkin.height - labelMc.height) / 2;
            labelMc.gotoAndStop(int(this.data.id));
            this.addChild(labelMc);
         }
         else
         {
            newSkin = new skinData[2]() as MovieClip;
            labelTextField.x = (newSkin.width - labelTextField.width) / 2;
            labelTextField.y = (newSkin.height - labelTextField.height) / 2;
         }
         newSkin.stop();
         this.addChildAt(newSkin,0);
         this.addChild(this.mouseArea);
         this._maskHeight = Math.max(this.labelTextField.height,_loc1_.height);
      }
      
      override protected function setMouseArea(param1:Number, param2:Number) : void
      {
      }
      
      override protected function setMouseOverBg() : void
      {
         newSkin.gotoAndStop(2);
      }
      
      override protected function setMouseOutBg() : void
      {
         newSkin.gotoAndStop(1);
      }
      
      override protected function setSelectedBg() : void
      {
         newSkin.gotoAndStop(3);
      }
      
      public function removeIconMc() : void
      {
         if(iconMc && this.contains(iconMc))
         {
            this.removeChild(iconMc);
         }
      }
      
      public function addIconMc(param1:MovieClip, param2:int = 0, param3:int = 0) : void
      {
         iconMc = param1;
         iconMc.gotoAndStop(1);
         iconMc.x = param2;
         iconMc.y = param3;
         this.addChild(iconMc);
      }
   }
}

