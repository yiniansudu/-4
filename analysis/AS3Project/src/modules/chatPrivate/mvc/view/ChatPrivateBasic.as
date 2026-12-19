package modules.chatPrivate.mvc.view
{
   import modules.basic.BasicView;
   
   public class ChatPrivateBasic extends BasicView implements IChatPrivate
   {
      
      protected var product:ChatPrivateProduct;
      
      public function ChatPrivateBasic()
      {
         super();
      }
      
      public function setProduct(param1:ChatPrivateProduct) : void
      {
         product = param1;
      }
      
      public function setData(param1:Object) : void
      {
      }
      
      public function update() : void
      {
      }
   }
}

