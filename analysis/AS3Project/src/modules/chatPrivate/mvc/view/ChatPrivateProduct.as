package modules.chatPrivate.mvc.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import models.GameData;
   import models.vo.module.FriendVo;
   import modules.basic.BasicView;
   
   public class ChatPrivateProduct
   {
      
      private var _item:ChatPrivateItem;
      
      private var _input:ChatPrivateInput;
      
      private var _output:ChatPrivateOutput;
      
      private var items:Vector.<IChatPrivate>;
      
      private var _friendVo:FriendVo;
      
      public function ChatPrivateProduct()
      {
         super();
         create();
      }
      
      private function create() : void
      {
         var _loc1_:int = 0;
         _item = new ChatPrivateItem();
         _input = new ChatPrivateInput();
         _output = new ChatPrivateOutput();
         _output.x = 355;
         _output.y = 158;
         _input.x = 354;
         _input.y = 419;
         items = new Vector.<IChatPrivate>();
         items.push(_item);
         items.push(_input);
         items.push(_output);
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].setProduct(this);
            _loc1_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = 0;
         _friendVo = new FriendVo();
         _friendVo.name = param1.name;
         _friendVo.uid = param1.uid;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            items[_loc2_].update();
            _loc2_++;
         }
      }
      
      public function get friendVo() : FriendVo
      {
         return _friendVo;
      }
      
      public function dispose() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            BasicView(items[_loc1_]).removeFromParent(true);
            items[_loc1_] = null;
            _loc1_++;
         }
         items.length = 0;
         items = null;
         _item = null;
         _input = null;
         _output = null;
         _friendVo = null;
      }
      
      public function get item() : ChatPrivateItem
      {
         return _item;
      }
      
      public function get input() : ChatPrivateInput
      {
         return _input;
      }
      
      public function get output() : ChatPrivateOutput
      {
         return _output;
      }
      
      public function get sendBtn() : SimpleButton
      {
         return _input.getBtn("btn_send");
      }
      
      public function get inputData() : Object
      {
         return _input.inputData;
      }
      
      public function addToView(param1:Sprite) : void
      {
         param1.addChild(output);
         param1.addChild(input);
         while(item.hasNext())
         {
            output.setData(item.getNext());
         }
         item.removeBtnEvent();
      }
      
      public function removeToView(param1:Sprite) : void
      {
         if(param1.contains(input))
         {
            param1.removeChild(input);
         }
         if(param1.contains(output))
         {
            param1.removeChild(output);
         }
         item.addBtnEvent();
      }
      
      public function setOutPutData(param1:Object) : void
      {
         if(output.parent)
         {
            output.setData(param1);
            if(param1.uid == GameData.uid)
            {
               input.clear();
            }
         }
      }
   }
}

