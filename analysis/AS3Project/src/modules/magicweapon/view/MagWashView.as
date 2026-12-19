package modules.magicweapon.view
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MagWashView extends BasicView
   {
      
      private var txt:TextField;
      
      private var txt_num:TextField;
      
      private var txts:Array;
      
      private var total:int = 11;
      
      private var btnNum:int;
      
      private var btnmcs:Array = [];
      
      public function MagWashView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TextField = null;
         this.moduleName = "magicweapon";
         mainPanel = getMovieClip("wash_panel");
         this.addChild(mainPanel);
         txt = this.createTextField(300,453,340,26,"center",18);
         txt_num = this.createTextField(258,495,99,24,"left",16);
         txts = [];
         _loc2_ = 0;
         while(_loc2_ < total)
         {
            _loc1_ = this.createTextField(406,116 + 30.1 * _loc2_,190,22.75,"center",16);
            txts.push(_loc1_);
            _loc2_++;
         }
         this.createBtnmc();
      }
      
      private function createBtnmc() : void
      {
         var _loc3_:int = 0;
         var _loc1_:McMoreButton = null;
         var _loc2_:Array = ["","hpMax","mpMax","atk","phyDef","reHP","reMP","suckBlood","backLash"];
         btnNum = _loc2_.length - 1;
         _loc3_ = 1;
         while(_loc3_ <= btnNum)
         {
            _loc1_ = this.createMcMoreButton("btn_" + _loc3_);
            _loc1_.data = _loc2_[_loc3_];
            btnmcs.push(_loc1_);
            _loc3_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         _loc2_.currentPage = 1 - _loc2_.currentPage;
         if(lockCount == btnNum)
         {
            this.alert(80);
            _loc2_.currentPage = 0;
            return;
         }
         updateLockTip();
      }
      
      public function updateText() : void
      {
         var _loc1_:UserVO = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
         var _loc3_:ItemVo = _loc1_.equipments.amulet;
         var _loc2_:MagicweaponVo = ItemVoManager.getIns().getMagicweaponVoById(_loc3_.id);
         txts[0].text = "" + _loc3_.level;
         txts[1].text = "" + _loc3_.growthRate;
         txts[2].text = "" + _loc3_.fiveElementNames;
         txts[3].text = "" + _loc3_.hpMax + getAttr(_loc3_,_loc2_,"hpMax",Number(_loc3_.hpMax));
         txts[4].text = "" + _loc3_.mpMax + getAttr(_loc3_,_loc2_,"mpMax",Number(_loc3_.mpMax));
         txts[5].text = "" + _loc3_.atk + getAttr(_loc3_,_loc2_,"atk",Number(_loc3_.atk));
         txts[6].text = "" + _loc3_.phyDef + getAttr(_loc3_,_loc2_,"phyDef",Number(_loc3_.phyDef));
         txts[7].text = "" + _loc3_.reHP + getAttr(_loc3_,_loc2_,"reHP",Number(_loc3_.reHP));
         txts[8].text = "" + _loc3_.reMP + getAttr(_loc3_,_loc2_,"reMP",Number(_loc3_.reMP));
         if(_loc3_.suckBlood)
         {
            txts[9].text = "" + _loc3_.suckBlood + getAttr(_loc3_,_loc2_,"suckBlood",Number(_loc3_.suckBlood));
            txts[10].text = "" + _loc3_.backLash + getAttr(_loc3_,_loc2_,"backLash",Number(_loc3_.backLash));
         }
         else
         {
            txts[9].text = "0";
            txts[10].text = "0";
         }
         trace(getAttr(_loc3_,_loc2_,"backLash",Number(_loc3_.backLash)));
         txt_num.text = "" + Unify.getItemNumById(CommonConfig.resetAmuletAttributeItem);
         updateLockTip();
      }
      
      private function getAttr(param1:ItemVo, param2:MagicweaponVo, param3:String, param4:Number) : String
      {
         var _loc13_:String = "";
         var _loc9_:Array = param1.fiveElements.split(",");
         var _loc6_:Object = {
            "hpMax":4,
            "mpMax":3,
            "atk":1,
            "phyDef":5
         };
         var _loc7_:int = int(_loc6_[param3] || 0);
         if(_loc9_.indexOf(String(_loc7_)) >= 0)
         {
            _loc7_ = 1;
         }
         else
         {
            _loc7_ = 0;
         }
         var _loc10_:Array = param2[param3].split(";");
         var _loc11_:Number = Number(param2[param3 + "Add"]);
         var _loc5_:Number = Number(_loc10_[0]);
         var _loc8_:Number = Number(_loc10_[1]);
         var _loc12_:Number = param1.level - 1;
         _loc5_ = Unify.round(_loc5_ + _loc12_ * _loc11_ * (param1.growthRate * (1 + 0.5 * _loc7_)));
         _loc8_ = Unify.round(_loc8_ + _loc12_ * _loc11_ * (param1.growthRate * (1 + 0.5 * _loc7_)));
         return "（" + _loc5_ + "-" + _loc8_ + "）";
      }
      
      protected function updateLockTip() : void
      {
         txt.text = Unify.tip(284,lockCountUseItemNum);
      }
      
      public function get lockCountUseItemNum() : Number
      {
         var _loc1_:Array = CommonConfig.resetAmuletAttributeNum.split(";");
         return _loc1_[lockCount];
      }
      
      public function get lockCount() : Number
      {
         var _loc3_:int = 0;
         var _loc1_:McMoreButton = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < btnmcs.length)
         {
            _loc1_ = btnmcs[_loc3_];
            if(_loc1_.currentPage == 1)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function initLock() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McMoreButton = null;
         _loc2_ = 0;
         while(_loc2_ < btnmcs.length)
         {
            _loc1_ = btnmcs[_loc2_];
            _loc1_.currentPage = 0;
            _loc2_++;
         }
      }
      
      public function get lock() : Array
      {
         var _loc3_:int = 0;
         var _loc1_:McMoreButton = null;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < btnmcs.length)
         {
            _loc1_ = btnmcs[_loc3_];
            if(_loc1_.currentPage == 1)
            {
               _loc2_.push(_loc1_.data);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function get isCanReset() : Boolean
      {
         var _loc1_:int = Unify.getItemNumById(CommonConfig.resetAmuletAttributeItem);
         if(_loc1_ >= lockCountUseItemNum)
         {
            return true;
         }
         this.alert(0,"道具不足");
         return false;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

