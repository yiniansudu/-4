package modules.createTeam.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TeamHorseVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class CreateTeamRoomView extends BasicView
   {
      
      protected var txtRoomId:TextField;
      
      protected var btnStartReady:McMoreButton;
      
      protected var roleItems:Array = [];
      
      protected var propMessage:PropMessage;
      
      protected var vo:TeamHorseVo;
      
      protected var roomData:Object;
      
      protected var isLeader:Boolean;
      
      private var selectRole:Sprite;
      
      public function CreateTeamRoomView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RoleItem = null;
         this.moduleName = "createTeam";
         mainPanel = addMovieClip("roomPanel");
         this.createTitleText(158,496,611,"",251,"center",16,16777215,true);
         this.txtRoomId = this.createTextField(649,96,77,23,"center",16,4202758,false);
         this.txtRoomId.text = "1234";
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new RoleItem(this.getMc("role" + (int(_loc2_ + 1))),this,_loc2_);
            _loc1_.newAddEventListener("event-click",onRoleItem);
            roleItems.push(_loc1_);
            _loc2_++;
         }
         propMessage = this.createPropBodyMessage(180,77,4,4,10);
         btnStartReady = this.createMcMoreButton("btnStart");
      }
      
      private function onRoleItem(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc9_:int = 0;
         var _loc4_:RoleItem = null;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         roomData = param1;
         var _loc2_:int = Number(roomData.data.dungeonId);
         vo = Unify.vo(_loc2_,"TeamHorse.xml");
         var _loc3_:Array = vo.showItemId.split(";");
         this.removePropBodyAll(propMessage);
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            propMessage.propBodys[_loc9_].addPropByItemVo(new ItemVo(_loc3_[_loc9_]));
            _loc9_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc7_:Array = vo.subDungeonId.split(";");
         _loc9_ = 0;
         while(_loc9_ < 3)
         {
            _loc4_ = roleItems[_loc9_];
            if(_loc4_.hasMan)
            {
               _loc4_.roleSprite.removeEventListener("mouseDown",onMouseDown);
            }
            _loc4_.setData(vo,roomData);
            _loc4_.setBtnKick(false);
            _loc6_ = String(_loc7_[_loc9_]).split(",");
            if(_loc4_.txtName.text == "")
            {
               _loc4_.txtName.text = ItemVoManager.getIns().getLevelById(_loc6_[0]).name;
            }
            _loc9_++;
         }
         this.txtRoomId.text = param1.roomId;
         var _loc8_:Array = [this.getBtn("btnSet")];
         isLeader = Unify.uidIsMySelf(roomData.players[0].playerId);
         if(isLeader)
         {
            btnStartReady.currentPage = 0;
            Unify.show(_loc8_);
            _loc9_ = 0;
            while(_loc9_ < 3)
            {
               _loc4_ = roleItems[_loc9_];
               if(_loc4_.hasMan)
               {
                  if(_loc4_.isLeader != isLeader)
                  {
                     _loc4_.setBtnKick(true);
                  }
                  _loc4_.roleSprite.addEventListener("mouseDown",onMouseDown);
               }
               _loc9_++;
            }
         }
         else
         {
            _loc5_ = 1;
            _loc9_ = 0;
            while(_loc9_ < roomData.players.length)
            {
               if(Unify.uidIsMySelf(roomData.players[_loc9_].playerId))
               {
                  _loc5_ = int(roomData.players[_loc9_].status);
               }
               _loc9_++;
            }
            btnStartReady.currentPage = _loc5_ + 1;
            Unify.hide(_loc8_);
         }
      }
      
      public function copyRoomId() : void
      {
         Unify.copyString(this.txtRoomId.text);
      }
      
      public function get param() : Object
      {
         return {"roomId":txtRoomId.text};
      }
      
      public function get setRoomData() : Object
      {
         return {
            "fightPower":roomData.fightPower,
            "pwd":roomData.pwd
         };
      }
      
      public function changeRoomSet(param1:Object) : void
      {
         roomData.pwd = param1.pwd;
         roomData.fightPower = param1.fightPower;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(btnStartReady.currentPage == 0)
         {
            this.newDispatchEvent("event-click",{"type":"start"});
         }
         else
         {
            this.newDispatchEvent("event-click",{
               "type":"ready",
               "status":(btnStartReady.currentPage == 1 ? 1 : 0)
            });
         }
      }
      
      public function onMouseDown(param1:MouseEvent) : void
      {
         selectRole = param1.currentTarget as Sprite;
         var _loc2_:Point = selectRole.parent.localToGlobal(new Point(selectRole.x,selectRole.y));
         mainPanel.addChild(selectRole);
         selectRole.x = _loc2_.x;
         selectRole.y = _loc2_.y;
         selectRole.startDrag();
         this.stage.addEventListener("mouseUp",onMouseUp);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:RoleItem = null;
         this.stage.removeEventListener("mouseUp",onMouseUp);
         selectRole.stopDrag();
         var _loc3_:Object = {"aPos":selectRole.name};
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_ = roleItems[_loc4_];
            if(selectRole.hitTestObject(_loc2_.getMainPanel()))
            {
               _loc3_["bPos"] = _loc2_.index;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_ = roleItems[_loc4_];
            if(_loc2_.hasMan && selectRole == _loc2_.roleSprite)
            {
               _loc2_.initRole();
            }
            _loc4_++;
         }
         if(_loc3_.hasOwnProperty("bPos") && _loc3_.aPos != _loc3_.bPos)
         {
            _loc3_["roomId"] = param.roomId;
            this.newDispatchEvent("event-up",_loc3_);
         }
      }
      
      public function updateWeb(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RoleItem = null;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc2_ = roleItems[_loc3_];
            _loc2_.updateWeb(param1);
            _loc3_++;
         }
      }
      
      public function closeRoom() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RoleItem = null;
         this.removeFromParent();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = roleItems[_loc2_];
            _loc1_.closeRoom();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.UserVO;
import models.vo.module.ItemVoManager;
import models.vo.module.TeamHorseVo;
import modules.basic.BasicView;
import modules.createTeam.controller.PingRoomCmd;
import modules.createTeam.view.componet.RoomBattle;
import modules.utils.NumberCom;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import viewers.entitys.man.RoleDisplay;

class RoleItem extends BasicView
{
   
   protected var hard:MovieClip;
   
   protected var web:MovieClip;
   
   protected var postMc:MovieClip;
   
   protected var childIds:Array;
   
   protected var childNames:Array;
   
   protected var childIcons:Array;
   
   protected var select:int = 0;
   
   protected var numLevel:NumberCom = new NumberCom();
   
   protected var numFight:NumberCom = new NumberCom();
   
   protected var roomData:Object;
   
   public var txtName:TextField;
   
   protected var txtNamePlay:TextField;
   
   protected var roleDisplay:RoleDisplay;
   
   protected var btnChange:SimpleButton;
   
   protected var btnKick:SimpleButton;
   
   protected var btnAdd:SimpleButton;
   
   protected var player:Object;
   
   protected var playerPos:Object;
   
   protected var array:Array;
   
   protected var uid:Number;
   
   protected var tipEvent:TipEvent;
   
   protected var roomBattle:RoomBattle;
   
   protected var father:Sprite;
   
   public var index:int = 0;
   
   public var isLeader:Boolean;
   
   public function RoleItem(param1:MovieClip, param2:Sprite, param3:int)
   {
      super();
      this.mainPanel = param1;
      this.father = param2;
      this.index = param3;
      this.moduleName = "createTeam";
      hard = this.getMc("hard");
      web = this.getMc("web");
      postMc = this.getMc("postMc");
      txtName = this.createTextField(36,35,128,23,"center",16,0,false);
      txtNamePlay = this.createTextField(44,248,134,23,"center",18,16777215);
      mainPanel.addChild(txtName);
      mainPanel.addChild(txtNamePlay);
      btnChange = this.getBtn("btnChange");
      btnKick = this.getBtn("btnKick");
      btnAdd = this.getBtn("btnAdd");
      this.addBtnEventByName("btnChange");
      this.addBtnEventByName("btnKick");
      this.addBtnEventByName("btnAdd");
      numLevel.setTextures(getClass("numLevel"));
      numFight.setTextures(getClass("numFight"));
      numLevel.size = 0.8;
      numFight.size = 1;
      numFight.intervel = -2;
      numLevel.isCenter = true;
      mainPanel.addChild(numLevel);
      numLevel.x = 32;
      numLevel.y = 68;
      mainPanel.addChild(numFight);
      numFight.x = 78;
      numFight.y = 286;
      numLevel.number = 99;
      numFight.number = 1234567;
      playerPos = {
         "x":105,
         "y":222
      };
      array = [btnChange,btnKick,postMc,web,numFight,numLevel,txtNamePlay];
      Unify.hide(array);
      tipEvent = new TipEvent(mainPanel);
      tipEvent.addDisplayEvent("tipIcon1",260);
      tipEvent.addDisplayEvent("tipIcon2",261);
      tipEvent.addDisplayEvent("tipIcon3",263 + param3);
      mainPanel["tipIcon1"].alpha = 0;
      mainPanel["tipIcon2"].alpha = 0;
      mainPanel["tipIcon3"].alpha = 0;
      roomBattle = new RoomBattle(this.moduleName);
      roomBattle.newAddEventListener("event-click",onRoomBattle);
   }
   
   public function setData(param1:TeamHorseVo, param2:Object) : void
   {
      var _loc12_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:Object = null;
      var _loc9_:Object = null;
      var _loc5_:String = null;
      var _loc8_:int = 0;
      var _loc10_:Array = null;
      var _loc11_:UserVO = null;
      var _loc7_:String = null;
      childIds = String(param1.subDungeonId.split(";")[index]).split(",");
      childIcons = String(param1.subDungeonIcon.split(";")[index]).split(",");
      childNames = [];
      _loc12_ = 0;
      while(_loc12_ < childIds.length)
      {
         _loc3_ = int(childIds[_loc12_]);
         childNames.push(ItemVoManager.getIns().getLevelById(_loc3_).name);
         _loc12_++;
      }
      var _loc6_:int = int(param1.dungeonColour.split(";")[index]);
      hard.gotoAndStop(_loc6_);
      roomData = param2;
      uid = roomData.seating[index];
      isLeader = false;
      _loc12_ = 0;
      while(_loc12_ < roomData.players.length)
      {
         _loc9_ = roomData.players[_loc12_];
         if(_loc9_.playerId == uid)
         {
            _loc4_ = _loc9_;
            if(_loc12_ == 0)
            {
               isLeader = true;
            }
         }
         _loc12_++;
      }
      if(_loc4_)
      {
         Unify.show(array);
         _loc5_ = roomData.data.teamHorseData.pos[index].cur[0];
         select = childIds.indexOf(_loc5_);
         txtName.text = childNames[select] || "";
         _loc8_ = int(_loc4_.status);
         if(_loc8_ < 2)
         {
            player = _loc4_.player;
            if(isLeader)
            {
               postMc.gotoAndStop(1);
            }
            else
            {
               _loc10_ = [3,2];
               postMc.gotoAndStop(_loc10_[_loc8_]);
            }
            numFight.number = player.p1.atkPoint;
            numLevel.number = player.p1.level;
            _loc11_ = new UserVO();
            _loc11_.children = new UserVO();
            _loc11_.buildFromObject(player.p1);
            createRoleDisplay(_loc11_);
            btnChange.visible = Unify.uidIsMySelf(player.uid);
            _loc7_ = btnChange.visible ? "#FFFF00" : "#FFFFFF";
            txtNamePlay.htmlText = TextManager.setColor(Unify.getSimpleString(player.name,6),_loc7_);
         }
         else
         {
            this.alert(0,"当前状态异常" + _loc8_);
         }
      }
      else
      {
         this.removeRole();
         Unify.hide(array);
      }
      btnAdd.visible = !_loc4_;
   }
   
   private function removeRole() : void
   {
      if(roleDisplay)
      {
         if(mainPanel.contains(roleDisplay.display))
         {
            mainPanel.removeChild(roleDisplay.display);
         }
         roleDisplay.destory();
         roleDisplay = null;
      }
   }
   
   protected function createRoleDisplay(param1:UserVO) : void
   {
      this.removeRole();
      roleDisplay = new RoleDisplay();
      roleDisplay.showRoleId(param1.charID,param1);
      roleDisplay.display.x = playerPos.x;
      roleDisplay.display.y = playerPos.y;
      mainPanel.addChild(roleDisplay.display);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = {
         "type":"",
         "roomId":roomData.roomId
      };
      if(param1.currentTarget == btnKick)
      {
         _loc2_.type = "kick";
         _loc2_["targetPlayerId"] = player.uid;
      }
      else
      {
         if(param1.currentTarget == btnChange)
         {
            father.addChild(roomBattle);
            roomBattle.setData({
               "childIds":childIds,
               "childIcons":childIcons,
               "select":select
            });
            return;
         }
         _loc2_.type = "add";
         _loc2_["pos"] = index;
      }
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   protected function onRoomBattle(param1:MoonEvent) : void
   {
      var _loc2_:Object = {
         "type":"change",
         "childId":param1.data.id,
         "roomId":roomData.roomId
      };
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   public function setBtnKick(param1:Boolean) : void
   {
      btnKick.visible = param1;
   }
   
   public function get hasMan() : Boolean
   {
      return numFight.visible;
   }
   
   public function get roleSprite() : Sprite
   {
      roleDisplay.display.name = String(index);
      roleDisplay.display.mouseEnabled = true;
      return roleDisplay.display;
   }
   
   public function initRole() : void
   {
      if(roleDisplay.display)
      {
         roleDisplay.display.x = playerPos.x;
         roleDisplay.display.y = playerPos.y;
         mainPanel.addChild(roleDisplay.display);
      }
   }
   
   public function updateWeb(param1:Object) : void
   {
      if(uid == param1.uid)
      {
         PingRoomCmd.setWeb(web,param1);
      }
   }
   
   public function closeRoom() : void
   {
      roomBattle.removeFromParent();
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btnChange");
      this.removeBtnEventByName("btnKick");
      super.dispose();
   }
}
