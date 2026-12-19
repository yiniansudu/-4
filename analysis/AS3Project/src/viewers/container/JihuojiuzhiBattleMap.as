package viewers.container
{
   import com.ywxgame.models.manager.EventManager;
   import controllers.team2.TeamHorseModelManager;
   import flash.events.Event;
   import modules.ApplicationFacade;
   import viewers.container.teamhorse.LookAtFengYin;
   import viewers.container.teamhorse.StartCountWait;
   import viewers.container.uis.TeamInfoView;
   import viewers.entitys.others.JiuZhi1;
   
   public class JihuojiuzhiBattleMap extends BattleMap
   {
      
      private var lookItem:LookAtFengYin;
      
      private var buildingCount:int;
      
      private var buildingTotal:int = 3;
      
      private var _teamInfo:TeamInfoView;
      
      public function JihuojiuzhiBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         if(this._levInfo && this._levInfo.paramObjc)
         {
            this.buildingTotal = this._levInfo.paramObjc.buildTotal | 3;
         }
         if(!TeamHorseModelManager.getIns().isPlaying)
         {
            _teamInfo = new TeamInfoView();
            tipsprite.addChild(_teamInfo);
         }
         JiuZhi1.CurrJiuZhi = null;
         JiuZhi1.items = [];
         EventManager.on("onActiveBuilding",this.onActiveBuilding);
         EventManager.on("onJiuZhiFail",this.onJiuZhiFail);
         new StartCountWait(this.tipsprite,this._levInfo.paramObjc.startCountDownUI);
      }
      
      private function onJiuZhiFail() : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
      }
      
      override public function destroy() : void
      {
         EventManager.off("onActiveBuilding",this.onActiveBuilding);
         super.destroy();
      }
      
      private function onActiveBuilding() : void
      {
         this.buildingCount++;
         if(this.buildingCount >= this.buildingTotal)
         {
            EventManager.off("onActiveBuilding",this.onActiveBuilding);
            this.win();
         }
      }
      
      private function win() : void
      {
         this.lookItem = new LookAtFengYin();
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         if(!TeamHorseModelManager.getIns().isPlaying)
         {
            if(_levInfo.countDownTime > 0)
            {
               _levInfo.countDownTime -= param1;
               if(_levInfo.countDownTime < 0)
               {
                  _levInfo.countDownTime = 0;
                  ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
               }
            }
         }
         if(this.lookItem)
         {
            this.lookItem.advanceTime(param1);
         }
      }
   }
}

