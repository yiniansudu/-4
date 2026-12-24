package viewers.container.uis
{
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import com.greensock.easing.Back;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.BattleModelManager;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.vo.ToolTopIconVo;
   import models.vo.module.ItemVoManager;
   import modules.systemset.model.SystemVo;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabButton;
   import viewers.component.ViewerBasic;
   
   public class ToolTopBarViewer extends ViewerBasic
   {
      
      public static const BTN_UNION:String = "btn_lm";
      
      public static const BTN_ICE:String = "btn_bmbc";
      
      public static const BTN_HLS:String = "btn_hls";
      
      public static const BTN_LXDY:String = "btn_lxdy";
      
      public static const BTN_SMSD:String = "btn_smsd";
      
      public static const BTN_JJC:String = "btn_jjc";
      
      public static const BTN_SSSL:String = "btn_sssl";
      
      public static const BTN_SJ:String = "btn_sj";
      
      public static const BTN_MG:String = "btn_mg";
      
      public static const BTN_CZLB:String = "btn_czlb";
      
      public static const BTN_TQ:String = "btn_tq";
      
      public static const BTN_QXQQ:String = "btn_qxqq";
      
      public static const BTN_HHXB:String = "btn_hhxb";
      
      public static const BTN_ZQBB:String = "btn_zqbb";
      
      public static const BTN_GHG:String = "btn_ghg";
      
      public static const BTN_ZQSD:String = "btn_zqsd";
      
      public static const BTN_SWXMS:String = "btn_swxms";
      
      public static const BTN_CJ:String = "btn_cj";
      
      public static const BTN_WSJSD:String = "btn_wsjsd";
      
      public static const BTN_WSJFK:String = "btn_fkwsj";
      
      public static const BTN_LHT:String = "btn_lht";
      
      public static const BTN_TJLM:String = "btn_tjlm";
      
      public static const BTN_RNSDJ:String = "btn_rnsdj";
      
      public static const BTN_2016:String = "btn_2016";
      
      public static const BTN_XCBN:String = "btn_xcbn";
      
      public static const BTN_SGZC:String = "btn_sgzc";
      
      public static const BTN_DCDH:String = "btn_dcdh";
      
      public static const BTN_XMTS:String = "btn_xmts";
      
      public static const BTN_HDSD:String = "btn_hdsd";
      
      public static const BTN_SCDMX:String = "btn_scdmx";
      
      public static const BTN_SLZ:String = "btn_slz";
      
      public static const BTN_JSJ:String = "btn_jsj";
      
      public static const BTN_XSWJ:String = "btn_xswj";
      
      public static const BTN_SC:String = "btn_sc";
      
      public static const BTN_NSPK:String = "btn_nspk";
      
      public static const BTN_NSSD:String = "btn_nssd";
      
      public static const BTN_XSRQ:String = "btn_xsrq";
      
      public static const BTN_ZTTZ:String = "btn_zttz";
      
      public static const BTN_ARROW:String = "btn_arrow";
      
      public static const BTN_TOGETHER:String = "together";
      
      private var _mc1:MovieClip;
      
      private var lightDic:Dictionary = new Dictionary();
      
      public var mcTqBtn:McMoreButton;
      
      public var showPlayerBtn:McTabButton;
      
      public var arrowBtn:McTabButton;
      
      public var btnnames:Array = [];
      
      public var topBtnnames:Array = [];
      
      public var bottomBtnnames:Array = [];
      
      public var containerBtnnames:Array = [];
      
      public var bottomData:Object = {};
      
      private var showTimes:Vector.<ShowTime> = new Vector.<ShowTime>();
      
      private var lights:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var isClockArrow:Boolean;
      
      private var fightDaily:SecondLevelMenu;
      
      private var btnMore:McMoreButton;

      // Only the offline Xumi toolbar uses these groups. Keep all original unlock gates.
      private static const UNAVAILABLE:Array = [
         "btn_lm","btn_tjlm","btn_sgzc","btn_slz","btn_xcbn","yuanXiao","redPacketTwo",
         "yearMin","redPacket","doubleNinthDay","petCollect","horseCollect","fishingPlay","fishing","mail"
      ];
      private static const PINNED:Array = ["btn_sj","btn_tq","btn_sc","btn_czlb","btn_xswj","together"];
      private static const GROUPS:Array = [
         [], ["btn_mg","btn_xmts","btn_jsj","btn_nspk","fightGm","fightZn","fightMonkey","cloudLadder","diZangZhiYuan","btn_sssl","soulMap"],
         ["btn_qxqq","midAutumnMc","btn_ghg","btn_fkwsj","panTao","treeDay","summerSurfing","btn_rnsdj","btn_hhxb"],
         ["btn_smsd","btn_zqsd","btn_wsjsd","btn_nssd"]
      ];
      private static const LABELS:Array = ["收起","挑战","节庆","商店","福利"];
      private var townTabs:Array = [];
      private var selected:int = 0;
      private var categories:Array;

      private function filterTownButtons() : void
      {
         categories = null;
         if(!BattleModelManager.getIns().levelInfo || BattleModelManager.getIns().levelInfo.id != 1004)
         {
            selected = 0;
            return;
         }
         var available:Array = topBtnnames.concat(bottomBtnnames);
         topBtnnames = [];
         categories = [[],[],[],[],[]];
         for each(var key:String in PINNED)
         {
            if(available.indexOf(key) >= 0 && (key != "together" || containerBtnnames.length))
               topBtnnames.push(key);
         }
         for each(var entry:String in available)
         {
            if(PINNED.indexOf(entry) >= 0 || UNAVAILABLE.indexOf(entry) >= 0) continue;
            var group:int = 1;
            while(group < GROUPS.length && GROUPS[group].indexOf(entry) < 0) group++;
            categories[group].push(entry);
         }
         if(!categories[selected].length) selected = 0;
         bottomBtnnames = categories[selected];
      }

      private function drawTownTabs() : void
      {
         if(!categories) return;
         var position:int = 0;
         for(var i:int = 0; i < LABELS.length; i++)
         {
            if(i && !categories[i].length) continue;
            var tab:Sprite = townTabs[i];
            if(!tab)
            {
               tab = new Sprite();
               townTabs[i] = tab;
               tab.name = "townTab" + i;
               tab.mouseChildren = false;
               tab.buttonMode = true;
               tab.addEventListener(MouseEvent.CLICK,selectTownGroup);
               var label:TextField = new TextField();
               label.defaultTextFormat = new TextFormat("Microsoft YaHei",14,0xffedb4,true,null,null,null,null,"center");
               label.width = 80;
               label.height = 25;
               label.selectable = false;
               label.text = LABELS[i];
               tab.addChild(label);
               _mc1.addChild(tab);
            }
            tab.x = 1 + 84 * position++;
            tab.y = 72;
            tab.graphics.clear();
            tab.graphics.lineStyle(1,0xf6c76c);
            tab.graphics.beginFill(selected == i ? 0xa44318 : 0x35211b,0.96);
            tab.graphics.drawRoundRect(0,0,80,25,10);
            tab.graphics.endFill();
            tab.visible = true;
         }
      }

      private function selectTownGroup(event:MouseEvent) : void
      {
         var index:int = townTabs.indexOf(event.currentTarget);
         selected = index == selected ? 0 : index;
         updatebtn();
      }
      
      public function ToolTopBarViewer()
      {
         super();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         fightDaily = new SecondLevelMenu("toolTop");
         var _loc1_:Class = _ass.getClass("toolTop","toolTop");
         _mc1 = new _loc1_();
         addChild(_mc1);
         btnnames.push("btn_sj","btn_hls","btn_czlb","btn_tq","btn_lht","btn_sgzc","btn_scdmx","btn_sc","together","mail");
         if(CommonConfig.hasSocial == 1)
         {
            btnnames.push("btn_xswj");
         }
         mcTqBtn = new McMoreButton();
         mcTqBtn.buttonmc = _mc1["btn_tq"];
         mcTqBtn.addEvent();
         mcTqBtn.isButtonModel = true;
         showPlayerBtn = new McTabButton();
         showPlayerBtn.buttonmc = _mc1["btn_xswj"];
         showPlayerBtn.addEvent();
         showPlayerBtn.isButtonModel = true;
         arrowBtn = new McTabButton();
         arrowBtn.buttonmc = _mc1["btn_arrow"];
         arrowBtn.addEvent();
         arrowBtn.newAddEventListener("event-down",onArrow);
         arrowBtn.isButtonModel = true;
         _mc1.setChildIndex(arrowBtn.buttonmc,_mc1.numChildren - 1);
         _loc1_ = _ass.getClass("toolTop","toolTopOpenClose");
         var _loc2_:MovieClip = new _loc1_();
         addChild(_loc2_);
         _loc2_.x = -10;
         _loc2_.y = -5;
         btnMore = new McMoreButton();
         btnMore.buttonmc = _loc2_;
         btnMore.addEvent();
         btnMore.isButtonModel = true;
         btnMore.newAddEventListener("event-down",onMoonHandler);
         updatebtn();
      }
      
      private function onMoonHandler(param1:MoonEvent) : void
      {
         btnMore.currentPage = 1 - btnMore.currentPage;
         var _loc2_:Number = btnMore.currentPage;
         TweenMax.to(_mc1,0.5,{
            "y":_loc2_ * -300,
            "ease":Back.easeInOut
         });
      }
      
      private function onArrow(param1:MoonEvent) : void
      {
         trace(arrowBtn.currentPage);
         isClockArrow = true;
         var _loc2_:SystemVo = GameData.systemData.readSo();
         _loc2_.setToolTopVisible();
         GameData.systemData.writeSo(_loc2_);
         showBottomBtn();
      }
      
      public function setShowPlayerBtn(param1:int) : void
      {
         showPlayerBtn.setCurrentFame(param1 * 3);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return _mc1[param1] as SimpleButton;
      }
      
      public function getMc(param1:String) : MovieClip
      {
         return _mc1[param1] as MovieClip;
      }
      
      public function get topTool() : MovieClip
      {
         return _mc1;
      }
      
      public function hasBtn(param1:*) : Boolean
      {
         return btnnames.indexOf(param1) >= 0;
      }
      
      public function addRemoveBtn(param1:String, param2:String = "add") : void
      {
         var _loc3_:int = btnnames.indexOf(param1);
         if(param2 == "add")
         {
            if(_loc3_ == -1)
            {
               btnnames.push(param1);
            }
         }
         else if(_loc3_ >= 0)
         {
            btnnames.splice(_loc3_,1);
         }
      }
      
      public function pushBtn(param1:String) : void
      {
         var _loc2_:int = btnnames.indexOf(param1);
         if(_loc2_ == -1)
         {
            btnnames.push(param1);
         }
         updatebtn();
      }
      
      public function unshiftBtn(param1:String) : void
      {
         var _loc2_:int = btnnames.indexOf(param1);
         if(_loc2_ == -1)
         {
            btnnames.unshift(param1);
         }
         updatebtn();
      }
      
      public function removeBtn(param1:String) : void
      {
         var _loc2_:int = btnnames.indexOf(param1);
         if(_loc2_ >= 0)
         {
            btnnames.splice(_loc2_,1);
         }
         updatebtn();
      }
      
      public function addTimeShow(param1:String) : void
      {
         var _loc4_:int = 0;
         var _loc2_:DisplayObject = null;
         var _loc3_:ShowTime = null;
         _loc4_ = 0;
         while(_loc4_ < _mc1.numChildren)
         {
            _loc2_ = _mc1.getChildAt(_loc4_);
            if(_loc2_.name == param1)
            {
               if(_mc1.getChildByName("txt" + param1) == null)
               {
                  _loc3_ = new ShowTime();
                  _loc3_.name = "txt" + param1;
                  _mc1.addChild(_loc3_);
                  if(param1 == "btn_2016")
                  {
                     _loc3_.setType(3);
                  }
                  showTimes.push(_loc3_);
               }
               break;
            }
            _loc4_++;
         }
         updatebtn();
      }
      
      public function setBtnLight(param1:Object) : void
      {
         var _loc2_:* = null;
         var _loc5_:MovieClip = null;
         var _loc4_:Class = null;
         if(param1.state == "removeAll")
         {
            for(var _loc3_:String in lightDic)
            {
               _loc5_ = lightDic[_loc3_];
               if(_mc1.contains(_loc5_))
               {
                  _mc1.removeChild(_loc5_);
               }
            }
            lights.length = 0;
            return;
         }
         if(lightDic[param1.type] == null)
         {
            _loc4_ = _ass.getClass("town1","btn_light");
            lightDic[param1.type] = new _loc4_();
         }
         _loc5_ = lightDic[param1.type];
         _loc5_.name = param1.type;
         _loc5_.mouseChildren = _loc5_.mouseEnabled = false;
         if(param1.state == "add")
         {
            _mc1.addChildAt(_loc5_,0);
            if(lights.indexOf(_loc5_) < 0) lights.push(_loc5_);
         }
         else if(_mc1.contains(_loc5_))
         {
            _mc1.removeChild(_loc5_);
            if(lights.indexOf(_loc5_) >= 0)
            {
               lights.splice(lights.indexOf(_loc5_),1);
            }
         }
         updatebtn();
      }
      
      public function updateMcMoreBtn(param1:Object) : void
      {
         if(param1.day == false)
         {
            mcTqBtn.currentPage = 0;
         }
         else
         {
            mcTqBtn.currentPage = 1;
         }
         switch(param1.weather)
         {
            case 3:
               mcTqBtn.currentPage = 2;
               break;
            case 4:
               mcTqBtn.currentPage = 3;
               break;
            case 5:
               mcTqBtn.currentPage = 4;
         }
      }
      
      private function showBottomBtn() : void
      {
         var _loc5_:Point = null;
         var _loc1_:DisplayObject = null;
         var _loc3_:Point = null;
         var _loc2_:DisplayObject = null;
         var _loc6_:int = 0;
         var _loc4_:SystemVo = GameData.systemData.readSo();
         if(_loc4_.toolTopVisible == 1)
         {
            _loc5_ = bottomData.show;
            _loc6_ = 0;
            while(_loc6_ < bottomData.controlBtns.length)
            {
               _loc1_ = bottomData.controlBtns[_loc6_];
               _loc3_ = bottomData.btnSeats[_loc6_];
               TweenLite.to(_loc1_,1,{
                  "x":_loc3_.x,
                  "y":_loc3_.y,
                  "alpha":1
               });
               _loc6_++;
            }
            for each(_loc2_ in lights)
            {
               _loc2_.visible = true;
            }
            for each(_loc2_ in showTimes)
            {
               _loc2_.visible = true;
            }
         }
         else
         {
            _loc5_ = bottomData.hide;
            _loc6_ = 0;
            while(_loc6_ < bottomData.controlBtns.length)
            {
               _loc1_ = bottomData.controlBtns[_loc6_];
               if(isClockArrow)
               {
                  TweenLite.to(_loc1_,1,{
                     "x":_loc5_.x,
                     "y":_loc5_.y,
                     "alpha":0
                  });
               }
               else
               {
                  _loc1_.x = _loc5_.x;
                  _loc1_.y = _loc5_.y;
                  _loc1_.alpha = 0;
               }
               _loc6_++;
            }
            for each(_loc2_ in lights)
            {
               _loc2_.visible = false;
            }
            for each(_loc2_ in showTimes)
            {
               _loc2_.visible = false;
            }
         }
         if(isClockArrow)
         {
            TweenLite.to(arrowBtn.buttonmc,1,{
               "x":_loc5_.x,
               "y":_loc5_.y
            });
         }
         else
         {
            arrowBtn.buttonmc.x = _loc5_.x;
            arrowBtn.buttonmc.y = _loc5_.y;
         }
         arrowBtn.setCurrentFame(_loc4_.toolTopVisible);
      }
      
      public function updatebtn() : void
      {
         var _loc8_:int = 0;
         var _loc13_:DisplayObject = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:ShowTime = null;
         var _loc15_:MovieClip = null;
         setTopBottomBtnnames();
         filterTownButtons();
         var _loc10_:int = 6;
         var _loc14_:int = 70;
         var _loc1_:int = 70;
         _loc8_ = 0;
         while(_loc8_ < _mc1.numChildren)
         {
            _mc1.getChildAt(_loc8_).visible = false;
            _loc8_++;
         }
         var _loc11_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < _mc1.numChildren)
         {
            _loc13_ = _mc1.getChildAt(_loc8_);
            _loc5_ = 0;
            while(_loc5_ < topBtnnames.length)
            {
               if(_loc13_.name == topBtnnames[_loc5_])
               {
                  _loc7_ = _loc5_ % _loc10_;
                  _loc4_ = _loc5_ / _loc10_;
                  _loc13_.visible = true;
                  _loc13_.x = _loc14_ * _loc7_;
                  _loc13_.y = _loc11_ + _loc1_ * _loc4_;
               }
               _loc5_++;
            }
            _loc8_++;
         }
         var _loc6_:int = int(topBtnnames.length);
         _loc6_ = _loc6_ < 6 ? 6 : _loc6_;
         _loc11_ = categories ? 100 : 70;
         var _loc3_:int = _loc6_ - _loc10_;
         var _loc12_:Array = [];
         var _loc9_:Array = [];
         bottomData["controlBtns"] = _loc12_;
         bottomData["btnSeats"] = _loc9_;
         _loc8_ = 0;
         while(_loc8_ < _mc1.numChildren)
         {
            _loc13_ = _mc1.getChildAt(_loc8_);
            _loc5_ = 0;
            while(_loc5_ < bottomBtnnames.length)
            {
               if(_loc13_.name == bottomBtnnames[_loc5_])
               {
                  _loc7_ = (_loc5_ + _loc3_) % _loc10_;
                  _loc4_ = (_loc5_ + _loc3_) / _loc10_;
                  _loc13_.visible = true;
                  _loc13_.x = _loc14_ * _loc7_;
                  _loc13_.y = _loc11_ + _loc1_ * _loc4_;
                  if(_loc5_ == 0)
                  {
                     bottomData["hide"] = new Point(_loc13_.x,_loc13_.y);
                  }
                  if(_loc13_.name == "btn_arrow")
                  {
                     bottomData["show"] = new Point(_loc13_.x,_loc13_.y);
                  }
                  else
                  {
                     _loc12_.push(_loc13_);
                     _loc9_.push(new Point(_loc13_.x,_loc13_.y));
                  }
               }
               _loc5_++;
            }
            _loc5_ = 0;
            while(_loc5_ < containerBtnnames.length)
            {
               if(_loc13_.name == containerBtnnames[_loc5_])
               {
                  _loc13_.visible = true;
               }
               _loc5_++;
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _mc1.numChildren)
         {
            _loc13_ = _mc1.getChildAt(_loc8_);
            _loc5_ = 0;
            while(_loc5_ < showTimes.length)
            {
               _loc2_ = showTimes[_loc5_];
               if(_loc13_.name == _loc2_.name.split("txt")[1])
               {
                  _loc2_.enabledInMenu = _loc13_.visible;
                  _loc2_.x = _loc13_.x;
                  _loc2_.y = _loc13_.y + _loc1_ - 5;
               }
               _loc5_++;
            }
            _loc5_ = 0;
            while(_loc5_ < lights.length)
            {
               _loc15_ = lights[_loc5_];
               if(_loc13_.name == _loc15_.name)
               {
                  _loc15_.x = _loc13_.x;
                  _loc15_.y = _loc13_.y;
               }
               _loc5_++;
            }
            _loc8_++;
         }
         fightDaily.resetButtonPos();
         drawTownTabs();
      }
      
      private function setTopBottomBtnnames() : void
      {
         var _loc8_:int = 0;
         var _loc2_:String = null;
         var _loc7_:ToolTopIconVo = null;
         var _loc4_:String = null;
         var _loc6_:Array = ItemVoManager.getIns().toolTopIconVos;
         var _loc3_:Array = [];
         var _loc1_:Array = [];
         topBtnnames = [];
         bottomBtnnames = [];
         containerBtnnames = [];
         var _loc5_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < btnnames.length)
         {
            _loc2_ = btnnames[_loc8_];
            _loc7_ = Unify.getObjByArray(_loc6_,"name",_loc2_) as ToolTopIconVo;
            if(_loc7_ && !_loc7_.isClose)
            {
               if(String(_loc7_.id).substr(0,1) == "1")
               {
                  _loc3_.push(_loc7_);
               }
               else if(_loc7_.container === 1)
               {
                  _loc5_.push(_loc7_);
               }
               else
               {
                  _loc1_.push(_loc7_);
               }
            }
            else
            {
               !_loc7_ && Unify.log("配置表ToolTopIcon需要增加" + _loc2_);
            }
            _loc8_++;
         }
         _loc3_.sort(Unify.onSortById);
         _loc1_.sort(Unify.onSortById);
         _loc5_.sort(Unify.onSortByOrder);
         fightDaily.devMenuInit();
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            topBtnnames.push(_loc3_[_loc8_].name);
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc1_.length)
         {
            bottomBtnnames.push(_loc1_[_loc8_].name);
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc8_].name;
            containerBtnnames.push(_loc4_);
            fightDaily.push(this.getBtn(_loc4_));
            _loc8_++;
         }
      }
      
      public function openFightDaily(param1:DisplayObject) : void
      {
         this.stage.addChild(fightDaily);
         fightDaily.openStarBox(param1);
      }
      
      public function closeFightDaily() : void
      {
         fightDaily.close();
      }
      
      public function fightDailyButoons() : Array
      {
         return fightDaily.buttons;
      }
   }
}

import com.game.engine.utils.Timer;
import flash.display.Sprite;
import flash.text.TextField;
import models.managers.DateModelManager;
import modules.mazeTwo.model.MazeTwoModelManager;
import modules.utils.CreateComponent;

class ShowTime extends Sprite
{
   
   public static const MAZE:int = 1;
   
   public static const SAILING:int = 2;
   
   public static const MAZETWO:int = 3;
   
   private var type:int = 0;
   
   private var text:TextField;
   
   public var enabledInMenu:Boolean = true;
   private var remainTime:int;
   
   private var timer:Timer;
   
   public function ShowTime()
   {
      super();
      text = CreateComponent.createTextField(0,0,62,20,"center",15);
      this.addChild(text);
   }
   
   public function setType(param1:int) : void
   {
      this.type = param1;
      if(param1 == 3)
      {
         remainTime = MazeTwoModelManager.getIns().remainTime;
      }
      timer = new Timer(updateTime,1,0);
      timer.start();
   }
   
   private function updateTime() : void
   {
      if(remainTime > 0)
      {
         remainTime = Number(remainTime) - 1;
      }
      else if(timer)
      {
         timer.destroy();
         timer = null;
      }
      text.text = DateModelManager.getIns().getTimeFormatByNum(remainTime,":",2);
      if(!enabledInMenu || remainTime <= 0)
      {
         this.visible = false;
      }
      else
      {
         this.visible = true;
      }
   }
}
