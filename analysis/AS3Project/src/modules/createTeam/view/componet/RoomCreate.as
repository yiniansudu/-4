package modules.createTeam.view.componet
{
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   import modules.createTeam.model.CreateTeamManager;
   
   public class RoomCreate extends BasicView
   {
      
      private var ids:Array;
      
      public function RoomCreate(param1:String)
      {
         super();
         this.moduleName = param1;
         this.mainPanel = this.addMovieClip("roomCreate");
         this.addBtnEventByName("btn_close");
         this.addBtnEventByName("btnCreate");
         ids = CreateTeamManager.getIns().helpVo.teamHorseId.split(";");
      }
      
      public function check() : void
      {
         if(ids.length == 1)
         {
            this.select(0);
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.currentTarget.name;
         if(_loc2_ == "btn_close")
         {
            this.removeFromParent();
         }
         else if(_loc2_ == "btnCreate")
         {
            this.select(0);
         }
      }
      
      protected function select(param1:int) : void
      {
         var _loc2_:int = int(ids[param1]);
         this.removeFromParent();
         this.newDispatchEvent("event-click",_loc2_);
      }
   }
}

