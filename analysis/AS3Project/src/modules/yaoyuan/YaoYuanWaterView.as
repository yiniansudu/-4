package modules.yaoyuan
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.LandDataVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import viewers.component.ViewerBasic;
   
   public class YaoYuanWaterView extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var btn_lbanClass:Class;
      
      private var vos:Vector.<PropVo>;
      
      private var _currentProp:PropVo;
      
      private var landData:LandDataVO;
      
      private var txt_d1:TextField;
      
      private var txt_d2:TextField;
      
      private var yb:int;
      
      public function YaoYuanWaterView(param1:LandDataVO)
      {
         this.landData = param1;
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         var _loc3_:Class = _ass.getClass("yaoyuanui","mc_jg");
         _mc = new _loc3_();
         addChild(_mc);
         txt_d1 = buildText(_mc.txt_d1);
         txt_d2 = buildText(_mc.txt_d2);
         txt_d1.mouseEnabled = txt_d2.mouseEnabled = false;
         var _loc1_:PropVo = ItemVoManager.getIns().getPropVoById(landData.seedId);
         var _loc4_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(147200001);
         var _loc2_:int = 0;
         if(_loc4_)
         {
            _loc2_ = _loc4_.count;
         }
         txt_d1.text = "消耗仙露：" + _loc2_ + "/" + _loc1_.attributV1;
         var _loc6_:int = _loc1_.attributV2;
         var _loc5_:Date = DateModelManager.getIns().getServeDate();
         txt_d2.text = "消耗点券：" + _loc6_;
         yb = _loc6_;
         _mc.btn_jg1.addEventListener("click",onBtnJg1Click);
         _mc.btn_jg2.addEventListener("click",onBtnJg2Click);
         _mc.btn_close.addEventListener("click",onBtnCloseClick);
      }
      
      private function onBtnJg1Click(param1:MouseEvent) : void
      {
         water(1);
      }
      
      private function water(param1:int) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdLandOperate",{
            "route":"scene.leagueHandler.wateringSeed",
            "landData":this.landData,
            "param":{"type":param1}
         });
         destroy();
      }
      
      private function onBtnJg2Click(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var warnBar:WarnBar = CreateComponent.createWarnBar("你确定花费" + yb + "点券进行浇灌？");
         warnBar.newAddEventListener("sure",(function():*
         {
            var delay:Function;
            return delay = function(param1:MoonEvent):void
            {
               water(2);
            };
         })());
      }
      
      private function onBtnCloseClick(param1:MouseEvent) : void
      {
         destroy();
      }
      
      private function buildText(param1:TextField) : TextField
      {
         var _loc3_:TextField = new TextField();
         _loc3_.embedFonts = true;
         var _loc2_:TextFormat = param1.defaultTextFormat;
         _loc3_.defaultTextFormat = _loc2_;
         param1.visible = false;
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         _loc3_.width = param1.width;
         param1.parent.addChild(_loc3_);
         _loc3_.filters = param1.filters;
         _loc3_.selectable = false;
         return _loc3_;
      }
      
      override public function destroy() : void
      {
         if(_mc && _mc.btn_seed)
         {
            _mc.btn_close.removeEventListener("click",onBtnCloseClick);
            _mc.btn_jg1.removeEventListener("click",onBtnJg1Click);
            _mc.btn_jg2.removeEventListener("click",onBtnJg2Click);
         }
         super.destroy();
      }
   }
}

