package modules.createTeam.view.componet
{
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   import modules.createTeam.model.CreateTeamManager;
   import org.moon.InputText;
   
   public class RoomSet extends BasicView
   {
      
      protected var txtFight:InputText;
      
      protected var txtPassWord:InputText;
      
      public function RoomSet(param1:String)
      {
         super();
         this.moduleName = param1;
         this.initView();
      }
      
      protected function initView() : void
      {
         this.mainPanel = this.addMovieClip("roomSet");
         this.addBtnEventByName("btnSure");
         this.addBtnEventByName("btnCancel");
         txtFight = createText(425,245);
         txtPassWord = createText(425,309);
         txtPassWord.maxChars = 4;
      }
      
      protected function createText(param1:Number, param2:Number) : InputText
      {
         var _loc3_:InputText = new InputText(param1,param2,160,25,"left",18,16777215);
         _loc3_.maxChars = 8;
         _loc3_.restrict = "0-9";
         this.addChild(_loc3_);
         return _loc3_;
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.currentTarget.name;
         if(_loc2_ == "btnSure")
         {
            this.onSure();
         }
         else
         {
            this.removeFromParent();
         }
      }
      
      protected function onSure() : void
      {
         var _loc1_:int = CreateTeamManager.getIns().teamHorseVo.powerMin;
         if(param.fightPower < _loc1_)
         {
            txtFight.value = String(_loc1_);
            this.alert(0,"最低战力不能低于" + _loc1_);
            return;
         }
         this.sendMessage();
      }
      
      protected function sendMessage() : void
      {
         this.newDispatchEvent("event-click",param);
         this.removeFromParent();
      }
      
      public function clearData() : void
      {
         txtPassWord.value = "";
         txtFight.value = "";
      }
      
      public function setData(param1:Object) : void
      {
         txtFight.setOrigin("50000");
         txtPassWord.setOrigin("请输入密码");
         if(param1.fightPower)
         {
            txtFight.value = param1.fightPower;
         }
         if(param1.pwd)
         {
            txtPassWord.value = param1.pwd;
         }
      }
      
      protected function get param() : Object
      {
         var _loc1_:String = txtPassWord.hasEmpty ? "" : txtPassWord.value;
         var _loc2_:String = txtFight.value;
         return {
            "pwd":_loc1_,
            "fightPower":_loc2_
         };
      }
   }
}

