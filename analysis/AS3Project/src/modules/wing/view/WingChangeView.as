package modules.wing.view
{
   import models.vo.wing.WingVo;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   
   public class WingChangeView extends BasicView
   {
      
      protected var onePageNum:int = 3;
      
      protected var wingVo:WingVo;
      
      protected var changeItems:Vector.<ChangeItem> = new Vector.<ChangeItem>();
      
      protected var mcNPNBar:McNextPrevNumBar;
      
      public function WingChangeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ChangeItem = null;
         this.moduleName = "wing";
         mainPanel = getMovieClip("change_panel");
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ChangeItem();
            _loc1_.x = 297 + _loc2_ * 120;
            _loc1_.y = 220;
            _loc1_.newAddEventListener("WING_FACE_DO",onWingFace);
            mainPanel.addChild(_loc1_);
            changeItems.push(_loc1_);
            _loc2_++;
         }
         mcNPNBar = new McNextPrevNumBar();
         mainPanel.addChild(mcNPNBar);
         mcNPNBar.newAddEventListener("change",onNumTabBarHandler);
      }
      
      private function onWingFace(param1:MoonEvent) : void
      {
         this.newDispatchEvent("WING_FACE_DO",param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ChangeItem = null;
         _loc2_ = 0;
         while(_loc2_ < changeItems.length)
         {
            _loc1_ = changeItems[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      public function setData(param1:WingVo) : void
      {
         wingVo = param1;
         removeChangeItems();
         createPage();
      }
      
      private function createPage() : void
      {
         var _loc1_:int = Math.ceil(wingVo.facadeIds.length / onePageNum);
         mcNPNBar.visible = _loc1_ >= 2;
         if(mcNPNBar.visible)
         {
            mcNPNBar.setPageNum(8);
            mcNPNBar.setData(_loc1_);
            mcNPNBar.createPageBar(470,385);
         }
         else
         {
            onNumTabBarHandler(null);
         }
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:ChangeItem = null;
         removeChangeItems();
         var _loc6_:Array = [];
         var _loc4_:int = 0;
         if(param1)
         {
            _loc4_ = int(param1.data) - 1;
         }
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = _loc5_ + _loc4_ * onePageNum;
            if(_loc2_ < wingVo.facadeIds.length)
            {
               _loc6_.push(wingVo.facadeIds[_loc2_]);
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = changeItems[_loc5_];
            _loc3_.visible = true;
            _loc3_.setData(_loc6_[_loc5_],wingVo.id);
            _loc5_++;
         }
      }
      
      private function removeChangeItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ChangeItem = null;
         _loc2_ = 0;
         while(_loc2_ < changeItems.length)
         {
            _loc1_ = changeItems[_loc2_];
            _loc1_.visible = false;
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ChangeItem = null;
         if(mcNPNBar)
         {
            mcNPNBar.newRemoveEventListener("change",onNumTabBarHandler);
            mcNPNBar.removeFromParent(true);
            mcNPNBar = null;
         }
         _loc2_ = 0;
         while(_loc2_ < changeItems.length)
         {
            _loc1_ = changeItems[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         changeItems.length = 0;
         changeItems = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import models.vo.wing.WingFacadeVo;
import models.vo.wing.WingItemVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.prop.PropBody;

class ChangeItem extends BasicView
{
   
   private var btn_jh:SimpleButton;
   
   private var btn_gh:SimpleButton;
   
   private var upImage:MovieClip;
   
   private var propBodyBg:MovieClip;
   
   private var wingItemVo:WingItemVo;
   
   private var wingFacadeVo:WingFacadeVo;
   
   private var propBody:PropBody;
   
   private var nameTxt:TextField;
   
   public function ChangeItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "wing";
      mainPanel = getMovieClip("change_item");
      this.addChild(mainPanel);
      btn_jh = mainPanel["btn_jh"];
      btn_gh = mainPanel["btn_gh"];
      upImage = mainPanel["upImage"];
      propBodyBg = mainPanel["propBody"];
      btn_jh.addEventListener("click",onClick);
      btn_gh.addEventListener("click",onClick);
      btn_gh.y = 118;
      upImage.y = 112;
      var _loc1_:Object = {
         "x":propBodyBg.x,
         "y":propBodyBg.y
      };
      propBodyBg.x = propBodyBg.y = 0;
      propBody = new PropBody(propBodyBg);
      propBody.x = _loc1_.x;
      propBody.y = _loc1_.y;
      mainPanel.addChild(propBody);
      nameTxt = CreateComponent.createTextField(4,87,95,22,"center",18);
      mainPanel.addChild(nameTxt);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc6_:String = null;
      var _loc5_:ItemVo = null;
      var _loc2_:int = UserModelManager.getIns().getCurretPlayerInfo().pNum;
      var _loc3_:int = int(wingFacadeVo.id);
      var _loc4_:int = int(wingItemVo.id);
      if(param1.currentTarget == btn_jh)
      {
         _loc6_ = "scene.equipSecondHandler.activeWingFace";
         _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(wingFacadeVo.consumeItemId);
         this.newDispatchEvent("WING_FACE_DO",{
            "type":_loc6_,
            "pNum":_loc2_,
            "face":_loc3_,
            "wingId":_loc4_
         });
      }
      else
      {
         _loc6_ = "scene.equipSecondHandler.changeWingFace";
         this.newDispatchEvent("WING_FACE_DO",{
            "type":_loc6_,
            "pNum":_loc2_,
            "face":_loc3_,
            "wingId":_loc4_
         });
      }
   }
   
   public function setData(param1:int, param2:int) : void
   {
      wingItemVo = UserModelManager.getIns().getCurretPlayerInfo().wingListVo.getWingItemVoById(param2);
      wingFacadeVo = ItemVoManager.getIns().getWingFacadeVoById(param1);
      nameTxt.text = wingFacadeVo.name;
      setProp();
      update();
   }
   
   public function update() : void
   {
      var _loc1_:Boolean = false;
      var _loc2_:int = 0;
      if(wingItemVo == null)
      {
         return;
      }
      btn_gh.visible = false;
      upImage.visible = false;
      btn_jh.visible = false;
      if(wingItemVo.face == wingFacadeVo.id)
      {
         upImage.visible = true;
      }
      else
      {
         _loc1_ = false;
         _loc2_ = 0;
         while(_loc2_ < wingItemVo.faceList.length)
         {
            if(wingFacadeVo.id == wingItemVo.faceList[_loc2_])
            {
               _loc1_ = true;
               btn_gh.visible = true;
               break;
            }
            _loc2_++;
         }
         if(_loc1_ == false)
         {
            btn_jh.visible = true;
         }
      }
   }
   
   private function setProp() : void
   {
      propBody.removeProp();
      var _loc1_:ItemVo = new ItemVo();
      _loc1_.id = wingFacadeVo.id;
      propBody.addPropByItemVo(_loc1_,6,6);
   }
   
   override public function dispose() : void
   {
      btn_jh.removeEventListener("click",onClick);
      btn_gh.removeEventListener("click",onClick);
      btn_jh = null;
      btn_gh = null;
      wingItemVo = null;
      wingFacadeVo = null;
      upImage = null;
      propBodyBg = null;
      wingItemVo = null;
      wingFacadeVo = null;
      nameTxt = null;
      super.dispose();
   }
}
