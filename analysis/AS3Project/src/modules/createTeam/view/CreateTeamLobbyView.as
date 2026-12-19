package modules.createTeam.view
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.createTeam.model.CreateTeamManager;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   
   public class CreateTeamLobbyView extends BasicViewNumPage
   {
      
      protected var txtCurr:TextField;
      
      protected var battleIds:Array;
      
      protected var battleId:int;
      
      protected var items:Array = [];
      
      protected var datas:Array = [];
      
      protected var txtTime:TextField;
      
      public function CreateTeamLobbyView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("lobbyPanel");
         super.render();
         txtTime = this.createTextField(773,108,20,20);
         txtTime.visible = false;
         this.createItem();
         battleIds = CreateTeamManager.getIns().helpVo.teamHorseId.split(";");
         this.select(0);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RoomItem = null;
         onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new RoomItem(moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,20,4,218,152);
         Unify.hide(items);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function select(param1:int) : void
      {
         battleId = battleIds[param1];
      }
      
      public function getBattleId() : int
      {
         return battleId;
      }
      
      public function removeRoom(param1:*) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < datas.length)
         {
            _loc2_ = datas[_loc3_];
            if(_loc2_.roomId == param1)
            {
               datas.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
         this.setListData();
      }
      
      protected function setListData() : void
      {
         total = datas.length;
         createNumPageBar(total,528,523);
      }
      
      public function setData(param1:Object) : void
      {
         datas = param1 as Array;
         this.setListData();
         var _loc2_:ITime = TimeFactory.getIns().createTime("createTeam");
         _loc2_.setBackFunction(onTime);
         _loc2_.setTimeStart(3);
      }
      
      protected function onTime(param1:Object) : void
      {
         var _loc3_:SimpleButton = null;
         var _loc2_:Boolean = false;
         if(txtTime)
         {
            _loc3_ = this.getBtn("btnRefresh");
            _loc2_ = param1.value > 0;
            this.buttonIsGray(_loc3_,_loc2_);
            txtTime.text = param1.value;
            txtTime.visible = _loc2_;
         }
      }
      
      public function get canRequest() : Boolean
      {
         return !txtTime.visible;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:RoomItem = null;
         var _loc3_:int = 0;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc2_ = items[_loc4_];
            _loc3_ = getIndex(_loc4_);
            if(_loc3_ < datas.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(datas[_loc3_]);
            }
            _loc4_++;
         }
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.Unify;

class RoomItem extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtFight:TextField;
   
   private var txtMan:TextField;
   
   private var data:Object;
   
   public function RoomItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("lobbyItem");
      txtName = this.createTextField(118,13,117,23,"left",16,16751616);
      txtFight = this.createTextField(118,45,117,23,"left",16,0,false);
      txtMan = this.createTextField(152,80,45,23,"center",16,0,false);
      this.addBtnEventByName("btn_join");
   }
   
   public function setData(param1:Object) : void
   {
      data = param1;
      var _loc2_:Object = data.players[0].player;
      txtName.text = "队长：" + Unify.getSimpleString(_loc2_.name,6);
      txtFight.text = "战力要求：" + data.fightPower;
      txtMan.text = data.players.length + "/3";
      mainPanel["txtLevel"].text = _loc2_.p1.level;
      mainPanel["head"].gotoAndStop(Unify.getRoleType(_loc2_.p1.charID));
      this.getMc("lockIcon").visible = !!data.lock;
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{
         "lock":data.lock,
         "roomId":data.roomId,
         "id":data.data.dungeonId
      });
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_join");
      super.dispose();
   }
}
