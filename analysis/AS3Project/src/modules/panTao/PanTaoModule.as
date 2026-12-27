package modules.panTao
{
   import flash.display.MovieClip;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class PanTaoModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var viewXjwj:ViewXJWJ;
      
      private var viewWmxl:ViewWMXL;
      
      public var container:MovieClip;
      
      public function PanTaoModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(404);
         container = this.getMc("container");
         viewXjwj = new ViewXJWJ(this.moduleName);
         viewWmxl = new ViewWMXL(this.moduleName);
         viewXjwj.newAddEventListener("start",onStart);
         viewWmxl.newAddEventListener("start",onStart);
         tabbar = this.getMcTabBar(["btn_0","btn_1","btn_2"],mainPanel,false);
         tabbar.tabbarIndex = 0;
      }
      
      protected function onStart(param1:MoonEvent) : void
      {
         this.newDispatchEvent("start",param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabbar.tabbarIndex;
         container.removeChildren();
         this.newDispatchEvent("change",_loc2_);
         this.getBtn("btn_help").visible = _loc2_ < 2;
         help.tip.updateTip("btn_help","",[404,416][_loc2_]);
      }
      
      public function addXJWJ() : void
      {
         container.addChild(viewXjwj);
      }
      
      public function addWMXL() : void
      {
         container.addChild(viewWmxl);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

import flash.events.MouseEvent;
import flash.geom.Rectangle;
import flash.text.TextField;
import models.configs.LevelConfigVO;
import models.managers.LevelModelManager;
import models.proxys.RequestProxy;
import models.vo.players.ItemVo;
import modules.basic.BasicHelp;
import modules.basic.BasicView;
import modules.panTao.model.PanTaoProxy;
import modules.utils.Unify;
import modules.utils.prop.PropMessage;

class ViewXJWJ extends BasicView
{
   
   protected var txtTime:TextField;
   
   protected var txtNum:TextField;
   
   protected var propMessage:PropMessage;
   
   public function ViewXJWJ(param1:String)
   {
      super();
      this.moduleName = param1;
      this.addMainPanel();
      this.addTextTime();
      this.setData();
   }
   
   protected function addTextTime() : void
   {
      txtTime = this.createTextField(324,102,291,25,"center",18,15071998,true,731714);
      txtTime.text = Unify.tip(415);
   }
   
   protected function addMainPanel() : void
   {
      this.mainPanel = this.addMovieClip("panTao1");
      this.addBtnEventByName("btnFight_0");
      this.addBtnEventByName("btnAdd");
      txtNum = this.createTextField(355,501,204,25,"right",18);
      propMessage = this.createPropBodyMessage(413,390,2,2,24);
      basHelp = new BasicHelp(mainPanel);
      basHelp.tip.addRectEvent("tip1",new Rectangle(640,380,50,50),417,"",0);
      basHelp.tip.addRectEvent("tip2",new Rectangle(640,430,50,50),418,"",0);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:Number = NaN;
      var _loc3_:RequestProxy = null;
      var _loc4_:String = param1.currentTarget.name;
      if(_loc4_ == "btnAdd")
      {
         if(propMessage.propBodys.length == 2)
         {
            _loc2_ = Number(PanTaoProxy.panTao1.dungeonId[0]);
         }
         else
         {
            _loc2_ = Number(PanTaoProxy.panTao2.dungeonId[0]);
         }
         _loc3_ = new RequestProxy();
         _loc3_.buyDungeonNum(_loc2_,buyCallBack);
      }
      else
      {
         this.newDispatchEvent("start",_loc4_);
      }
   }
   
   protected function buyCallBack() : void
   {
      Unify.sendNotification("UPDATE_LIGHT_FIGHT");
      setData();
   }
   
   protected function setData() : void
   {
      var _loc1_:Array = PanTaoProxy.panTao1.itemId;
      updateProp(_loc1_);
      var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(PanTaoProxy.panTao1.dungeonId[0]);
      updateNum(_loc2_.remainNum);
   }
   
   protected function updateNum(param1:int) : void
   {
      txtNum.text = "今日剩余奖励次数：" + param1 + "次";
      this.getBtn("btnAdd").visible = param1 <= 0;
      this.updateBtn(1); // reward count does not block admission
   }
   
   protected function updateBtn(param1:int) : void
   {
      this.buttonIsGray(this.getBtn("btnFight_0"),param1 <= 0);
   }
   
   protected function updateProp(param1:Array) : void
   {
      var _loc2_:int = 0;
      _loc2_ = 0;
      while(_loc2_ < param1.length)
      {
         propMessage.propBodys[_loc2_].addPropByItemVo(new ItemVo(param1[_loc2_],0));
         _loc2_++;
      }
      this.addPropBodyEvent(propMessage);
   }
}

class ViewWMXL extends ViewXJWJ
{
   
   public function ViewWMXL(param1:String)
   {
      super(param1);
   }
   
   override protected function addMainPanel() : void
   {
      var _loc1_:int = 0;
      this.mainPanel = this.addMovieClip("panTao2");
      this.addBtnEventByName("btnFight_1");
      this.addBtnEventByName("btnFight_2");
      this.addBtnEventByName("btnAdd");
      txtNum = this.createTextField(346,513,204,25,"right",18);
      propMessage = this.createPropBodyMessage(258,351,4,4,24);
      _loc1_ = 2;
      while(_loc1_ < 4)
      {
         propMessage.propBodys[_loc1_].x += 158;
         _loc1_++;
      }
   }
   
   override protected function setData() : void
   {
      var _loc1_:Array = PanTaoProxy.panTao2.itemId;
      updateProp(_loc1_);
      var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(PanTaoProxy.panTao2.dungeonId[0]);
      updateNum(_loc2_.remainNum);
   }
   
   override protected function updateBtn(param1:int) : void
   {
      this.buttonIsGray(this.getBtn("btnFight_1"),param1 <= 0);
      this.buttonIsGray(this.getBtn("btnFight_2"),param1 <= 0);
   }
}
