package modules.chatPrivate.mvc.view
{
   import modules.basic.IData;
   
   public interface IChatPrivate extends IData
   {
      
      function update() : void;
      
      function setProduct(param1:ChatPrivateProduct) : void;
   }
}

