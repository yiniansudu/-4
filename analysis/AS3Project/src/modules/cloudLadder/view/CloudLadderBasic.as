package modules.cloudLadder.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.ClickRoleHead;
   import models.vo.module.CloudLadderHelpVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.cloudLadder.model.CLDataVo;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.cloudLadder.utils.CloudLadderConst;
   import modules.utils.ModuleRole;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class CloudLadderBasic extends BasicView
   {
      
      protected var role:ModuleRole;
      
      protected var cloud:CLCloud;
      
      protected var isPlay:Boolean;
      
      protected var numLadder:int = -1;
      
      protected var numRemain:int = 0;
      
      protected var txtLadder:TextField;
      
      protected var txtRemain:TextField;
      
      protected var diceView:CLDiceView;
      
      protected var numStep:int = 0;
      
      protected var pointLadder:Point;
      
      protected var stone:MovieClip;
      
      protected var helpVo:CloudLadderHelpVo;
      
      protected var distance:int = 100;
      
      protected var distanceTop:int = 150;
      
      protected var datas:Array;
      
      protected var index:int = 0;
      
      protected var dataVo:CLDataVo;
      
      protected var sign:int = 1;
      
      protected var help:BasicHelp;
      
      public var isFree:Boolean;
      
      public function CloudLadderBasic(param1:String)
      {
         this.moduleName = "cloudLadder";
         CloudLadderConst.GAME_TYPE = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel-" + CloudLadderConst.GAME_TYPE);
         super.render();
         helpVo = CloudLadderProxy.helpVo;
         stone = mainPanel["stone"];
         this.getMc("container").addChild(stone);
         diceView = new CLDiceView(this.moduleName);
         diceView.newAddEventListener("change",onChange);
         this.initText();
         updateText();
         setSaiziAnimation(false);
         mainPanel.saiziAnimation.addFrameScript(mainPanel.saiziAnimation.totalFrames - 1,stopAnimation);
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent("btn_reward",tipReward);
         this.addBtnEventByName("btn1");
         this.addBtnEventByName("btn2");
         this.addBtnEventByName("btn_close");
      }
      
      protected function initText() : void
      {
         this.txtLadder = this.createTextField(610,404,197,27,"center",18,16770360,true);
         this.txtRemain = this.createTextField(592,480,107,23,"center",15,4333857,false);
         this.createTitleText(720,480,94,"花费" + helpVo.assignPointTicket + "点券",0,"center",16,4333857);
         this.createTitleText(610,517,192,"",tipTime,"center",16,0);
         var _loc1_:TextField = TextManager.createTextMultiline(589,118,235,170,18,16777215,true);
         _loc1_.htmlText = TipsManager.align(Unify.tip(tipTop));
         this.addChild(_loc1_);
      }
      
      public function startHandler(param1:Object) : void
      {
         isFree = false;
         datas = param1 as Array;
         index = 0;
         initNextData();
      }
      
      public function initNextData() : void
      {
         if(datas)
         {
            if(index < datas.length)
            {
               sign = 1;
               dataVo = datas[index];
               this.startAnimation();
               index = index + 1;
               this.alert(tipPoint + (dataVo.point - 1));
            }
         }
      }
      
      public function updateFree() : void
      {
         isFree = true;
         this.txtRemain.text = "免费再来一次";
         buttonIsGray(getBtn("btn1"),false);
      }
      
      protected function startAnimation() : void
      {
         setSaiziAnimation(true);
      }
      
      protected function stopAnimation() : void
      {
         var _loc1_:int = dataVo.point;
         setSaiziAnimation(false);
         mainPanel.saizi.gotoAndStop(_loc1_);
         this.updatePoint();
         this.numStep = _loc1_;
         this.start();
      }
      
      protected function setSaiziAnimation(param1:Boolean) : void
      {
         mainPanel.saiziAnimation.visible = param1;
         mainPanel.saizi.visible = !param1;
         if(param1 == true)
         {
            mainPanel.saiziAnimation.gotoAndPlay(1);
         }
         else
         {
            mainPanel.saiziAnimation.gotoAndStop(1);
         }
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         this.newDispatchEvent("change",_loc2_);
      }
      
      protected function start() : void
      {
         this.isPlay = true;
      }
      
      protected function updateText() : void
      {
         numRemain = CloudLadderProxy.remain;
         numRemain = numRemain < 0 ? 0 : numRemain;
         var _loc1_:int = this.numLadder + 1;
         this.txtLadder.htmlText = "当前位置第" + TipsManager.selectColor(String(_loc1_),"#FFFF00") + "步";
         this.txtRemain.text = "今日剩余：" + numRemain;
         buttonIsGray(getBtn("btn1"),numRemain == 0);
      }
      
      protected function updateLadder() : void
      {
         this.numLadder += sign;
         if(this.numLadder >= helpVo.maxCount - 1)
         {
            sign = -1;
         }
         this.updatePoint();
         this.updateText();
      }
      
      public function setInitData(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         cloud = new CLCloud(this.moduleName);
         this.getMc("container").addChild(cloud);
         role = new ModuleRole(false);
         role.updateRole(ClickRoleHead.userVo.currentUserVo);
         this.onComplete(null);
         this.addChild(role);
         pointLadder = cloud.getPoint(stone);
         role.scaleX = -1;
         role.x = rolePoint.x;
         role.y = rolePoint.y;
         if(CloudLadderProxy.cloudLadder.hasOwnProperty("pos"))
         {
            this.numLadder = CloudLadderProxy.cloudLadder.pos - 1;
            this.updateText();
            pointLadder = cloud.getItemPoint(this.numLadder);
            role.x = rolePoint.x;
            role.y = rolePoint.y;
            _loc2_ = pointLadder.x - role.x;
            role.scaleX = _loc2_ > 0 ? 1 : -1;
            _loc4_ = 590 - distance;
            if(role.y < _loc4_)
            {
               _loc3_ = _loc4_ - role.y;
               if(endPoint.y + _loc3_ > distanceTop)
               {
                  _loc3_ = distanceTop - endPoint.y;
               }
               this.moveY(_loc3_);
               this.moveY(0);
            }
            if(this.numLadder == helpVo.maxCount - 1)
            {
               pointLadder = cloud.getItemPoint(this.numLadder);
               role.x = rolePoint.x;
               role.y = rolePoint.y;
            }
            if(CloudLadderProxy.cloudLadder.event == 1)
            {
               updateFree();
            }
         }
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
         this.addEventListener("enterFrame",onLoop);
      }
      
      protected function get endPoint() : Point
      {
         return cloud.getItemPoint(helpVo.maxCount - 1);
      }
      
      protected function updatePoint() : void
      {
         var _loc1_:int = this.numLadder + sign;
         trace("index=" + _loc1_);
         pointLadder = cloud.getItemPoint(_loc1_);
      }
      
      protected function get rolePoint() : Point
      {
         return new Point(pointLadder.x,pointLadder.y);
      }
      
      protected function onLoop(param1:Event) : void
      {
         var dx:Number;
         var dy:Number;
         var dist:Number;
         var speedx:Number;
         var speedy:Number;
         var sy:Number;
         var e:Event = param1;
         if(this.isPlay)
         {
            if(this.numStep > 0)
            {
               role.jumpUp();
               dx = pointLadder.x - role.x;
               dy = pointLadder.y - role.y - 30;
               dist = Math.sqrt(dx * dx + dy * dy);
               speedx = dx / 5;
               speedy = dy / 5;
               role.x += speedx;
               role.y += speedy;
               role.scaleX = dx > 0 ? 1 : -1;
               if(dist < 10)
               {
                  role.x = rolePoint.x;
                  role.y = rolePoint.y;
                  role.idle();
                  this.numStep--;
                  this.isPlay = false;
                  this.updateLadder();
                  setTimeout((function():*
                  {
                     var delay:Function;
                     return delay = function():void
                     {
                        isPlay = true;
                     };
                  })(),200);
               }
               if(role.y < 590 / 2)
               {
                  sy = -1 * speedy;
                  if(endPoint.y < distanceTop)
                  {
                     this.moveY(sy);
                  }
               }
            }
            else if(role.y < 590 - distance)
            {
               sy = 5;
               if(endPoint.y < distanceTop)
               {
                  this.moveY(sy);
               }
            }
            else
            {
               this.over();
            }
            if(endPoint.y >= distanceTop)
            {
               if(this.numStep == 0 && this.isPlay)
               {
                  this.over();
               }
            }
         }
      }
      
      protected function over() : void
      {
         this.isPlay = false;
         this.newDispatchEvent("update",dataVo);
         if(dataVo.endPos == helpVo.maxCount)
         {
            alert(tipEnd);
         }
      }
      
      protected function moveY(param1:Number) : void
      {
         role.y += param1;
         cloud.moveY(param1);
         this.updatePoint();
         if(stone.y < 590)
         {
            stone.y += param1;
         }
      }
      
      public function openDiceView() : void
      {
         this.addChild(diceView);
         diceView.reset();
      }
      
      public function get remain() : int
      {
         return numRemain;
      }
      
      public function get vo() : CLDataVo
      {
         return dataVo;
      }
      
      override public function dispose() : void
      {
         this.removeEventListener("enterFrame",onLoop);
         super.dispose();
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-click",param1.target.name);
      }
      
      protected function get tipPoint() : int
      {
         return 227;
      }
      
      protected function get tipTop() : int
      {
         return 233;
      }
      
      protected function get tipTime() : int
      {
         return 234;
      }
      
      protected function get tipReward() : int
      {
         return 235;
      }
      
      protected function get tipEnd() : int
      {
         return 236;
      }
   }
}

