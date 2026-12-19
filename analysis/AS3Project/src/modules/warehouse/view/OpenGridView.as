package modules.warehouse.view
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.OpenPackVo;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   
   public class OpenGridView extends BasicView
   {
      
      private var propMessage:PropMessage;
      
      private var _param:Object;
      
      private var openPackVo:OpenPackVo;
      
      private var txt:TextField;
      
      private var loseMc:MovieClip;
      
      private var winMc:MovieClip;
      
      private var propVo:PropVo;
      
      private var itemVo:ItemVo;
      
      private var light:Bitmap;
      
      private var quality:int;
      
      protected var mcNumberBar:McNumberBar;
      
      protected var propBody:PropBody;
      
      protected var maxNumber:int = 0;
      
      public var cvo:Object;
      
      public function OpenGridView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "warehouse";
         mainPanel = getMovieClip("openGrid");
         this.addChild(mainPanel);
         winMc = mainPanel.win;
         loseMc = mainPanel.lose;
         mainPanel.removeChild(winMc);
         winMc.gotoAndStop(1);
         loseMc.gotoAndStop(1);
         light = getBitmap("light");
         mainPanel.addChild(light);
         propMessage = createPropBodyMessage(441,384,1,1);
         mcNumberBar = getMcNumberBar();
         mcNumberBar.newAddEventListener("chage",onChangeNum);
         this.getBtn("btn_zd").addEventListener("click",onMaxNumber);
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
         _loc3_.addTextItem(mainPanel.txt_sl);
         _loc3_.maxValue = 3;
         _loc3_.totalPage = 99;
         mainPanel.txt_sl.text = 1;
         return _loc3_;
      }
      
      protected function onChangeNum(param1:MoonEvent) : void
      {
         this.updatePropNum();
      }
      
      protected function onMaxNumber(param1:MouseEvent) : void
      {
         mcNumberBar.setCurrPage(maxNumber);
         this.updatePropNum();
      }
      
      public function update() : void
      {
         if(openPackVo)
         {
            removePropBodyAll(propMessage);
            if(openPackVo)
            {
               propBody = propMessage.propBodys[0];
               this.updatePropNum();
               addPropBodyEvent(propMessage);
            }
            if(mcNumberBar)
            {
               mcNumberBar.reset();
               updatePropNum();
               initMaxNumber();
            }
         }
      }
      
      private function get selectNum() : Number
      {
         return Number(mainPanel.txt_sl.text);
      }
      
      private function updatePropNum() : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:OpenPackVo = null;
         if(openPackVo)
         {
            _loc4_ = openPackVo.itemId;
            propBody.addPropByItemVo(new ItemVo(openPackVo.itemId,0));
            _loc2_ = selectNum;
            _loc3_ = 0;
            _loc1_ = int(String(openPackVo.id).substr(2));
            _loc6_ = 0;
            while(_loc6_ < _loc2_)
            {
               _loc5_ = Unify.vo("11" + _loc1_++,"OpenPack.xml");
               if(_loc5_)
               {
                  _loc3_ += _loc5_.num;
               }
               _loc6_++;
            }
            cvo = Unify.getShowFmFz(_loc4_,_loc3_);
            propBody.addFenShu(cvo.numFormat,cvo.color);
         }
      }
      
      private function initData() : void
      {
         propVo = null;
         light.visible = false;
      }
      
      public function setData(param1:Object) : void
      {
         initData();
         _param = param1;
         initOpenPack();
         update();
      }
      
      public function initOpenPack() : void
      {
         var _loc1_:String = "" + param.type + param.packType + (itemCount + 1);
         openPackVo = Unify.vo(int(_loc1_),"OpenPack.xml");
         if(openPackVo == null)
         {
            setTimeout(removeFromParent,2500);
         }
      }
      
      private function initMaxNumber() : void
      {
         var _loc3_:int = Unify.getItemNumById(openPackVo.itemId);
         var _loc1_:int = int(String(openPackVo.id).substr(2));
         var _loc4_:OpenPackVo = Unify.vo(openPackVo.id,"OpenPack.xml");
         maxNumber = 0;
         while(_loc4_ && _loc3_ >= _loc4_.num)
         {
            _loc3_ -= _loc4_.num;
            maxNumber = maxNumber + 1;
            _loc4_ = Unify.vo("11" + ++_loc1_,"OpenPack.xml");
         }
         var _loc2_:int = CommonConfig.openWarehouseItemTotal - itemCount;
         maxNumber = Math.min(_loc2_,maxNumber);
         mcNumberBar.totalPage = maxNumber;
      }
      
      public function get itemCount() : Number
      {
         return UserModelManager.getIns().getCurretPlayerInfo().warehouseBag.itemCount;
      }
      
      public function get param() : Object
      {
         _param["newNum"] = selectNum + itemCount;
         return _param;
      }
      
      public function playEffect(param1:int) : void
      {
         if(mainPanel.contains(loseMc))
         {
            mainPanel.removeChild(loseMc);
         }
         if(mainPanel.contains(winMc))
         {
            mainPanel.removeChild(winMc);
         }
         if(param1 == 1)
         {
            mainPanel.addChild(winMc);
            winMc.key.gotoAndStop(quality + 1);
            winMc.gotoAndPlay(2);
         }
         else
         {
            mainPanel.addChild(loseMc);
            loseMc.key.gotoAndStop(quality + 1);
            loseMc.gotoAndPlay(2);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

