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
         var _loc10_:int = 0;
         var _loc3_:SimpleButton = null;
         var _loc9_:Number = GameData.time;
         var _loc8_:Array = CreateTeamManager.getIns().helpVo.week.split(";");
         var _loc7_:String = DateModelManager.getIns().getFullDatetime(_loc9_,"/").split(" ")[0];
         var _loc4_:String = _loc7_ + "-" + CreateTeamManager.getIns().helpVo.openTime;
         var _loc1_:String = _loc7_ + "-" + CreateTeamManager.getIns().helpVo.closeTime;
         var _loc12_:String = String(new Date(_loc9_).getDay());
         var _loc6_:Boolean = _loc8_.indexOf(_loc12_) >= 0;
         var _loc2_:Boolean = DateModelManager.getIns().isTimeWithin(_loc4_,_loc1_);
         var _loc11_:Boolean = _loc6_ && _loc2_;
         var _loc5_:Array = ["btnCreate","btnJoin"];
         _loc10_ = 0;
         while(_loc10_ < _loc5_.length)
         {
            _loc3_ = this.getBtn(_loc5_[_loc10_]);
            this.buttonIsGray(_loc3_,!_loc11_);
            _loc10_++;
         }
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

