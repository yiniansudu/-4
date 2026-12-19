package modules.swordYi.view
{
   import flash.text.TextField;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class AttrItem3 extends AttrItem
   {
      
      protected var btnMore:McMoreButton;
      
      protected var txtActive:TextField;
      
      public function AttrItem3(param1:String, param2:String)
      {
         super(param1,param2);
      }
      
      override protected function renderNext() : void
      {
         btnMore = this.createMcMoreButton("btn");
         txtActive = this.createTitleText(234,2,65,"未激活",0,"center",16,6710886);
         txtActive.visible = false;
         this.removeChild(txtValue);
         txtValue = this.createTextField(45,2,177,20);
      }
      
      override public function setData(param1:Object) : void
      {
         txtActive.visible = false;
         btnMore.buttonmc.visible = true;
         super.setData(param1);
         var _loc2_:Object = this.getAttrData();
         txtValue.text += "（" + _loc2_.value + "）";
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         btnMore.currentPage = 1 - btnMore.currentPage;
         this.newDispatchEvent("event-click",btnMore.currentPage);
      }
      
      public function get isSelect() : Boolean
      {
         return btnMore.currentPage == 1;
      }
      
      public function unSelect() : void
      {
         btnMore.currentPage = 0;
      }
      
      public function setClose(param1:int) : void
      {
         this.unOpen();
         txtActive.visible = true;
         btnMore.buttonmc.visible = false;
         var _loc2_:Object = this.getAttrData();
         txtKey.text = _loc2_.keyName;
         txtValue.text = _loc2_.value;
      }
      
      public function setType(param1:*) : void
      {
         btnMore.currentPage = 0;
         Unify.setMouseEnabled(btnMore.buttonmc,param1 == 1);
         Unify.imageIsGray(btnMore.buttonmc,param1 == 0);
         btnMore.buttonmc.alpha = param1 == 1 ? 1 : 0.5;
      }
   }
}

