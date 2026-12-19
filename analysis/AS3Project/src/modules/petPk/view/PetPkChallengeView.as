package modules.petPk.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   
   public class PetPkChallengeView extends BasicView
   {
      
      private var txt_sycs:TextField;
      
      private var rankItemVos:Vector.<RankItem> = new Vector.<RankItem>();
      
      private var onePageNum:int = 10;
      
      private var noApplyTxt:TextField;
      
      public function PetPkChallengeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "petPk";
         mainPanel = getMovieClip("challenge_panel");
         txt_sycs = CreateComponent.createTextField(784,116.3,44,29.8,"center",22,16757760);
         this.addChild(txt_sycs);
         var _loc1_:TextField = CreateComponent.createTextField(700,540,200,29,"center",16,16777215);
         _loc1_.text = "周五至周日斗宠积分加倍";
         addChild(_loc1_);
         updateNum();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new RankItem();
            _loc1_.x = 263 + Math.floor(_loc2_ % 5) * 130;
            _loc1_.y = 165 + Math.floor(_loc2_ / 5) * 190;
            _loc1_.newAddEventListener("REQUEST_FIGHT",onSendMessage);
            mainPanel.addChild(_loc1_);
            rankItemVos.push(_loc1_);
            _loc1_.visible = false;
            _loc2_++;
         }
      }
      
      public function updateNum() : void
      {
         txt_sycs.text = String(UserModelManager.getIns().getCurretPlayerInfo().petArenaChallengeNum);
      }
      
      public function showView(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RankItem = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = rankItemVos[_loc3_];
            _loc2_.visible = false;
            _loc3_++;
         }
         if(param1.rivalInfo)
         {
            param1.rivalInfo.sortOn("rank",16);
            _loc3_ = 0;
            while(_loc3_ < param1.rivalInfo.length)
            {
               _loc2_ = rankItemVos[_loc3_];
               _loc2_.visible = true;
               _loc2_.addData(param1.rivalInfo[_loc3_]);
               _loc3_++;
            }
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         addCover();
         this.newDispatchEvent(param1.type,param1.data);
      }
   }
}

import com.game.net.AssetItem;
import com.game.net.AssetManager;
import com.game.net.AssetsURL;
import flash.display.Bitmap;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.PetConfigVO;
import modules.basic.BasicView;
import modules.pet.model.PetModelManager;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.NumberCom;
import modules.utils.prop.PropList;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class RankItem extends BasicView
{
   
   private var txt_nc:TextField;
   
   private var txt_zl:TextField;
   
   private var numLevel:NumberCom = new NumberCom();
   
   private var data:Object;
   
   private var petIconVos:Vector.<PetIcon> = new Vector.<PetIcon>();
   
   private var mcBtn:McButton;
   
   public function RankItem()
   {
      super();
      this.moduleName = "petPk";
      mainPanel = getMovieClip("challenge_item");
      this.addChild(mainPanel);
      createText();
      mcBtn = createMcButton("btn",mainPanel);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("REQUEST_FIGHT",{
         "pkRecordId":data.recordId,
         "rid":data.rid,
         "pkUid":uint(data.uid)
      });
   }
   
   private function createText() : void
   {
      txt_nc = CreateComponent.createTextField(1.2,135.25,118.95,22.75,"center",16,0,false);
      this.addChild(txt_nc);
      txt_zl = CreateComponent.createTextField(1.2,160.25,118.95,22.75,"center",16,0,false);
      this.addChild(txt_zl);
      numLevel.setTextures(getClass("num_mc"));
      numLevel.isCenter = true;
      this.addChild(numLevel);
      numLevel.x = 48;
      numLevel.y = 113;
   }
   
   public function addData(param1:Object) : void
   {
      var _loc4_:int = 0;
      var _loc2_:PetConfigVO = null;
      var _loc3_:PetIcon = null;
      this.data = param1;
      txt_nc.text = param1.name;
      txt_zl.text = "战力：" + param1.atkPoint;
      numLevel.number = param1.rank;
      removePetIcon();
      _loc4_ = 0;
      while(_loc4_ < param1.petList.length)
      {
         _loc2_ = PetModelManager.getIns().getPetConfigById(param1.petList[_loc4_].id);
         _loc3_ = new PetIcon(mainPanel.btn["petHead_" + (int(_loc4_ + 1))],_loc2_.petHeadIcon);
         petIconVos.push(_loc3_);
         _loc4_++;
      }
   }
   
   private function removePetIcon() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < petIconVos.length)
      {
         petIconVos[_loc1_].dispose();
         petIconVos[_loc1_] = null;
         _loc1_++;
      }
      petIconVos.length = 0;
   }
   
   override public function dispose() : void
   {
      removePetIcon();
      petIconVos = null;
      mcBtn.removeEvent();
      mcBtn.isButtonModel = false;
      mcBtn.newRemoveEventListener("event-down",onMoonHandler);
   }
}

class PetIcon extends BasicView
{
   
   private var container:MovieClip;
   
   private var url:String;
   
   protected var icon:Bitmap;
   
   public function PetIcon(param1:MovieClip, param2:String)
   {
      super();
      this.container = param1;
      this.url = param2;
      loadIcon();
   }
   
   protected function loadIcon() : void
   {
      if(PropList.dataPetHead[url] == null)
      {
         icon = MaterialManager.getIns().getBitmap("load_prop_icon");
         container.addChild(icon);
         AssetManager.getIns().loadAsset(AssetsURL.getPetHeadUrl(url),"pic",onComplete);
      }
      else
      {
         addIcon();
      }
   }
   
   protected function onComplete(... rest) : void
   {
      var _loc2_:AssetItem = rest[0];
      PropList.dataPetHead[url] = _loc2_.bitmap;
      addIcon();
   }
   
   private function removeIcon() : void
   {
      if(icon)
      {
         if(container.contains(icon))
         {
            container.removeChild(icon);
         }
         icon = null;
      }
   }
   
   protected function addIcon() : void
   {
      removeIcon();
      icon = PropList.getClonePetHead(url);
      icon.smoothing = true;
      container.addChild(icon);
   }
   
   override public function dispose() : void
   {
      removeIcon();
      super.dispose();
   }
}
