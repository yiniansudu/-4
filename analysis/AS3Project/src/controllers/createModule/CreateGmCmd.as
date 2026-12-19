package controllers.createModule
{
   import com.bit101.components.Accordion;
   import com.bit101.components.ComboBox;
   import com.bit101.components.Component;
   import com.bit101.components.HBox;
   import com.bit101.components.HSlider;
   import com.bit101.components.InputText;
   import com.bit101.components.List;
   import com.bit101.components.PushButton;
   import com.bit101.components.ScrollPane;
   import com.bit101.components.Text;
   import com.bit101.components.Window;
   import controllers.UICommnd;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.ManModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.container.TaskCopyViewer;
   import viewers.container.uis.ToolTopBarMediator;
   import viewers.container.uis.ToolTopBarViewer;
   
   public class CreateGmCmd extends UICommnd
   {
      
      private var node:Component;
      
      private var window:Window;
      
      private var accrdion:Accordion;
      
      private var combox:ComboBox;
      
      private var battleId:InputText;
      
      private var txtId:InputText;
      
      private var txtNum:InputText;
      
      private var txtName:InputText;
      
      private var txtGm:Text;
      
      private var array:Array;
      
      private var hSlider:HSlider;
      
      private var hBox:HBox;
      
      private var scrollPane:ScrollPane;
      
      private var list:List;
      
      private var container:DisplayObjectContainer;
      
      private var proxy:RequestProxy;
      
      private var outWindow:Window;
      
      private var notification:INotification;
      
      private var _top:ToolTopBarViewer;
      
      private var txtGmIndex:int;
      
      private var vagues:Array = [];
      
      private var txtParam5:Text;
      
      private var listIndex5:int;
      
      private var combox5:ComboBox;
      
      private var txtCDKey5:InputText;
      
      public function CreateGmCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_GM";
         this.notification = param1;
         createDebugWindow();
      }
      
      private function createDebugWindow() : void
      {
      }
      
      private function pasteHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = String(Unify.copyValue.split("gm1 ")[1]).split(",");
         txtId.text = _loc2_[0];
         txtNum.text = "99";
         combox.selectedIndex = 2;
      }
      
      private function submitHandler(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc6_:String = txtId.text;
         var _loc2_:Number = Number(txtNum.text);
         var _loc5_:String = "";
         var _loc3_:Object = {};
         if(_loc2_ <= 0)
         {
            CreateComponent.createAutoWarnBar("请输入大于0的正数");
            return;
         }
         if(combox.selectedIndex == 0)
         {
            _loc5_ = "scene.gmHandler.addGem";
            _loc3_ = {"value":_loc2_};
         }
         else if(combox.selectedIndex == 1)
         {
            _loc5_ = "scene.gmHandler.addAttribute";
            _loc3_ = {
               "attr":"spirit",
               "num":_loc2_
            };
         }
         else if(combox.selectedIndex == 2)
         {
            _loc4_ = getItemType(_loc6_);
            _loc5_ = "scene.gmHandler.addItem";
            _loc3_ = {
               "itemId":_loc6_,
               "count":_loc2_,
               "itemType":_loc4_
            };
         }
         else if(combox.selectedIndex == 3)
         {
            _loc5_ = "scene.gmHandler.createPet";
            _loc3_ = {"id":_loc6_};
         }
         else if(combox.selectedIndex == 4)
         {
            _loc5_ = "scene.gmHandler.createHorse";
            _loc3_ = {"id":_loc6_};
         }
         else if(combox.selectedIndex == 5)
         {
            _loc5_ = "scene.gmHandler.upgrade";
            _loc3_ = {
               "level":_loc2_ || 1,
               "pNum":_loc6_ || 1
            };
         }
         else if(combox.selectedIndex == 6)
         {
            _loc5_ = "scene.gmHandler.gmSetVipExp";
            _loc3_ = {
               "vipLevel":_loc2_ || 1,
               "isCan":1,
               "vipExp":1111
            };
         }
         else if(combox.selectedIndex == 7)
         {
            _loc5_ = "scene.gmHandler.dropItem";
            if(Number(_loc6_) > 0)
            {
               _loc4_ = "item";
            }
            else
            {
               _loc4_ = getItemType(txtName.text);
            }
            _loc3_ = {
               "itemId":_loc6_,
               "count":_loc2_,
               "itemType":_loc4_
            };
         }
         else if(combox.selectedIndex == 8)
         {
            _loc5_ = "scene.gmHandler.addForferFashion";
            _loc3_ = {"itemId":_loc6_};
         }
         proxy.sendMessage(_loc5_,callBackSucceed,_loc3_);
      }
      
      private function getItemType(param1:String) : String
      {
         var _loc2_:String = "";
         if(param1.substr(0,1) == "1")
         {
            _loc2_ = "item";
         }
         if(param1.substr(0,1) == "2")
         {
            _loc2_ = "equipment";
         }
         if(param1.substr(0,1) == "3")
         {
            _loc2_ = "fashion";
         }
         if(param1.substr(0,1) == "4")
         {
            _loc2_ = "amulet";
         }
         if(param1.substr(0,1) == "5")
         {
            _loc2_ = "title";
         }
         if(param1.substr(0,1) == "6")
         {
            _loc2_ = "feather";
         }
         if(param1.substr(0,1) == "7")
         {
            _loc2_ = "soul";
         }
         if(param1.substr(0,1) == "8")
         {
            _loc2_ = "soulBead";
         }
         if(param1.substr(0,2) == "91")
         {
            _loc2_ = "yipan";
         }
         return _loc2_;
      }
      
      private function callBackSucceed(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         trace(param1);
         if(param1.hasOwnProperty("item"))
         {
            _loc2_ = param1.item;
            _loc2_["count"] = param1.count;
            _loc3_ = {"addItems":[{"item":_loc2_}]};
            facade.sendNotification("CMD_ADD_REMOVE_ITEM",_loc3_);
            proxy.alert(0,"增加成功,立即生效。");
            return;
         }
         proxy.alert(0,"增加成功,需重新读档才生效。");
      }
      
      private function onSelect(param1:Event) : void
      {
         var _loc5_:TaskCopyViewer = null;
         var _loc3_:int = list.selectedIndex;
         var _loc2_:Object = array[_loc3_];
         if(_loc2_.notiName == "toolTop")
         {
            this.openToolTopBar();
         }
         if(_loc2_.notiName == "isDebug")
         {
            throw new Error("测试有安装报错版本的播放器");
         }
         if(_loc2_.notiName == "taskCopy")
         {
            _loc5_ = new TaskCopyViewer();
            GameData.stage.addChild(_loc5_);
            _loc5_.y = 235;
            _loc5_.x = 940 - 200;
            _loc5_.update();
            return;
         }
         if(_loc2_.notiName == "copyToken")
         {
            Unify.copyString(GameData.token);
            return;
         }
         var _loc4_:Object = null;
         var _loc6_:String = null;
         if(_loc2_.hasOwnProperty("data"))
         {
            _loc4_ = _loc2_.data;
         }
         if(_loc2_.hasOwnProperty("type"))
         {
            _loc6_ = _loc2_.type;
         }
         facade.sendNotification(_loc2_.notiName,_loc4_,_loc6_);
         Unify.log("打开模块" + _loc6_,_loc2_.notiName);
      }
      
      private function openToolTopBar() : void
      {
         if(!_top)
         {
            _top = new ToolTopBarViewer();
            facade.registerMediator(new ToolTopBarMediator(_top));
            container.addChild(_top);
            _top.y = 5;
            _top.x = 270;
         }
         else if(_top.parent)
         {
            container.removeChild(_top);
         }
         else
         {
            container.addChild(_top);
         }
      }
      
      private function submitHandler2(param1:MouseEvent) : void
      {
         txtGmIndex = 0;
         this.sendGmMessageArray();
      }
      
      private function sendGmMessageArray() : void
      {
         var _loc1_:Array = txtGm.text.split("\r");
         if(txtGmIndex < _loc1_.length)
         {
            this.sendGmMessage(_loc1_[txtGmIndex++]);
            setTimeout(sendGmMessageArray,1000);
         }
      }
      
      private function sendGmMessage(param1:String) : void
      {
         var _loc6_:Object = null;
         var _loc7_:Array = null;
         var _loc5_:String = null;
         var _loc2_:String = null;
         var _loc4_:Array = null;
         var _loc8_:String = null;
         var _loc3_:String = null;
         param1 = param1.replace(/=/g,":");
         if(param1.indexOf("gm1 test,") >= 0)
         {
            param1 = param1.split("gm1 test,")[1];
         }
         else if(param1.indexOf("gm1 json,") >= 0)
         {
            param1 = param1.split("gm1 json,")[1];
         }
         else if(param1.indexOf("facade,") >= 0)
         {
            param1 = param1.split("facade,")[1];
            _loc6_ = JSON.parse(param1);
            facade.sendNotification(_loc6_.cmd,_loc6_);
            return;
         }
         if(param1.indexOf("{") >= 0)
         {
            _loc7_ = param1.split(",");
            _loc5_ = _loc7_.shift();
            _loc2_ = _loc7_.join(",");
            sendGmMessageByJson(_loc5_,_loc2_);
         }
         else
         {
            _loc4_ = param1.split(",");
            _loc8_ = _loc4_[0];
            _loc3_ = _loc4_[1];
            sendGmMessageByString(_loc8_,_loc3_);
         }
      }
      
      private function openModuel() : void
      {
         array = [];
         array.push({
            "btnName":"哪吒临世",
            "notiName":"CMD_CREATE_MODULE",
            "type":"neZhaNew"
         });
         array.push({
            "btnName":"功能模块开启",
            "notiName":"CMD_CREATE_MODULE",
            "type":"moduleNotice"
         });
         array.push({
            "btnName":"开红包2",
            "notiName":"CMD_CREATE_MODULE",
            "type":"redPacketTwo"
         });
         array.push({
            "btnName":"挑战蟠桃",
            "notiName":"CMD_CREATE_MODULE",
            "type":"panTao"
         });
         array.push({
            "btnName":"登陆15天",
            "notiName":"CMD_CREATE_MODULE",
            "type":"landingReward15"
         });
         array.push({
            "btnName":"夏日冲浪",
            "notiName":"CMD_CREATE_MODULE",
            "type":"summerSurfing"
         });
         array.push({
            "btnName":"坐骑养成",
            "notiName":"CMD_CREATE_MODULE",
            "type":"horseCollect"
         });
         array.push({
            "btnName":"集会所先点联盟",
            "notiName":"CMD_CREATE_UNION_DECORATE"
         });
         array.push({
            "btnName":"老玩家",
            "notiName":"CMD_CREATE_MODULE",
            "type":"oldPlayer",
            "data":0
         });
         array.push({
            "btnName":"地藏冥殿",
            "notiName":"CMD_CREATE_MODULE",
            "type":"magicweaponItemDrop"
         });
         array.push({
            "btnName":"龙舟比赛",
            "notiName":"CMD_CREATE_MODULE",
            "type":"dragonBoat"
         });
         array.push({
            "btnName":"超额惊喜",
            "notiName":"CMD_CREATE_MODULE",
            "type":"rechargeGift"
         });
         array.push({
            "btnName":"宠物采集",
            "notiName":"CMD_CREATE_MODULE",
            "type":"petCollect"
         });
         array.push({
            "btnName":"钓鱼",
            "notiName":"CMD_CREATE_MODULE",
            "type":"fishing"
         });
         array.push({
            "btnName":"空桑谷",
            "notiName":"CMD_CREATE_MODULE",
            "type":"petEquipDrop"
         });
         array.push({
            "btnName":"植树节",
            "notiName":"CMD_CREATE_MODULE",
            "type":"treeDay"
         });
         array.push({
            "btnName":"暗语礼包",
            "notiName":"CMD_CREATE_MODULE",
            "type":"activityAlone",
            "data":"argotReward"
         });
         array.push({
            "btnName":"重阳节",
            "notiName":"CMD_CREATE_MODULE",
            "type":"doubleNinthDay"
         });
         array.push({
            "btnName":"金钢猴子",
            "notiName":"CMD_CREATE_MODULE",
            "type":"activityAlone",
            "data":"fightMonkey"
         });
         array.push({
            "btnName":"幽夜泽",
            "notiName":"CMD_CREATE_MODULE",
            "type":"createTeam"
         });
         array.push({
            "btnName":"周年派对",
            "notiName":"CMD_CREATE_MODULE",
            "type":"activityAlone",
            "data":"fightZn"
         });
         array.push({
            "btnName":"主城Top",
            "notiName":"toolTop"
         });
         array.push({
            "btnName":"联盟",
            "notiName":"CMD_CREATE_UNION",
            "data":0
         });
         array.push({
            "btnName":"聊天",
            "notiName":"CMD_CREATE_CHAT"
         });
         array.push({
            "btnName":"冰川",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":4}
         });
         array.push({
            "btnName":"福禄祷",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"isHuLuShou":true}
         });
         array.push({
            "btnName":"悬赏任务",
            "notiName":"CMD_CREATE_TASK",
            "data":1
         });
         array.push({
            "btnName":"称号系统",
            "notiName":"CMD_CREATE_TITLE"
         });
         array.push({
            "btnName":"螺旋地狱",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":8}
         });
         array.push({
            "btnName":"普通商店",
            "notiName":"CMD_CREATE_SHOP"
         });
         array.push({
            "btnName":"神密商店",
            "notiName":"CMD_CREATE_SHOP",
            "data":101
         });
         array.push({
            "btnName":"地狱商店",
            "notiName":"CMD_CREATE_SHOP",
            "data":1
         });
         array.push({
            "btnName":"竞技商店",
            "notiName":"CMD_CREATE_SHOP",
            "data":2
         });
         array.push({
            "btnName":"联盟商店",
            "notiName":"CMD_CREATE_SHOP",
            "data":3
         });
         array.push({
            "btnName":"活动商店",
            "notiName":"CMD_CREATE_SHOP",
            "data":7
         });
         array.push({
            "btnName":"竟技场",
            "notiName":"CMD_CREATE_ARENA"
         });
         array.push({
            "btnName":"二级密码",
            "notiName":"CMD_SECOND_PASSWORD",
            "type":"set"
         });
         array.push({
            "btnName":"时装重织",
            "notiName":"CMD_CREATE_FA_TRAN"
         });
         array.push({
            "btnName":"仓库",
            "notiName":"CMD_CREATE_WAREHOUSE"
         });
         array.push({
            "btnName":"神兽森林",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":14}
         });
         array.push({
            "btnName":"十滴水",
            "notiName":"CMD_CREATE_TENWATER"
         });
         array.push({
            "btnName":"天气任务",
            "notiName":"CMD_CREATE_TASK",
            "data":2
         });
         array.push({
            "btnName":"守卫虚弥",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":37}
         });
         array.push({
            "btnName":"竞技排名",
            "notiName":"CMD_CREATE_AREAN_RANK"
         });
         array.push({
            "btnName":"采集",
            "notiName":"CMD_CREATE_COLLECT"
         });
         array.push({
            "btnName":"设置",
            "notiName":"CMD_CREATE_SYSTEMSET"
         });
         array.push({
            "btnName":"测试副本",
            "notiName":"CMD_CREATE_TESTCOPY"
         });
         array.push({
            "btnName":"宠物装副本",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":52}
         });
         array.push({
            "btnName":"副本NPC",
            "notiName":"CMD_CREATE_NPCTALK",
            "data":2041
         });
         array.push({
            "btnName":"时光之舟",
            "notiName":"CMD_CREATE_TIME_BOAT"
         });
         array.push({
            "btnName":"噩梦副本",
            "notiName":"CMD_CREATE_HARD_COPY",
            "data":300
         });
         array.push({
            "btnName":"格子4399",
            "notiName":"CMD_CREATE_MAZE_TWO"
         });
         array.push({
            "btnName":"礼包商店",
            "notiName":"CMD_CREATE_MALL",
            "data":1
         });
         array.push({
            "btnName":"灭火游戏",
            "notiName":"CMD_CREATE_WHAC_A_MOLE"
         });
         array.push({
            "btnName":"答题系统",
            "notiName":"CMD_CREATE_QUESTION"
         });
         array.push({
            "btnName":"宠物PK",
            "notiName":"CMD_CREATE_PET_PK"
         });
         array.push({
            "btnName":"组队",
            "notiName":"cmdShowTeam"
         });
         array.push({
            "btnName":"宠物培训",
            "notiName":"CMD_CREATE_PET_NPC_TRAIN",
            "data":2102
         });
         array.push({
            "btnName":"私聊",
            "notiName":"CMD_CREATE_CHAT_PRIVATE"
         });
         array.push({
            "btnName":"锁云阁",
            "notiName":"CMD_CREATE_LOCK_CLOUD"
         });
         array.push({
            "btnName":"红包NPC",
            "notiName":"CMD_CREATE_NPCTALK",
            "data":2051
         });
         array.push({
            "btnName":"宝石NPC",
            "notiName":"CMD_CREATE_NPCTALK",
            "data":2082
         });
         array.push({
            "btnName":"充值活动",
            "notiName":"CMD_CREATE_RECHARGE",
            "data":5
         });
         array.push({
            "btnName":"元宵",
            "notiName":"CMD_CREATE_MODULE",
            "type":"yuanXiao"
         });
         array.push({
            "btnName":"2017签到",
            "notiName":"CMD_CREATE_NEW_YEAR_SIGN"
         });
         array.push({
            "btnName":"年兽",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":217}
         });
         array.push({
            "btnName":"七夕",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":159}
         });
         array.push({
            "btnName":"挑战刑天",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":101}
         });
         array.push({
            "btnName":"新开模块",
            "notiName":"CMD_CREATE_MODULE",
            "type":"petPk"
         });
         array.push({
            "btnName":"断开服务",
            "notiName":"cmdCloseServer"
         });
         array.push({
            "btnName":"中秋",
            "notiName":"CMD_CREATE_MIDAUTUMN"
         });
         array.push({
            "btnName":"广寒宫",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":171}
         });
         array.push({
            "btnName":"圣诞节",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":67}
         });
         array.push({
            "btnName":"主题挑战",
            "notiName":"CMD_CREATE_THEME"
         });
         array.push({
            "btnName":"炼体",
            "notiName":"CMD_CREATE_BODYSTRONG"
         });
         array.push({
            "btnName":"神剑",
            "notiName":"CMD_CREATE_SWORD"
         });
         array.push({
            "btnName":"日常送时装",
            "notiName":"CMD_CREATE_MODULE",
            "type":"dailyTask"
         });
         array.push({
            "btnName":"开学礼包",
            "notiName":"CMD_CREATE_MODULE",
            "type":"giftBag",
            "data":"openSchool"
         });
         array.push({
            "btnName":"十周年",
            "notiName":"CMD_CREATE_MODULE",
            "type":"giftBag",
            "data":"zmYear10"
         });
         array.push({
            "btnName":"航海",
            "notiName":"CMD_CREATE_MODULE",
            "type":"sailing"
         });
         array.push({
            "btnName":"职业排名",
            "notiName":"CMD_CREATE_MODULE",
            "type":"jobRank"
         });
         array.push({
            "btnName":"感恩奖励",
            "notiName":"CMD_CREATE_MODULE",
            "type":"loginReward",
            "data":"thank_day"
         });
         array.push({
            "btnName":"罗汉堂",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":53}
         });
         array.push({
            "btnName":"凶兽入侵",
            "notiName":"CMD_CREATE_ACTIVITY",
            "data":{"activityId":560}
         });
         array.push({
            "btnName":"衣柜",
            "notiName":"CMD_CREATE_MODULE",
            "type":"wardRobe"
         });
         array.push({
            "btnName":"挑战GM",
            "notiName":"CMD_CREATE_MODULE",
            "type":"activityAlone",
            "data":"fightGm"
         });
         array.push({
            "btnName":"秋分大礼包",
            "notiName":"CMD_CREATE_MODULE",
            "type":"activityAlone",
            "data":"autumnGift"
         });
         array.push({
            "btnName":"中秋做糕点",
            "notiName":"CMD_CREATE_MODULE",
            "type":"midAutumnMc"
         });
         array.push({
            "btnName":"双11喂狗粮",
            "notiName":"CMD_CREATE_MODULE",
            "type":"double11"
         });
         array.push({
            "btnName":"感恩礼包",
            "notiName":"CMD_CREATE_MODULE",
            "type":"loginReward",
            "data":"thank_day_2"
         });
         array.push({
            "btnName":"开红包",
            "notiName":"CMD_CREATE_MODULE",
            "type":"redPacket"
         });
         array.push({
            "btnName":"踏青/沙滩",
            "notiName":"CMD_CREATE_MODULE",
            "type":"cloudLadder"
         });
         array.push({
            "btnName":"魂器",
            "notiName":"CMD_CREATE_MODULE",
            "type":"soulMap"
         });
         array.push({
            "btnName":"疯玩暑假",
            "notiName":"CMD_CREATE_MODULE",
            "type":"integralActivity"
         });
         array.push({
            "btnName":"批量处理",
            "notiName":"CMD_CREATE_MODULE",
            "type":"batch",
            "data":1
         });
         array.push({
            "btnName":"vip2",
            "notiName":"CMD_CREATE_MODULE",
            "type":"vip2",
            "data":1
         });
         array.push({
            "btnName":"mail",
            "notiName":"CMD_CREATE_MODULE",
            "type":"mail"
         });
         array.push({
            "btnName":"迷宫",
            "notiName":"CMD_CREATE_MODULE",
            "type":"maze"
         });
         array.push({
            "btnName":"联盟组队",
            "notiName":"cmdShowTeam",
            "type":"team"
         });
         array.push({
            "btnName":"是否报错版本",
            "notiName":"isDebug"
         });
         array.push({
            "btnName":"任务导航",
            "notiName":"taskCopy"
         });
         array.push({
            "btnName":"等级礼包",
            "notiName":"CMD_CREATE_MODULE",
            "type":"levelBag"
         });
         array.push({
            "btnName":"暑假签到",
            "notiName":"CMD_CREATE_SIGNIN"
         });
         array.push({
            "btnName":"百万灵魂",
            "notiName":"CMD_CREATE_MILLION"
         });
         array.push({
            "btnName":"小周年庆",
            "notiName":"CMD_CREATE_MODULE",
            "type":"activityAlone",
            "data":"yearMin"
         });
         array.push({
            "btnName":"复制token",
            "notiName":"copyToken"
         });
         array.push({
            "btnName":"地藏之愿",
            "notiName":"CMD_CREATE_MODULE",
            "type":"diZangZhiYuan"
         });
         array.push({
            "btnName":"走数字格",
            "notiName":"CMD_CREATE_MODULE",
            "type":"walkNumber"
         });
         array.push({
            "btnName":"提升图鉴",
            "notiName":"CMD_CREATE_MODULE",
            "type":"tiShenTuJian"
         });
      }
      
      private function openPetHorse(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:String = param1.target.name;
         if(_loc3_ == "fb" || _loc3_ == "sz")
         {
            if(_loc3_ == "fb")
            {
               _loc2_ = ItemVoManager.getIns().magicweaponVos;
            }
            else
            {
               _loc2_ = ItemVoManager.getIns().fashionVos;
            }
         }
         else
         {
            _loc2_ = ManModelManager.getIns().getConfigs(_loc3_);
         }
         openWindow(_loc2_,_loc3_);
      }
      
      private function openWindow(param1:*, param2:String) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:PushButton = null;
         outWindow.x = 100;
         outWindow.y = 100;
         container.addChild(outWindow);
         scrollPane.content.removeChildren();
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = param1[_loc6_];
            _loc4_ = new PushButton(scrollPane,0,0,_loc3_.name,onSelectMan);
            _loc4_.name = param2 + "," + _loc3_.id;
            if(_loc3_.hasOwnProperty("roleConditions"))
            {
               _loc4_.label += _loc3_.roleConditions;
            }
            _loc4_.setSize(80,20);
            _loc5_.push(_loc4_);
            _loc6_++;
         }
         Unify.displayRank(_loc5_,6);
         scrollPane.draw();
      }
      
      private function onSelectMan(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:Array = param1.target.name.split(",");
         txtId.text = _loc2_[1];
         txtNum.text = "1";
         if(_loc2_[0] != "-1")
         {
            _loc3_ = _loc2_[0];
            if(_loc3_ == "fb" || _loc3_ == "sz")
            {
               combox.selectedIndex = 2;
            }
            else
            {
               combox.selectedIndex = _loc3_ == "pet" ? 3 : 4;
            }
         }
         else
         {
            combox.selectedIndex = 2;
         }
         onCloseOutWindow(null);
      }
      
      private function onCloseOutWindow(param1:Event) : void
      {
         container.removeChild(outWindow);
      }
      
      private function checkIdByName(param1:MouseEvent) : void
      {
         var vo:Object;
         var arr:*;
         var e:MouseEvent = param1;
         var setId:* = function():void
         {
            txtId.text = vo.id;
            txtNum.text = "1";
            combox.selectedIndex = 2;
         };
         vagues = [];
         var name:String = txtName.text;
         if(name == "")
         {
            proxy.alert(0,"未输入");
            return;
         }
         arr = ItemVoManager.getIns().propVos;
         vo = getVoByName(name,arr);
         if(vo)
         {
            setId();
            return;
         }
         arr = ItemVoManager.getIns().equipmentVos;
         vo = getVoByName(name,arr);
         if(vo)
         {
            setId();
            return;
         }
         arr = ItemVoManager.getIns().fashionVos;
         vo = getVoByName(name,arr);
         if(vo)
         {
            setId();
            return;
         }
         arr = ItemVoManager.getIns().magicweaponVos;
         vo = getVoByName(name,arr);
         if(vo)
         {
            setId();
            return;
         }
         arr = Unify.vos("Soul.xml");
         vo = getVoByName(name,arr);
         if(vo)
         {
            setId();
            return;
         }
         arr = Unify.vos("SoulBead.xml");
         vo = getVoByName(name,arr);
         if(vo)
         {
            setId();
            return;
         }
         if(vagues.length == 0)
         {
            proxy.alert(0,"找不到此物品");
         }
         else
         {
            openWindow(vagues,"-1");
         }
      }
      
      private function getVoByName(param1:*, param2:*) : Object
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc3_ = param2[_loc4_];
            if(String(_loc3_.name).indexOf(param1) >= 0)
            {
               vagues.push(_loc3_);
            }
            if(_loc3_.name == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      private function createWindow5() : void
      {
         accrdion.addWindow("*其它常用GM命令*");
         window = accrdion.getWindowAt(2);
         var _loc1_:Array = ["发送邮件","一键变强","通关所有副本","通关指定副本","添加sceneBUFF","悬赏任务刷新","打开活动","进入副本","每周重置","完成任务","时光之舟重置","转联盟","重置每日任务","删除物品","开F12看装备","facade","代码测试","增加货币","法宝强运值","疯玩暑假积分","易盘进度值","衣柜激活皮肤"];
         combox5 = new ComboBox(window,0,0,"先选择GM命令");
         combox5.addEventListener("select",selectHandler5);
         combox5.setSize(140,18);
         for each(var _loc2_ in _loc1_)
         {
            combox5.addItem(_loc2_);
         }
         txtParam5 = new Text(window,0,25);
         txtParam5.setSize(150,120);
         new PushButton(window,20,150,"提交",submitHandler5);
      }
      
      private function selectHandler5(param1:Event) : void
      {
         listIndex5 = combox5.selectedIndex;
         txtParam5.text = "";
         var _loc2_:String = String(this.getLocalData("txtParam5" + listIndex5));
         switch(listIndex5)
         {
            case 0:
               txtParam5.text = "{\"target\":\"1001\",\"title\":\"测试\",\"content\":\"测试\",\"subType\":\"172300001\",\"count\":\"1\"}";
               break;
            case 3:
               txtParam5.text = "dungeonId:1";
               break;
            case 4:
               txtParam5.text = "buffId:20017-timeNum:60";
               break;
            case 5:
               txtParam5.text = "isRefresh:2";
               break;
            case 6:
               txtParam5.text = "shop,10";
               break;
            case 7:
               txtParam5.text = _loc2_ = _loc2_;
               break;
            case 9:
               txtParam5.text = "taskId:20019";
               break;
            case 11:
               txtParam5.text = "changeId:0000";
               break;
            case 13:
               txtParam5.text = "{\"itemId\":\"xxxxx\",\"itemType\":\"fashion\"}";
               break;
            case 14:
               txtParam5.text = "eId:0000";
               break;
            case 15:
               txtParam5.text = "";
               break;
            case 17:
               txtParam5.text = "{\"xinYuanBi\":1000}";
               break;
            case 18:
               txtParam5.text = "{\"value\":100}";
               break;
            case 19:
               txtParam5.text = "{\"type\":1,\"value\":100}";
               break;
            case 20:
               txtParam5.text = "{\"equipEntityId\":\"qIjP-QVqq\",\"sub\":1000,\"part\":2}";
               break;
            case 21:
               txtParam5.text = "{\"fashionId\":\"xxxxx\"}";
         }
      }
      
      private function submitHandler5(param1:MouseEvent) : void
      {
         var _loc4_:Array;
         var _loc2_:String;
         var _loc3_:String = this.txtParam5.text;
         if(_loc3_.indexOf("scene.") >= 0)
         {
            Unify.alert(0,"请在  增加完整GM命令 中使用");
            return;
         }
         _loc4_ = ["scene.gmHandler.createSystemMail","scene.gmHandler.treeNewBee","scene.gmHandler.completeAllCopy","scene.gmHandler.completeCopy","scene.gmHandler.addBuff","scene.taskHandler.lookupWantedTask","","","scene.gmHandler.resetEveryWeek","scene.gmHandler.completeTask","scene.playerThirdHandler.setReturnTimeInfo","scene.leagueHandler.changeLeagueLeader","scene.gmHandler.resetDailyTasks","scene.gmHandler.dropItem","","","在里FB里面写测试代码","scene.gmHandler.setTypeCoin","scene.gmHandler.setAmuletLucky","scene.gmHandler.resetIntegral","scene.gmHandler.dropYipanExp","scene.gmHandler.activeWardRobe"];
         _loc2_ = _loc4_[listIndex5];
         switch(listIndex5 - 6)
         {
            case 0:
               openModule(_loc3_);
               break;
            case 1:
               facade.sendNotification("cmdCreateBattle",Number(_loc3_));
               break;
            case 8:
               openF12Look(_loc3_);
               break;
            case 9:
               sendFacade(_loc3_);
               break;
            case 10:
               tryCode();
               break;
            default:
               try
               {
                  JSON.parse(_loc3_);
                  sendGmMessageByJson(_loc2_,_loc3_);
               }
               catch(e:*)
               {
                  sendGmMessageByString(_loc2_,_loc3_);
               }
         }
         this.setLocalData("txtParam5" + listIndex5,_loc3_);
      }
      
      private function sendFacade(param1:String) : void
      {
         var _loc2_:Object = JSON.parse(param1);
         facade.sendNotification(_loc2_.notice,_loc2_.body,_loc2_.type);
      }
      
      private function tryCode() : void
      {
         facade.sendNotification("CMD_CREATE_TASK");
         facade.sendNotification("CMD_CREATE_TASK");
      }
      
      private function openModule(param1:String) : void
      {
         var _loc2_:Array = param1.split(",");
         if(_loc2_[0] == "shop")
         {
            proxy.sendNotification("CMD_CREATE_SHOP",_loc2_[1]);
         }
         else
         {
            proxy.openModule(_loc2_[0],_loc2_[1]);
         }
      }
      
      private function openF12Look(param1:String) : void
      {
         var _loc2_:String = param1.split(":")[1];
         var _loc3_:ItemVo = Unify.currPlayer.equipsBag.hasItemByEntityId(_loc2_);
         if(!_loc3_)
         {
            _loc3_ = Unify.currPlayer.soulBag.hasItemByEntityId(_loc2_);
         }
         Unify.log("------查看装备的原始属性--------");
         if(_loc3_)
         {
            Unify.log(_loc3_.orgData);
         }
         else
         {
            Unify.log("背包中未找到，查看一下是否脱下装备后再查");
         }
      }
      
      private function sendGmMessageByJson(param1:String, param2:String) : Boolean
      {
         var _loc6_:Boolean;
         var _loc3_:Object = null;
         try
         {
            _loc3_ = JSON.parse(param2);
            proxy.sendMessage(param1,callBackSucceed,_loc3_);
            return true;
         }
         catch(e:*)
         {
            Unify.alert(0,"格式不对");
            _loc6_ = false;
         }
         return _loc6_;
      }
      
      private function sendGmMessageByString(param1:String, param2:String) : void
      {
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:Object = {};
         if(param2)
         {
            _loc5_ = param2.split("-");
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc3_ = String(_loc5_[_loc6_]).split(":");
               if(_loc3_[0] == "array")
               {
                  _loc4_[_loc3_[0]] = String(_loc3_[1]).split(";");
               }
               else if(Number(_loc3_[1]) > 0)
               {
                  _loc4_[_loc3_[0]] = Number(_loc3_[1]);
               }
               else
               {
                  _loc4_[_loc3_[0]] = _loc3_[1];
               }
               _loc6_++;
            }
         }
         proxy.sendMessage(param1,callBackSucceed,_loc4_);
      }
      
      private function setLocalData(param1:String, param2:Object) : void
      {
         Unify.setLocalData(param1,param2);
      }
      
      private function getLocalData(param1:String) : Object
      {
         return Unify.getLocalData(param1);
      }
   }
}

