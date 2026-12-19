package modules.horseCollect.view
{
   import com.ywxgame.models.manager.HorseCollectManager;
   import modules.basic.BasicViewNumPage;
   import modules.horse.model.HorseModelManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class HSelectHorseView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var array:Array = [];
      
      public function HSelectHorseView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc3_:PetItem = null;
         var _loc1_:Object = null;
         mainPanel = addMovieClip("selectPet_panel");
         super.render();
         onePageNum = 6;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = new PetItem(this.moduleName);
            _loc3_.newAddEventListener("event-click",onClick);
            this.addChild(_loc3_);
            items.push(_loc3_);
            _loc4_++;
         }
         Unify.displayRank(items,2,4,2,202,151);
         var _loc2_:Array = HorseModelManager.getIns().getHorsePkArray("level");
         array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc4_];
            if(_loc1_.level >= HorseCollectManager.getIns().helpVo.petLevel)
            {
               array.push(_loc1_);
            }
            _loc4_++;
         }
         total = array.length;
         createNumPageBar(total,475,437);
         this.createTitleText(300,480,331,"",397,"center",16,0);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PetItem = null;
         var _loc3_:int = 0;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc2_ = items[_loc4_];
            _loc3_ = getIndex(_loc4_);
            if(_loc3_ < array.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(array[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PetItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
   }
}

import com.ywxgame.models.manager.HorseCollectManager;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.IconLoad;

class PetItem extends BasicView
{
   
   protected var txtName:TextField;
   
   protected var txtLevel:TextField;
   
   protected var petIcon:IconLoad;
   
   protected var data:Object;
   
   public function PetItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("selectPetItem");
      txtName = this.createTextField(81,16,70,23,"left",16,0,false);
      txtLevel = this.createTextField(81,51,70,23,"left",16,0,false);
      this.addSimpleBtnEvent();
      petIcon = new IconLoad();
      petIcon.scaleX = petIcon.scaleY = 1.05;
      this.getMc("petHead").addChild(petIcon);
      this.hide("ypq");
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:String = param1.target.name;
      var _loc3_:String = _loc2_;
      if("btn_start" === _loc3_)
      {
         this.newDispatchEvent("event-click",data);
      }
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      txtName.text = param1.name;
      txtLevel.text = "Lv." + param1.level;
      petIcon.load(petIcon.getIconUrlByType("horseHead",param1.petHeadIcon));
      this.update();
   }
   
   public function update() : void
   {
      this.hides(["ypq","btn_start"]);
      if(data && HorseCollectManager.getIns().checkHorseIsCollect(data))
      {
         this.show("ypq");
      }
      else
      {
         this.show("btn_start");
      }
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
