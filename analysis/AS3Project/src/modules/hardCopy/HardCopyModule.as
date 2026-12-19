package modules.hardCopy
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McRLPageBar;
   
   public class HardCopyModule extends ModuleBasic
   {
      
      private var powerTxt:TextField;
      
      private var consumeTxt:TextField;
      
      private var txtSm:TextField;
      
      protected var propMessage:PropMessage;
      
      protected var propNum:int = 5;
      
      protected var mcNumberBar:McRLPageBar;
      
      protected var id:int;
      
      protected var remain:int = 0;
      
      public var isPower:Boolean;
      
      public var levelVo:LevelConfigVO;
      
      public function HardCopyModule()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "hardCopy";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         initText();
         createPropMessage();
      }
      
      protected function createPropMessage() : void
      {
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body_black"),propNum,6,6,7);
         mainContent.addChild(propMessage);
         propMessage.x = 470;
         propMessage.y = 267;
      }
      
      protected function initText() : void
      {
         powerTxt = CreateComponent.createTextField(348,178,81,27,"left",20,15307520);
         consumeTxt = CreateComponent.createTextField(316,229,308,27,"center",20);
         txtSm = CreateComponent.createTextField(255,431,434,27,"center",18,16750848);
         txtSm.text = "噩梦副本：经验、灵魂、材料更多，装备掉率更高";
         this.addChild(powerTxt);
         this.addChild(consumeTxt);
         this.addChild(txtSm);
      }
      
      public function updatePower() : void
      {
         var _loc1_:int = UserModelManager.getIns().getCurretPlayerInfo().collectPower;
         if(_loc1_ <= 0)
         {
            _loc1_ = 0;
         }
         powerTxt.text = _loc1_ + "/" + CommonConfig.collectPower;
         if(_loc1_ >= levelVo.consumePower)
         {
            isPower = true;
         }
         else
         {
            isPower = false;
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:int = int(param1.paramData || 0);
         if(_loc2_ > 0)
         {
            setData(_loc2_);
         }
      }
      
      public function setData(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         levelVo = LevelModelManager.getIns().getLevelByID(param1);
         consumeTxt.text = "挑战" + levelVo.name + "需消耗" + levelVo.consumePower + "点体力";
         updatePower();
         setProp();
         if(levelVo.isMiJing)
         {
            txtSm.text = "";
            this.getMc("bg").gotoAndStop(2);
         }
         else if(levelVo.isMiJingHard)
         {
            powerTxt.text = "";
            this.getBtn("btn_add").visible = false;
            this.getMc("tiliBg").visible = false;
            this.getMc("bg").gotoAndStop(3);
            _loc3_ = levelVo.weekCountMax;
            _loc2_ = levelVo.remainNum;
            consumeTxt.text = _loc2_ > 0 ? Unify.tip(442,_loc2_) : Unify.tip(443,levelName);
            txtSm.text = Unify.tip(444);
            this.id = param1;
            this.remain = _loc2_;
            txtSm.x += 4;
            _loc4_ = [txtSm,consumeTxt,propMessage,getBtn("btn_jrfb")];
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc5_ == 0 ? (_loc4_[_loc5_].y -= 38) : (_loc4_[_loc5_].y -= 25);
               _loc5_++;
            }
         }
      }
      
      public function get levelName() : String
      {
         return levelVo.name;
      }
      
      public function get isMiJingHard() : Boolean
      {
         return levelVo.isMiJingHard;
      }
      
      public function get remainNum() : int
      {
         return remain;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      protected function setProp() : void
      {
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         _loc4_ = 0;
         while(_loc4_ < propNum)
         {
            propMessage.propBodys[_loc4_].visible = false;
            _loc4_++;
         }
         if(levelVo.showItemId == "-1")
         {
            return;
         }
         var _loc2_:Array = props;
         var _loc3_:int = _loc2_.length > propNum ? propNum : _loc2_.length;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.visible = true;
            _loc1_.addEvent();
            _loc1_.newAddEventListener("mouseOver",onMouseEvent);
            _loc1_.addProp(new Prop(int(_loc2_[_loc4_])),5,5);
            _loc4_++;
         }
         propMessage.setCenterRank(_loc3_);
         if(_loc2_.length > propNum)
         {
            mcNumberBar = getMcNumberBar(Math.ceil(_loc2_.length / propNum));
         }
         else if(mcNumberBar)
         {
            mcNumberBar.removeButtonmc();
            mcNumberBar.removeFromParent(true);
            mcNumberBar = null;
         }
      }
      
      protected function getMcNumberBar(param1:int) : McRLPageBar
      {
         var _loc4_:McRLPageBar = new McRLPageBar();
         var _loc3_:McButton = new McButton();
         _loc3_.buttonmc = getMovieClip("btn_right");
         var _loc2_:McButton = new McButton();
         _loc2_.buttonmc = getMovieClip("btn_left");
         mainContent.addChild(_loc3_.buttonmc);
         mainContent.addChild(_loc2_.buttonmc);
         _loc3_.buttonmc.x = 277;
         _loc3_.buttonmc.y = 282;
         _loc2_.buttonmc.x = 638;
         _loc2_.buttonmc.y = 282;
         _loc4_.addMcItem(_loc3_,"remove");
         _loc4_.addMcItem(_loc2_,"add");
         _loc4_.maxValue = 8;
         _loc4_.totalPage = param1;
         _loc4_.initBtnRight();
         _loc4_.newAddEventListener("chage",onRLpageBar);
         return _loc4_;
      }
      
      protected function onRLpageBar(param1:MoonEvent) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:PropBody = null;
         _loc6_ = 0;
         while(_loc6_ < propNum)
         {
            propMessage.propBodys[_loc6_].visible = false;
            _loc6_++;
         }
         var _loc4_:Array = props;
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < propNum)
         {
            _loc2_ = _loc6_ + (mcNumberBar.currentPage - 1) * propNum;
            if(_loc2_ < _loc4_.length)
            {
               _loc5_.push(_loc4_[_loc2_]);
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc3_ = propMessage.propBodys[_loc6_];
            _loc3_.visible = true;
            _loc3_.addProp(new Prop(int(_loc5_[_loc6_])),5,5);
            _loc6_++;
         }
      }
      
      protected function onMouseEvent(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop)
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
         }
      }
      
      protected function get props() : Array
      {
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:PropVo = null;
         var _loc7_:Array = levelVo.showItemId.split(";");
         var _loc3_:Array = [];
         var _loc4_:int = Unify.getRoleType(UserModelManager.getIns().getCurretPlayerInfo().p1.charID);
         var _loc5_:int = -1;
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            _loc5_ = Unify.getRoleType(UserModelManager.getIns().getCurretPlayerInfo().p2.charID);
         }
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc1_ = int(_loc7_[_loc6_]);
            _loc2_ = ItemVoManager.getIns().getPropVoById(_loc1_);
            if(_loc2_)
            {
               if(_loc2_.roleConditions == 0 || _loc2_.roleConditions == _loc4_ || _loc2_.roleConditions == _loc5_)
               {
                  _loc3_.push(_loc1_);
               }
            }
            else
            {
               _loc3_.push(_loc1_);
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

