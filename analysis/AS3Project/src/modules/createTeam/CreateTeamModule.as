package modules.createTeam
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.managers.EveryWeekManager;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.createTeam.model.CreateTeamManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   
   public class CreateTeamModule extends BasicModule
   {
      
      private var propMessage:PropMessage;
      
      private var txtNum:TextField;
      
      public function CreateTeamModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         txtNum = this.createTextField(527,386,32,25,"center",18,16776960);
         this.createProp();
         this.update();
         Unify.showTestVersion(this,16777215,120,495);
      }
      
      private function checkOpen() : void
      {
         this.buttonIsGray(this.getBtn("btnCreate"),false);
         this.buttonIsGray(this.getBtn("btnJoin"),false);
      }
      
      private function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:Array = CreateTeamManager.getIns().helpVo.showItemId.split(";");
         propMessage = this.createPropBodyMessage(333,300,4,4,10);
         var _loc4_:Array = propMessage.array;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            if(_loc3_ < _loc4_.length)
            {
               _loc2_ = _loc4_[_loc3_];
               _loc2_.addPropByItemVo(new ItemVo(_loc1_[_loc3_]));
            }
            _loc3_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function update() : void
      {
         var _loc1_:int = CreateTeamManager.getIns().helpVo.weekRewardNum - EveryWeekManager.getIns().createTeamRewardCount;
         txtNum.text = String(_loc1_);
         this.getBtn("btnAdd").visible = !_loc1_;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

