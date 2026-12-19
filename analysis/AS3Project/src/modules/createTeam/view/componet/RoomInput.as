package modules.createTeam.view.componet
{
   import flash.text.TextField;
   import org.moon.InputText;
   
   public class RoomInput extends RoomSet
   {
      
      protected var txtTitle:TextField;
      
      protected var txtInput:InputText;
      
      protected var state:int;
      
      public function RoomInput(param1:String)
      {
         super(param1);
      }
      
      override protected function initView() : void
      {
         this.mainPanel = this.addMovieClip("roomInput");
         this.addBtnEventByName("btnSure");
         this.addBtnEventByName("btnCancel");
         txtTitle = this.createTextField(367,233,203,25,"center",18);
         txtInput = createText(381,279);
      }
      
      public function setTitle(param1:*) : void
      {
         var _loc2_:Array = ["请输入队伍号","请输入密码（纯数字）"];
         var _loc3_:Array = ["输入队伍号     ","输入密码          "];
         txtInput.maxChars = param1 == 0 ? 8 : 4;
         this.state = param1;
         txtTitle.text = _loc2_[param1];
         txtInput.setOrigin(_loc3_[param1]);
      }
      
      override protected function onSure() : void
      {
         var _loc1_:Array = null;
         if(!txtInput.hasEmpty)
         {
            this.sendMessage();
         }
         else
         {
            _loc1_ = ["队伍号不能为空","密码不能为空"];
            this.alert(0,_loc1_[this.state]);
         }
      }
      
      override protected function get param() : Object
      {
         return {
            "id":txtInput.value,
            "state":state
         };
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         txtInput.value = "";
         super.removeFromParent(param1);
      }
   }
}

