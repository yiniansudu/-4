package modules.yuanXiao
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.YuanXiaoVo;
   import modules.ModuleBasic;
   import modules.basic.IData;
   import modules.utils.CreateComponent;
   import modules.yuanXiao.model.YXInfoVo;
   
   public class YuanXiaoModule extends ModuleBasic implements IData
   {
      
      private var infoVo:YXInfoVo;
      
      private var configVo:YuanXiaoVo;
      
      private var remainTxt:TextField;
      
      private var moneyTxt:TextField;
      
      private var _remainNum:int;
      
      private var lights:Array = [];
      
      private var isClose:Boolean = false;
      
      public function YuanXiaoModule()
      {
         super();
      }
      
      public function setData(param1:Object) : void
      {
         infoVo = param1 as YXInfoVo;
         configVo = ItemVoManager.getIns().yuanXiaoVos[0];
         _remainNum = configVo.guessNum - infoVo.cnt + infoVo.buyCnt;
         remainTxt.text = "今日剩余猜灯谜次数:" + _remainNum;
         moneyTxt.text = "元宵积分:" + infoVo.yuanxiaoCoin;
         if(isClose)
         {
            remainTxt.text = "";
            mainContent["txtBg"].visible = false;
         }
      }
      
      override protected function init() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         super.init();
         remainTxt = createTextField(152,457,218,25,"left",18,16776960);
         moneyTxt = createTextField(650,457,137,25,"left",18,16776960);
         createTextField(162,552,450,25,"left",18,16763904,true,0,ItemVoManager.getIns().getTipsContentById(135));
         var _loc1_:TextField = CreateComponent.createTextMultiline(162,499,470,48,"none",18);
         _loc1_.text = "元宵节快乐，猜灯谜，闹元宵\n选中任意灯笼开始猜灯谜，猜对灯谜即可获得元宵积分";
         this.addChild(_loc1_);
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            _loc2_ = mainContent["light_" + _loc3_];
            _loc2_.num.gotoAndStop(_loc3_);
            lights.push(_loc2_);
            _loc3_++;
         }
      }
      
      override public function initialization() : void
      {
         this.moduleName = "yuanXiao";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function get remainNum() : int
      {
         return _remainNum;
      }
      
      public function get buyMoney() : int
      {
         return configVo.buyNumPointTicket;
      }
      
      public function isOpen(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         if(param1 == false)
         {
            _loc3_ = 1;
            while(_loc3_ <= 3)
            {
               mainContent["light_" + _loc3_].visible = false;
               mainContent["btn_" + _loc3_].visible = false;
               _loc3_++;
            }
            mainContent["btn_add"].visible = false;
            _loc2_ = getMovieClip("overIcon");
            _loc2_.x = 351;
            _loc2_.y = 178;
            this.addChild(_loc2_);
            isClose = true;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function play(param1:int) : void
      {
         var _loc2_:MovieClip = lights[param1];
         _loc2_.effect.play();
      }
   }
}

