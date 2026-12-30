package modules.collect.view
{
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.CollectVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   
   public class CollectItemView extends BasicView
   {
      
      private var txt_djmc:TextField;
      
      private var txt_cjhd:TextField;
      
      private var txt_sl:TextField;
      
      private var txt_xhtl:TextField;
      
      private var txt_label:TextField;
      
      protected var mcNumberBar:McNumberBar;
      
      protected var collectVo:CollectVo;
      
      protected var propBody:PropBody;
      
      public function CollectItemView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "collect";
         mainPanel = getMovieClip("item");
         this.addChild(mainPanel);
         txt_djmc = CreateComponent.createTextField(90.35,12.1,125,22.75,"left",16,16777215,true);
         this.addChild(txt_djmc);
         txt_cjhd = CreateComponent.createTextField(89,36.7,145.95,22.75,"left",16,0,false);
         this.addChild(txt_cjhd);
         txt_xhtl = CreateComponent.createTextField(89,57.7,145.95,22.75,"left",16,16711680,false);
         this.addChild(txt_xhtl);
         txt_sl = CreateComponent.createInputTextField(159,81,35,22.75,"center",16,0,false);
         this.addChild(txt_sl);
         txt_label = CreateComponent.createTextField(38,58,35.45,35.45,"center",16,16763904,true);
         this.addChild(txt_label);
         txt_label.text = "风";
         txt_label.rotation = 45;
         mcNumberBar = getMcNumberBar();
         propBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
         propBody.x = 16;
         propBody.y = 20;
         propBody.addEvent();
         propBody.newAddEventListener("mouseOver",onMousePropHandler);
         this.addChild(propBody);
      }
      
      protected function getMcNumberBar() : McNumberBar
      {
         var _loc3_:McNumberBar = new McNumberBar();
         var _loc2_:McButton = new McButton();
         _loc2_.buttonmc = mainPanel.btn_1;
         var _loc1_:McButton = new McButton();
         _loc1_.buttonmc = mainPanel.btn_2;
         _loc3_.addMcItem(_loc2_,"remove");
         _loc3_.addMcItem(_loc1_,"add");
         _loc3_.addTextItem(txt_sl);
         _loc3_.maxValue = 2;
         _loc3_.totalPage = 60;
         txt_sl.text = "1";
         return _loc3_;
      }
      
      public function setData(param1:CollectVo) : void
      {
         collectVo = param1;
         txt_djmc.text = param1.name;
         txt_cjhd.text = "采集可获得：" + param1.collectNum;
         txt_xhtl.text = "消耗体力：" + param1.collectPower;
         setLabel(param1.label);
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.id = param1.propId;
         propBody.addPropByItemVo(_loc2_);
      }
      
      private function setLabel(param1:String) : void
      {
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.font = "FZCuYuan-M03S";
         _loc2_.letterSpacing = 1;
         _loc2_.size = 16;
         _loc2_.color = collectVo.color;
         txt_label.defaultTextFormat = _loc2_;
         txt_label.text = param1;
      }
      
      public function get data() : Object
      {
         return {
            "id":collectVo.id,
            "num":int(txt_sl.text),
            "index":1
         };
      }
      
      public function confirmation(payWithTickets:Boolean) : String
      {
         var _loc4_:int = data.num * collectVo.collectPower;
         var _loc7_:String = ItemVoManager.getIns().getPropName(collectVo.propId);
         var _loc2_:int = data.num * collectVo.collectNum;
         var _loc1_:int = _loc2_ * VipModelManager.getIns().getVIPVoById(5).collectNumAdd;
         var payment:String = payWithTickets ? "体力不足，使用" + (data.num * CommonConfig.collectPointTicket) + "点券" : "你确定消耗" + _loc4_ + "体力";
         var _loc3_:String = TipsManager.white(payment + "，采集" + data.num + "次" + _loc7_ + "吗？\n采集结束后" + "可获得" + _loc2_ + "个" + _loc7_ + "。");
         var _loc6_:int = VipModelManager.getIns().vipVo.id;
         var _loc5_:String = "\nVIP5可额外获得" + _loc1_ + "个" + _loc7_;
         if(VipModelManager.getIns().vipVo.id >= 5)
         {
            _loc5_ = TipsManager.yellow(_loc5_);
         }
         else
         {
            _loc5_ = TipsManager.gray(_loc5_);
         }
         return _loc3_ + _loc5_;
      }
      
      public function get hasPower() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:int = data.num * collectVo.collectPower;
         return UserModelManager.getIns().getCurretPlayerInfo().collectPower >= _loc2_;
      }
      
      override public function dispose() : void
      {
         if(propBody)
         {
            propBody.newRemoveEventListener("mouseOver",onMousePropHandler);
            propBody.removeFromParent(true);
            propBody = null;
         }
         if(mcNumberBar)
         {
            mcNumberBar.removeFromParent(true);
            mcNumberBar = null;
         }
         super.dispose();
      }
   }
}

