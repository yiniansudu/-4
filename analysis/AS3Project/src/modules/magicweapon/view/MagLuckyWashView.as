package modules.magicweapon.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.ClickRoleHead;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponResetLuckyVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MagLuckyWashView extends BasicView
   {
      
      private var txt_name:TextField;
      
      private var txt_num:TextField;
      
      private var txt_bottom:TextField;
      
      private var oldTxt:TxtItem;
      
      private var newTxt:TxtItem;
      
      private var tabbar:McTabBar;
      
      private var itemIds:Array = [];
      
      private var oldItemVo:ItemVo;
      
      private var luckyText:TextField;
      
      private var lucky:int = 0;
      
      private var needNum:int = 0;
      
      private var targetId:String;
      
      public function MagLuckyWashView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc2_:TextField = null;
         var _loc1_:MovieClip = null;
         this.moduleName = "magicweapon";
         mainPanel = getMovieClip("luck_wash_panel");
         this.addChild(mainPanel);
         itemIds = [CommonConfig.growthRateReset,CommonConfig.fiveElementsReset,CommonConfig.resetAmuletAttributeItem];
         this.initItem();
         txt_num = this.createTextField(363,466,231,24,"center",16,0,false);
         txt_bottom = this.createTextField(230,548,508,24,"center",16,16777215);
         txt_name = this.createTextField(365,96,232,30,"center",22,16737792);
         luckyText = createTextField(203,508,111,25,"left",16,16777215,true);
         tabbar = this.getMcTabBar(["btnLucky_0","btnLucky_1","btnLucky_2"],mainPanel);
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc2_ = this.createTextField(5,45,68,23,"center",16);
            _loc1_ = tabbar.getButtons()[_loc3_].buttonmc;
            _loc1_.addChild(_loc2_);
            _loc1_.txt = _loc2_;
            _loc3_++;
         }
      }
      
      protected function initItem() : void
      {
         oldTxt = new TxtItem();
         this.addChild(oldTxt);
         newTxt = new TxtItem();
         this.addChild(newTxt);
         oldTxt.x = 238;
         oldTxt.y = 129;
         newTxt.x = 677;
         newTxt.y = 129;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:String = oldItemVo.id + "-" + itemIds[tabbar.tabbarIndex];
         var _loc3_:MagicweaponResetLuckyVo = Unify.vo(_loc2_,"MagicweaponResetLucky.xml");
         lucky = _loc3_.luckyReset;
         if(_loc3_.tipId > 0)
         {
            txt_bottom.text = Unify.tip(_loc3_.tipId);
         }
         txt_num.text = Unify.tip(385,_loc3_.luckyReset);
         needNum = _loc3_.luckyReset;
         targetId = _loc2_;
         this.newDispatchEvent("change");
         this.addCover(1);
         this.setBtn(true);
      }
      
      private function showLeft() : void
      {
         oldTxt.setProperty(oldItemVo);
         txt_name.text = ItemVoManager.getIns().getPropName(oldItemVo.id);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc4_:MagicweaponResetLuckyVo = null;
         var _loc3_:UserVO = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
         oldItemVo = _loc3_.equipments.amulet;
         _loc5_ = 0;
         while(_loc5_ < itemIds.length)
         {
            _loc2_ = oldItemVo.id + "-" + itemIds[_loc5_];
            _loc4_ = Unify.vo(_loc2_,"MagicweaponResetLucky.xml");
            tabbar.getButtons()[_loc5_].buttonmc.txt.text = _loc4_.luckyReset;
            _loc5_++;
         }
         tabbar.tabbarIndex = -1;
         newTxt.showWenHao();
         txt_num.text = "";
         txt_bottom.text = "";
         luckyText.text = "" + Unify.currPlayer.amuletLuckyReset;
         this.showLeft();
         this.setBtn(false);
      }
      
      private function setBtn(param1:*) : void
      {
         this.buttonIsGray(this.getBtn("btn_reset"),!param1);
      }
      
      public function update(param1:Object) : void
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1);
         newTxt.setProperty(_loc2_);
         newTxt.contrast(oldTxt.txts);
      }
      
      public function get canSend() : Boolean
      {
         if(needNum < Unify.currPlayer.amuletLuckyReset)
         {
            return true;
         }
         this.alert(0,"法宝强运值不足");
         return false;
      }
      
      public function get target() : Object
      {
         return {
            "id":targetId,
            "pNum":ClickRoleHead.pNum
         };
      }
      
      public function get params() : Array
      {
         var _loc1_:String = ["成长率","五行","属性"][tabbar.tabbarIndex];
         return [lucky,txt_name.text,_loc1_];
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.geom.Point;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;

class TxtItem extends BasicView
{
   
   public var txts:Vector.<TextField>;
   
   private var icons:Vector.<MovieClip>;
   
   private var total:int = 11;
   
   public function TxtItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc2_:int = 0;
      var _loc1_:TextField = null;
      this.moduleName = "magicweapon";
      txts = new Vector.<TextField>();
      icons = new Vector.<MovieClip>();
      _loc2_ = 0;
      while(_loc2_ < total)
      {
         _loc1_ = CreateComponent.createTextField(0,_loc2_ * 30,92,23,"center",16);
         _loc1_.text = "0";
         this.addChild(_loc1_);
         txts.push(_loc1_);
         _loc2_++;
      }
   }
   
   public function setProperty(param1:ItemVo) : void
   {
      txts[0].text = "" + param1.level;
      txts[1].text = "" + param1.growthRate;
      txts[2].text = "" + param1.fiveElementNames;
      txts[3].text = "" + param1.hpMax;
      txts[4].text = "" + param1.mpMax;
      txts[5].text = "" + param1.atk;
      txts[6].text = "" + param1.phyDef;
      txts[7].text = "" + param1.reHP;
      txts[8].text = "" + param1.reMP;
      if(param1.suckBlood)
      {
         txts[9].text = "" + param1.suckBlood;
         txts[10].text = "" + param1.backLash;
      }
      else
      {
         txts[9].text = "0";
         txts[10].text = "0";
      }
   }
   
   public function showWenHao() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < txts.length)
      {
         txts[_loc1_].text = "？";
         _loc1_++;
      }
      this.removeArrow();
   }
   
   private function removeArrow() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < icons.length)
      {
         this.removeChild(icons[_loc1_]);
         _loc1_++;
      }
      icons.length = 0;
   }
   
   public function contrast(param1:Vector.<TextField>) : void
   {
      var _loc4_:int = 0;
      var _loc2_:TextField = null;
      var _loc3_:TextField = null;
      this.removeArrow();
      _loc4_ = 0;
      while(_loc4_ < total)
      {
         _loc2_ = txts[_loc4_];
         _loc3_ = param1[_loc4_];
         if(Number(_loc2_.text) > Number(_loc3_.text))
         {
            setArrow(new Point(_loc2_.x,_loc2_.y),1);
         }
         else if(Number(_loc2_.text) < Number(_loc3_.text))
         {
            setArrow(new Point(_loc2_.x,_loc2_.y),2);
         }
         _loc4_++;
      }
   }
   
   private function setArrow(param1:Point, param2:int) : void
   {
      var _loc3_:MovieClip = getMovieClip("arrow");
      _loc3_.x = 98;
      _loc3_.y = param1.y;
      _loc3_.gotoAndStop(param2);
      this.addChild(_loc3_);
      this.icons.push(_loc3_);
   }
}
