package modules.vip
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.VIPIconVo;
   import models.vo.module.VIPVo;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McProgressBar;
   
   public class VipModule extends ModuleBasic
   {
      
      private var mcProgress:McProgressBar;
      
      private var txt_exp:TextField;
      
      private var txt_level:TextField;
      
      private var vipShowProp:VipShowProp;
      
      private var mcBtns:Vector.<McButton>;
      
      public function VipModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "vip";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         mcProgress = getMcProgress(mainContent["mcProgress"]);
         txt_level = CreateComponent.createTextField(439.95,32.7,131,27.45,"left",20,16776960);
         mainContent.addChild(txt_level);
         txt_exp = CreateComponent.createTextField(352.95,64.1,197,22.75,"center",16);
         mainContent.addChild(txt_exp);
         vipShowProp = new VipShowProp();
         vipShowProp.newAddEventListener("event-click",onSendMessage);
         setData();
         Unify.doSafeLev1(mainContent);
      }
      
      private function setData() : void
      {
         var _loc8_:int = 0;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc5_:VIPIconVo = null;
         var _loc1_:VipItem = null;
         var _loc2_:MovieClip = null;
         var _loc3_:McButton = null;
         txt_level.text = "VIP" + VipModelManager.getIns().vipVo.id + "会员";
         if(VipModelManager.getIns().vipVo.vipExp == -1)
         {
            txt_exp.text = VipModelManager.getIns().vipExp + "/" + VipModelManager.getIns().vipExp;
            mcProgress.value = 1;
         }
         else
         {
            txt_exp.text = VipModelManager.getIns().vipExp + "/" + VipModelManager.getIns().vipVo.vipExp;
            mcProgress.value = VipModelManager.getIns().vipExp / VipModelManager.getIns().vipVo.vipExp;
         }
         var _loc6_:int = int(VipModelManager.getIns().vipVos.length);
         _loc8_ = 1;
         while(_loc8_ < _loc6_)
         {
            _loc4_ = VipModelManager.getIns().vipVos[_loc8_].vipIcon.split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc5_ = VipModelManager.getIns().getVIPIconVoById(int(_loc4_[_loc7_]));
               _loc1_ = new VipItem(_loc5_,_loc8_);
               _loc1_.x = 359 + _loc7_ * 120;
               _loc1_.y = 98 + (_loc8_ - 1) * 66.5;
               this.addChild(_loc1_);
               _loc7_++;
            }
            _loc8_++;
         }
         mcBtns = new Vector.<McButton>();
         _loc8_ = 1;
         while(_loc8_ < _loc6_)
         {
            _loc2_ = getMc("btn_" + _loc8_);
            _loc2_.icon.gotoAndStop(_loc8_);
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc2_;
            _loc3_.data.id = _loc8_;
            _loc3_.isButtonModel = true;
            _loc3_.addEvent();
            _loc3_.newAddEventListener("event-down",onClick);
            mcBtns.push(_loc3_);
            _loc8_++;
         }
         updateRewardBtn();
      }
      
      public function updateRewardBtn() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:McButton = null;
         var _loc1_:Bitmap = null;
         _loc4_ = 0;
         while(_loc4_ < VipModelManager.getIns().vipGiftList.length)
         {
            _loc3_ = VipModelManager.getIns().vipGiftList[_loc4_];
            _loc2_ = mcBtns[_loc3_.vipLevel - 1];
            _loc2_.isButtonModel = false;
            _loc2_.removeEvent();
            _loc2_.newRemoveEventListener("event-down",onClick);
            _loc2_.visible = false;
            imageIsGray(_loc2_.buttonmc,true);
            _loc1_ = getBitmap("iconMin");
            _loc1_.x = _loc2_.buttonmc.x;
            _loc1_.y = _loc2_.buttonmc.y;
            mainContent.addChild(_loc1_);
            _loc4_++;
         }
         vipShowProp.setIcon();
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc3_:McButton = param1.currentTarget as McButton;
         var _loc2_:int = int(_loc3_.data.id);
         var _loc4_:VIPVo = VipModelManager.getIns().getVIPVoById(_loc2_);
         vipShowProp.setData(_loc4_);
         this.addChild(vipShowProp);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.backFunction(param1.data);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

import com.game.net.AssetItem;
import com.game.net.AssetManager;
import com.game.net.AssetsURL;
import flash.display.Bitmap;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.VipModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.module.VIPIconVo;
import models.vo.module.VIPVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.prop.Prop;
import modules.utils.prop.PropMessage;

class VipItem extends BasicView
{
   
   private var vipIconVo:VIPIconVo;
   
   private var vipItems:Vector.<MovieClip> = new Vector.<MovieClip>();
   
   private var icon:Bitmap;
   
   private var level:int;
   
   public function VipItem(param1:VIPIconVo, param2:int)
   {
      super();
      level = param2;
      vipIconVo = param1;
      icon = MaterialManager.getIns().getBitmap("load_prop_icon");
      this.addChild(icon);
      AssetManager.getIns().loadAsset(AssetsURL.getVipUrl(vipIconVo.resourcesId),"pic",onComplete);
   }
   
   private function onComplete(... rest) : void
   {
      if(icon)
      {
         if(this.contains(icon))
         {
            this.removeChild(icon);
         }
         icon = null;
      }
      var _loc2_:AssetItem = rest[0];
      icon = new Bitmap(_loc2_.bitmap.bitmapData);
      this.addChild(icon);
      if(level > VipModelManager.getIns().vipVo.id)
      {
         imageIsGray(icon,true);
      }
   }
}

class VipShowProp extends BasicView
{
   
   private var vipVo:VIPVo;
   
   private var rewardVo:RewardVo;
   
   private var propMessage:PropMessage;
   
   private var txtExp:TextField;
   
   public function VipShowProp()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "vip";
      mainPanel = getMovieClip("vipshow_panel");
      this.addChild(mainPanel);
      mainPanel.btn_get.addEventListener("click",onClick);
      mainPanel.btn_close.addEventListener("click",onClick);
      mainPanel.iconMax.y = mainPanel.btn_get.y;
      mainPanel.iconMax.visible = false;
      txtExp = CreateComponent.createTextField(302,398,333,25,"center",18,16777113);
      mainPanel.addChild(txtExp);
      propMessage = createPropBodyMessage(310,237,5,5,10,0);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      if(_loc2_.name == "btn_close")
      {
         this.removeFromParent();
      }
      else
      {
         this.newDispatchEvent("event-click",vipVo.id);
      }
   }
   
   private function removeProp() : void
   {
      var _loc2_:int = 0;
      removePropBodyAll(propMessage);
      var _loc1_:int = int(propMessage.propBodys.length);
      _loc2_ = 0;
      while(_loc2_ < _loc1_)
      {
         propMessage.propBodys[_loc2_].visible = false;
         _loc2_++;
      }
   }
   
   public function setData(param1:VIPVo) : void
   {
      var _loc6_:int = 0;
      var _loc3_:ItemVo = null;
      setIcon(false);
      this.vipVo = param1;
      removeProp();
      rewardVo = ItemVoManager.getIns().getRewardById(param1.rewardId);
      var _loc5_:int = (propMessage.propBodys.length - rewardVo.itemIds.length) * 65 / 2;
      _loc6_ = 0;
      while(_loc6_ < rewardVo.itemIds.length)
      {
         _loc3_ = new ItemVo();
         _loc3_.id = rewardVo.itemIds[_loc6_];
         _loc3_.count = rewardVo.nums[_loc6_];
         if(ItemVoManager.getIns().getPropItemType(_loc3_.id) == "item")
         {
            propMessage.propBodys[_loc6_].addPropByItemVo(_loc3_);
         }
         else
         {
            propMessage.propBodys[_loc6_].addProp(new Prop(_loc3_.id));
         }
         propMessage.propBodys[_loc6_].visible = true;
         propMessage.propBodys[_loc6_].x = _loc5_ + _loc6_ * 65;
         _loc6_++;
      }
      addPropBodyEvent(propMessage);
      mainPanel.vipNumMc.gotoAndStop(param1.id);
      var _loc4_:int = VipModelManager.getIns().vipExp;
      var _loc2_:int = VipModelManager.getIns().getVIPVoById(param1.id - 1).vipExp;
      if(_loc4_ < _loc2_)
      {
         txtExp.text = "再充值" + (int(_loc2_ - _loc4_)) + "点券可领取VIP" + param1.id + "礼包";
         imageIsGray(mainPanel.btn_get,true);
         mainPanel.btn_get.mouseEnabled = false;
      }
      else
      {
         txtExp.text = "";
         imageIsGray(mainPanel.btn_get,false);
         mainPanel.btn_get.mouseEnabled = true;
      }
   }
   
   public function setIcon(param1:Boolean = true) : void
   {
      mainPanel.iconMax.visible = param1;
      mainPanel.btn_get.visible = !param1;
   }
}
