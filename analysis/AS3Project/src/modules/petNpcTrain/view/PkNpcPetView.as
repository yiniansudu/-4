package modules.petNpcTrain.view
{
   import flash.display.Bitmap;
   import flash.text.TextField;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.pet.PetNpcVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.pet.model.PetModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.NumberCom;
   import modules.utils.prop.PropMessage;
   
   public class PkNpcPetView extends BasicView
   {
      
      private var petNpcVo:PetNpcVo;
      
      private var _index:int = 0;
      
      private var npcId:int;
      
      private var numLevel:NumberCom = new NumberCom();
      
      private var items:Vector.<LayoutItem> = new Vector.<LayoutItem>();
      
      private var txtTitle:TextField;
      
      private var txtWarn:TextField;
      
      private var txtLevel:TextField;
      
      private var propMessage:PropMessage;
      
      private var npcIcon:IconLoad;
      
      private var _data:Object;
      
      public function PkNpcPetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "petTrain";
         mainPanel = getMovieClip("pk_npc_pet");
         this.addChild(mainPanel);
         createLayoutItem();
         createText();
         createProp();
         createLoad();
      }
      
      private function createLoad() : void
      {
         npcIcon = new IconLoad();
         npcIcon.type = "npc";
         npcIcon.x = 37;
         npcIcon.y = 100;
         this.addChild(npcIcon);
      }
      
      private function createProp() : void
      {
         var _loc1_:int = 0;
         propMessage = createPropBodyMessage(416,380,3,3,10);
         _loc1_ = 1;
         while(_loc1_ < 3)
         {
            propMessage.propBodys[_loc1_].y = -80;
            propMessage.propBodys[_loc1_].x = 150 + _loc1_ * 60;
            _loc1_++;
         }
      }
      
      private function createText() : void
      {
         txtTitle = CreateComponent.createTextField(320,153,446,93,"left",18);
         txtWarn = CreateComponent.createTextField(320,253,446,25,"left",18);
         txtLevel = CreateComponent.createTextField(561,411,37,25,"left",18,16763955);
         this.addChild(txtTitle);
         this.addChild(txtWarn);
         this.addChild(txtLevel);
         var _loc1_:TextField = CreateComponent.createTextField(626,270,110,25,"left",18,16768895);
         _loc1_.text = "获胜奖励：";
         this.addChild(_loc1_);
      }
      
      public function update(param1:Object) : void
      {
         npcId = int(param1);
         updatePet();
      }
      
      private function createNumLevel(param1:int) : void
      {
         numLevel.setTextures(getClass("num_mc"));
         mainPanel.addChild(numLevel);
         numLevel.x = 414;
         numLevel.y = 344;
         numLevel.number = param1;
         var _loc2_:Bitmap = getBitmap("addIcon");
         mainPanel.addChild(_loc2_);
         _loc2_.x = numLevel.x + numLevel.width + 2;
         _loc2_.y = numLevel.y + 3;
      }
      
      private function createLayoutItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:LayoutItem = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new LayoutItem();
            _loc1_.createBg(mainPanel["pet" + (int(_loc2_ + 1))]);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function updatePet() : void
      {
         var _loc6_:int = 0;
         var _loc4_:LayoutItem = null;
         var _loc5_:ItemVo = null;
         petNpcVo = PetModelManager.getIns().getPetNpcById(npcId);
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(petNpcVo.dungeonId);
         index = _loc2_.passNum;
         var _loc3_:int = int(petNpcVo.petProwers[index]);
         var _loc1_:Array = petNpcVo.petIds[index];
         _loc6_ = 0;
         while(_loc6_ < petNpcVo.petIds.length)
         {
            _loc4_ = items[_loc6_];
            _loc4_.setData(_loc1_[_loc6_] + ".png");
            _loc6_++;
         }
         createNumLevel(_loc3_);
         txtTitle.text = petNpcVo.describe;
         txtWarn.text = "备注：至少保留" + petNpcVo.gridNum + "个背包格子";
         txtLevel.text = petNpcVo.petLevel + "";
         removePropBodyAll(propMessage);
         propMessage.propVisible(false);
         _loc6_ = 0;
         while(_loc6_ < petNpcVo.propIds.length)
         {
            _loc5_ = new ItemVo();
            _loc5_.id = petNpcVo.propIds[_loc6_];
            _loc5_.count = petNpcVo.propNums[_loc6_];
            propMessage.propBodys[_loc6_].addPropByItemVo(_loc5_);
            propMessage.propBodys[_loc6_].visible = true;
            if(_loc6_ == 0)
            {
               buyUpdate();
            }
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
         npcIcon.load(petNpcVo.id + ".png",160,200);
         _data = {
            "dungeonId":petNpcVo.dungeonId,
            "monsterIds":petNpcVo.monsterIds[index],
            "rewardId":petNpcVo.rewardId
         };
      }
      
      public function hasPk() : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Boolean = true;
         var _loc6_:Array = PetModelManager.getIns().getPetPkArray();
         var _loc1_:Array = RecordNewManager.getIns().petTrain;
         var _loc4_:Array = [];
         if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasEmptyNum < petNpcVo.gridNum)
         {
            CreateComponent.createAutoWarnBar("背包预留格子数不足");
            return false;
         }
         if(_loc1_.length < 3)
         {
            CreateComponent.createAutoWarnBar("必须出战三只宠物");
            this.newDispatchEvent("change");
            return false;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               if(_loc6_[_loc5_].entityId == _loc1_[_loc3_])
               {
                  _loc4_.push(_loc6_[_loc5_].level);
               }
               _loc3_++;
            }
            _loc5_++;
         }
         _loc4_.sort();
         if(_loc4_[0] < petNpcVo.petLevel)
         {
            CreateComponent.createAutoWarnBar("宠物等级不足");
            return false;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(petNpcVo.dungeonProp) == 0)
         {
            CreateComponent.createAutoWarnBar("道具不足");
            return false;
         }
         return _loc2_;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function set index(param1:int) : void
      {
         _index = param1;
         if(_index >= petNpcVo.monsterIds.length)
         {
            _index %= petNpcVo.monsterIds.length;
         }
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      public function get buyItemId() : int
      {
         return propMessage.propBodys[0].prop.ID;
      }
      
      public function buyUpdate() : void
      {
         var _loc1_:int = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(buyItemId);
         var _loc2_:int = 1;
         var _loc3_:uint = uint(_loc1_ >= _loc2_ ? 16777215 : 16711680);
         propMessage.propBodys[0].addFenShu(_loc1_ + "/" + _loc2_,_loc3_);
         this.buttonIsGray(this.getBtn("btn_gm"),_loc1_ >= _loc2_);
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
import flash.display.MovieClip;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.prop.PropList;

class LayoutItem extends BasicView
{
   
   protected var icon:Bitmap;
   
   public var data:String;
   
   public function LayoutItem()
   {
      super();
   }
   
   public function createBg(param1:MovieClip) : void
   {
      mainPanel = param1;
   }
   
   public function setData(param1:String) : void
   {
      this.data = param1;
      if(mainPanel.petHead)
      {
         loadIcon();
      }
   }
   
   protected function loadIcon() : void
   {
      if(PropList.dataPetHead[data] == null)
      {
         icon = MaterialManager.getIns().getBitmap("load_prop_icon");
         mainPanel.petHead.addChild(icon);
         AssetManager.getIns().loadAsset(AssetsURL.getPetHeadUrl(data),"pic",onComplete);
      }
      else
      {
         addIcon();
      }
   }
   
   protected function onComplete(... rest) : void
   {
      var _loc2_:AssetItem = rest[0];
      PropList.dataPetHead[data] = _loc2_.bitmap;
      addIcon();
   }
   
   protected function addIcon() : void
   {
      if(icon)
      {
         if(mainPanel.petHead.contains(icon))
         {
            mainPanel.petHead.removeChild(icon);
         }
         icon = null;
      }
      icon = PropList.getClonePetHead(data);
      icon.smoothing = true;
      mainPanel.petHead.addChild(icon);
   }
   
   override public function dispose() : void
   {
      data = null;
      super.dispose();
   }
}
