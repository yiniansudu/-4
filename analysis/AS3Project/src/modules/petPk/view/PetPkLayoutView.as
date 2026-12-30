package modules.petPk.view
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.pet.model.PetModelManager;
   import modules.petPk.model.PetPkModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import org.moon.ScrollBar;
   import org.moon.event.MoonEvent;
   
   public class PetPkLayoutView extends BasicView
   {
      
      private var scrollBar:ScrollBar;
      
      private var container:Sprite;
      
      private var layoutListItems:Vector.<LayoutListItem> = new Vector.<LayoutListItem>();
      
      private var layoutItems:Vector.<LayoutItem> = new Vector.<LayoutItem>();
      
      private var petDatas:Array = [];
      
      private var txtSm:TextField;
      
      private var numLevel:NumberCom = new NumberCom();
      
      public function PetPkLayoutView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "petPk";
         mainPanel = getMovieClip("layout_panel");
         this.addChild(mainPanel);
         container = new Sprite();
         mainPanel.addChild(container);
         txtSm = CreateComponent.createTextField(187,474,552,24,"center",18,0,false);
         mainPanel.addChild(txtSm);
         txtSm.text = "宠物等级达到30级后才可上阵，上阵的宠物数量必须达到3只。";
         createNumLevel();
         createPetList();
         getBtn("btn_gx").x = getBtn("btn_qd").x;
      }
      
      public function createNumLevel() : void
      {
         numLevel.setTextures(getClass("num_mc"));
         mainPanel.addChild(numLevel);
         numLevel.x = 478;
         numLevel.y = 432;
         numLevel.number = 0;
      }
      
      public function update() : void
      {
         createPetLayout();
         getBtn("btn_gx").visible = getBtn("btn_qd").visible = false;
         if(PetPkModelManager.getIns().userArenaInfo.petList.length == 3)
         {
            getBtn("btn_gx").visible = true;
         }
         else
         {
            getBtn("btn_qd").visible = true;
         }
      }
      
      private function createPetLayout() : void
      {
         var _loc6_:int = 0;
         var _loc1_:LayoutListItem = null;
         var _loc7_:int = 0;
         var _loc2_:Object = null;
         var _loc5_:LayoutItem = null;
         removeLayoutItem();
         var _loc3_:Array = PetPkModelManager.getIns().entityIds;
         var _loc4_:int = 0;
         petDatas.length = 0;
         _loc6_ = 0;
         while(_loc6_ < layoutListItems.length)
         {
            _loc1_ = layoutListItems[_loc6_];
            _loc1_.resetBtn();
            _loc6_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc2_ = PetPkModelManager.getIns().getPetDataByEid(_loc3_[_loc7_]);
            petDatas.push(_loc2_);
            _loc4_ += _loc2_.fight;
            _loc5_ = new LayoutItem();
            _loc5_.setData(_loc2_);
            _loc5_.x = 458;
            _loc5_.y = 144 + _loc7_ * (_loc5_.height + 16);
            _loc5_.newAddEventListener("pk_down",onPKDOWN);
            this.addChild(_loc5_);
            layoutItems.push(_loc5_);
            _loc6_ = 0;
            while(_loc6_ < layoutListItems.length)
            {
               _loc1_ = layoutListItems[_loc6_];
               if(_loc1_.data.entityId == _loc3_[_loc7_])
               {
                  _loc1_.updateBtn();
               }
               _loc6_++;
            }
            _loc7_++;
         }
         numLevel.number = _loc4_;
      }
      
      private function createPetList() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Object = null;
         var _loc3_:LayoutListItem = null;
         var _loc5_:Array = PetModelManager.getIns().getPetPkArray();
         var _loc2_:Array = PetPkModelManager.getIns().entityIds;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc1_ = _loc5_[_loc4_];
            _loc3_ = new LayoutListItem();
            _loc3_.setData(_loc1_);
            _loc3_.y = _loc4_ * (_loc3_.height + 2);
            _loc3_.newAddEventListener("pk_up",onPKUP);
            container.addChild(_loc3_);
            layoutListItems.push(_loc3_);
            _loc4_++;
         }
         scrollBar = CreateComponent.createScroll(container,355,168,174,290);
         this.addChild(scrollBar);
      }
      
      private function removeLayoutItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:LayoutItem = null;
         _loc2_ = 0;
         while(_loc2_ < layoutItems.length)
         {
            _loc1_ = layoutItems[_loc2_];
            _loc1_.newRemoveEventListener("pk_down",onPKDOWN);
            _loc1_.removeFromParent(true);
            _loc2_++;
         }
         layoutItems.length = 0;
      }
      
      private function createLayoutItem() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Object = null;
         var _loc4_:LayoutItem = null;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < petDatas.length)
         {
            _loc1_ = petDatas[_loc5_];
            _loc3_ += _loc1_.fight;
            _loc4_ = new LayoutItem();
            _loc4_.setData(_loc1_);
            _loc4_.x = 458;
            _loc4_.y = 144 + _loc5_ * (_loc4_.height + 16);
            _loc4_.newAddEventListener("pk_down",onPKDOWN);
            this.addChild(_loc4_);
            layoutItems.push(_loc4_);
            _loc2_.push(_loc1_.entityId);
            _loc5_++;
         }
         PetPkModelManager.getIns().entityIds = _loc2_;
         numLevel.number = _loc3_;
      }
      
      private function onPKUP(param1:MoonEvent) : void
      {
         if(petDatas.length == 3)
         {
            CreateComponent.createAutoWarnBar("宠物上阵只能三只。");
            return;
         }
         var _loc2_:LayoutListItem = param1.data as LayoutListItem;
         _loc2_.updateBtn();
         petDatas.push(_loc2_.data);
         removeLayoutItem();
         createLayoutItem();
      }
      
      private function onPKDOWN(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:LayoutListItem = null;
         var _loc3_:Object = param1.data;
         _loc4_ = 0;
         while(_loc4_ < petDatas.length)
         {
            if(_loc3_.entityId == petDatas[_loc4_].entityId)
            {
               petDatas.splice(_loc4_,1);
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < layoutListItems.length)
         {
            _loc2_ = layoutListItems[_loc4_];
            if(_loc3_.entityId == _loc2_.data.entityId)
            {
               _loc2_.resetBtn();
            }
            _loc4_++;
         }
         removeLayoutItem();
         createLayoutItem();
      }
      
      public function get entityIds() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc1_:Array = [];
         PetPkModelManager.getIns().entityIds.length = 0;
         _loc3_ = 0;
         while(_loc3_ < petDatas.length)
         {
            _loc2_ = petDatas[_loc3_].entityId;
            _loc1_.push(_loc2_);
            PetPkModelManager.getIns().entityIds.push(_loc2_);
            _loc3_++;
         }
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.game.net.AssetItem;
import com.game.net.AssetManager;
import com.game.net.AssetsURL;
import flash.display.Bitmap;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.prop.PropList;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class LayoutItem extends BasicView
{
   
   public static const PK_DOWN:String = "pk_down";
   
   protected var txtName:TextField;
   
   protected var txtLevel:TextField;
   
   protected var txtFight:TextField;
   
   protected var icon:Bitmap;
   
   public var data:Object;
   
   public function LayoutItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "petPk";
      createBg("layout_item");
      layoutText();
      mainPanel.btn_xz.addEventListener("click",onClick);
   }
   
   protected function createBg(param1:String) : void
   {
      mainPanel = getMovieClip(param1);
      this.addChild(mainPanel);
   }
   
   protected function layoutText() : void
   {
      txtName = CreateComponent.createInputTextField(80,10,112,27,"left",20,16776960);
      txtLevel = CreateComponent.createInputTextField(3,48,25,25,"center",18);
      txtFight = CreateComponent.createInputTextField(80,41,145,27,"left",20);
      this.addChild(txtName);
      this.addChild(txtLevel);
      this.addChild(txtFight);
   }
   
   protected function loadIcon() : void
   {
      if(PropList.dataPetHead[data.petHeadIcon] == null)
      {
         icon = MaterialManager.getIns().getBitmap("load_prop_icon");
         mainPanel.petHead.addChild(icon);
         var requestedIcon:String = data.petHeadIcon;
         AssetManager.getIns().loadAsset(AssetsURL.getPetHeadUrl(requestedIcon),"pic",function(... rest) : void
         {
            onCompleteFor(requestedIcon,rest[0] as AssetItem);
         });
      }
      else
      {
         addIcon();
      }
      this.addCover(3);
   }
   
   protected function onComplete(... rest) : void
   {
      onCompleteFor(data ? data.petHeadIcon : null,rest[0] as AssetItem);
   }

   protected function onCompleteFor(requestedIcon:String, item:AssetItem) : void
   {
      if(!requestedIcon || !item || !item.bitmap)
      {
         return;
      }
      PropList.dataPetHead[requestedIcon] = item.bitmap;
      if(data && data.petHeadIcon == requestedIcon)
      {
         addIcon(requestedIcon);
      }
   }
   
   protected function addIcon(requestedIcon:String = null) : void
   {
      this.removeCover();
      if(icon)
      {
         if(mainPanel.petHead.contains(icon))
         {
            mainPanel.petHead.removeChild(icon);
         }
         icon = null;
      }
      icon = PropList.getClonePetHead(requestedIcon ? requestedIcon : data.petHeadIcon);
      mainPanel.petHead.addChild(icon);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("pk_down",data);
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      txtName.text = param1.name;
      txtLevel.text = param1.level;
      txtFight.text = "战力" + param1.fight;
      if(mainPanel.petHead)
      {
         loadIcon();
      }
   }
   
   override public function dispose() : void
   {
      if(mainPanel.btn_xz)
      {
         mainPanel.btn_xz.removeEventListener("click",onClick);
      }
      data = null;
      super.dispose();
   }
}

class LayoutListItem extends LayoutItem
{
   
   public static const PK_UP:String = "pk_up";
   
   private var mcBtn:McButton;
   
   public function LayoutListItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "petPk";
      createBg("layout_list_Item");
      layoutText();
      mcBtn = createMcButton("btn_sz",mainPanel);
   }
   
   override protected function layoutText() : void
   {
      txtName = CreateComponent.createTextField(6,2,92,24,"left",18,16776960);
      txtLevel = CreateComponent.createTextField(6,28,41,20,"left",14);
      txtFight = CreateComponent.createTextField(49,28,98,20,"left",14);
      this.addChild(txtName);
      this.addChild(txtLevel);
      this.addChild(txtFight);
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      txtLevel.text = "LV" + param1.level;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(data.level < 30)
      {
         CreateComponent.createAutoWarnBar("宠物等级不足30级，不能上阵。");
         return;
      }
      this.newDispatchEvent("pk_up",this);
   }
   
   public function updateBtn() : void
   {
      mcBtn.removeEvent();
      mcBtn.isButtonModel = false;
      mcBtn.buttonmc.gotoAndStop(4);
   }
   
   public function resetBtn() : void
   {
      mcBtn.addEvent();
      mcBtn.isButtonModel = true;
      mcBtn.buttonmc.gotoAndStop(1);
      if(data.level < 30)
      {
         mcBtn.removeEvent();
         mcBtn.isButtonModel = false;
         imageIsGray(mcBtn.buttonmc,true);
      }
   }
   
   override public function dispose() : void
   {
      if(mcBtn)
      {
         mcBtn.removeEvent();
         mcBtn.isButtonModel = false;
         mcBtn.newRemoveEventListener("event-down",onMoonHandler);
      }
      super.dispose();
   }
}
