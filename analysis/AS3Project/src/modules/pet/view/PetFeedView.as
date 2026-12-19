package modules.pet.view
{
   import models.managers.UserModelManager;
   import models.vo.PetConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.pet.PetItemVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.pet.model.PetModelManager;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import modules.utils.prop.PropType;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   import org.moon.sun.McProgressBar;
   
   public class PetFeedView extends BasicView
   {
      
      protected var sm_progress:McProgressBar;
      
      protected var gj_progress:McProgressBar;
      
      protected var fy_progress:McProgressBar;
      
      protected var propMessage:PropMessage;
      
      protected var onePageNum:int = 10;
      
      protected var clickPropBody:PropBody;
      
      protected var itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      protected var mcNPNBar:McNextPrevNumBar;
      
      protected var page:int = -1;
      
      public var consumeData:Object = {};
      
      public function PetFeedView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "pet";
         mainPanel = getMovieClip("feed_panel");
         mcNPNBar = new McNextPrevNumBar();
         mainPanel.addChild(mcNPNBar);
         mcNPNBar.newAddEventListener("change",onNumTabBarHandler);
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         sm_progress = getMcProgress(mainPanel["sm_progress"]);
         gj_progress = getMcProgress(mainPanel["gj_progress"]);
         fy_progress = getMcProgress(mainPanel["fy_progress"]);
         createPropMessage();
         update();
      }
      
      protected function createPropMessage() : void
      {
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),onePageNum,5,5,5);
         propMessage.x = 488;
         propMessage.y = 350;
         this.addChild(propMessage);
      }
      
      protected function removePropAll() : void
      {
         var _loc1_:PropBody = null;
         var _loc2_:int = 0;
         propMessage.removePropAll();
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            _loc1_.removeEvent();
            _loc1_.newRemoveEventListener("click",onMouseHandler);
            _loc1_.newRemoveEventListener("mouseOver",onMouseHandler);
            _loc1_.newRemoveEventListener("doubleClick",onMouseHandler);
            _loc2_++;
         }
      }
      
      protected function onMouseHandler(param1:MoonEvent) : void
      {
         clickPropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop,"horsefeed");
            MenuManager.getIns().backFunction = menuBackFunction;
            TipsManager.getIns().removeTips();
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,"backpack");
         }
         else if(param1.type == "doubleClick")
         {
            menuBackFunction("双击");
         }
      }
      
      protected function menuBackFunction(param1:String) : void
      {
         var _loc2_:Prop = clickPropBody.prop;
         this.newDispatchEvent("scene.playerHandler.useItem1",{"itemId":_loc2_.ID});
      }
      
      public function updateProperty() : void
      {
         var _loc2_:PetConfigVO = PetModelManager.getIns().currentPet.petConfigVo;
         var _loc1_:PetItemVo = PetModelManager.getIns().currentPet.petItemVo;
         sm_progress.value = _loc1_.hpQualification / _loc2_.hpQuaMax;
         gj_progress.value = _loc1_.atkQualification / _loc2_.atkQuaMax;
         fy_progress.value = _loc1_.defQualification / _loc2_.defQuaMax;
         mainPanel.txt_sm.text = _loc1_.hpQualification + "/" + _loc2_.hpQuaMax;
         mainPanel.txt_gj.text = _loc1_.atkQualification + "/" + _loc2_.atkQuaMax;
         mainPanel.txt_fy.text = _loc1_.defQualification + "/" + _loc2_.defQuaMax;
      }
      
      public function update() : void
      {
         updateProperty();
         changeProp();
      }
      
      protected function changeProp() : void
      {
         var _loc6_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc2_:PropVo = null;
         var _loc1_:int = 0;
         removePropAll();
         itemVos.length = 0;
         var _loc3_:int = 0;
         var _loc4_:int = int(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos[_loc6_];
            _loc2_ = ItemVoManager.getIns().getPropVoById(_loc5_.id);
            if(_loc2_ && PropType.isPetFeedTpye(_loc2_.propType))
            {
               itemVos.push(_loc5_);
            }
            _loc6_++;
         }
         if(page != mcNPNBar.getCurrentPaget())
         {
            _loc1_ = Math.ceil(itemVos.length / onePageNum);
            _loc1_ = _loc1_ == 0 ? 1 : _loc1_;
            mcNPNBar.setData(_loc1_);
            mcNPNBar.createPageBar(640,470);
            if(_loc1_ < 2)
            {
               mcNPNBar.visible = false;
            }
         }
         else
         {
            mcNPNBar.setCurrentPaget(page);
         }
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:PropBody = null;
         removePropAll();
         page = mcNPNBar.getCurrentPaget();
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
            if(_loc2_ < itemVos.length)
            {
               _loc6_.push(itemVos[_loc2_]);
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = propMessage.propBodys[_loc5_];
            _loc3_.addPropByItemVo(_loc6_[_loc5_]);
            _loc3_.addEvent();
            _loc3_.newAddEventListener("click",onMouseHandler);
            _loc3_.newAddEventListener("mouseOver",onMouseHandler);
            _loc3_.newAddEventListener("doubleClick",onMouseHandler);
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         if(sm_progress)
         {
            sm_progress.dispose();
            gj_progress.dispose();
            fy_progress.dispose();
            propMessage.dispose();
         }
         super.dispose();
      }
   }
}

