package modules.horse.view
{
   import models.managers.UserModelManager;
   import models.vo.HorseConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.horse.model.HorseModelManager;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import modules.utils.prop.PropType;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class HorseFeedView extends BasicView
   {
      
      protected var sm_progress:McProgressBar;
      
      protected var gj_progress:McProgressBar;
      
      protected var fy_progress:McProgressBar;
      
      protected var propMessage:PropMessage;
      
      protected var onePageNum:int = 15;
      
      protected var itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      protected var clickPropBody:PropBody;
      
      public function HorseFeedView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "horse";
         mainPanel = getMovieClip("feed_panel");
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
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),onePageNum,5,6,7);
         this.addChild(propMessage);
         propMessage.x = 0;
         propMessage.y = 150;
         itemVos = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos;
      }
      
      protected function removePropAll() : void
      {
         var _loc1_:int = 0;
         if(propMessage)
         {
            _loc1_ = 0;
            while(_loc1_ < onePageNum)
            {
               propMessage.propBodys[_loc1_].removeEvent();
               propMessage.propBodys[_loc1_].newRemoveEventListener("click",onMouseHandler);
               propMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
               _loc1_++;
            }
            propMessage.removePropAll();
         }
      }
      
      protected function changeProp() : void
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc1_:PropVo = null;
         removePropAll();
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < itemVos.length)
         {
            _loc3_ = itemVos[_loc4_];
            _loc1_ = ItemVoManager.getIns().getPropVoById(_loc3_.id);
            if(_loc1_ && PropType.isHorsePropTpye(_loc1_.propType))
            {
               propMessage.propBodys[_loc2_].addPropByItemVo(itemVos[_loc4_]);
               propMessage.propBodys[_loc2_].addEvent();
               propMessage.propBodys[_loc2_].newAddEventListener("click",onMouseHandler);
               propMessage.propBodys[_loc2_].newAddEventListener("mouseOver",onMouseHandler);
               _loc2_++;
            }
            _loc4_++;
         }
      }
      
      protected function onMouseHandler(param1:MoonEvent) : void
      {
         clickPropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            if(HorseModelManager.getIns().checkIsFree())
            {
               MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop,"horsefeed");
               MenuManager.getIns().backFunction = menuBackFunction;
               TipsManager.getIns().removeTips();
            }
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,"backpack");
         }
      }
      
      protected function menuBackFunction(param1:String) : void
      {
         var _loc2_:Prop = clickPropBody.prop;
         this.newDispatchEvent("scene.playerHandler.useItem1",{"itemId":_loc2_.ID});
      }
      
      public function update() : void
      {
         changeProp();
         var _loc1_:HorseConfigVO = HorseModelManager.getIns().currentHorse.horseConfigVo;
         sm_progress.value = _loc1_.hpQualification / _loc1_.hpQualificationMax;
         gj_progress.value = _loc1_.atkQualification / _loc1_.atkQualificationMax;
         fy_progress.value = _loc1_.defQualification / _loc1_.defQualificationMax;
         mainPanel.txt_sm.text = _loc1_.hpQualification + "/" + _loc1_.hpQualificationMax;
         mainPanel.txt_gj.text = _loc1_.atkQualification + "/" + _loc1_.atkQualificationMax;
         mainPanel.txt_fy.text = _loc1_.defQualification + "/" + _loc1_.defQualificationMax;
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
         if(clickPropBody)
         {
            clickPropBody.dispose();
         }
         itemVos = null;
         super.dispose();
      }
   }
}

