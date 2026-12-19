package modules.activityAlone.view
{
   import flash.display.MovieClip;
   import models.configs.CommonConfig;
   import models.managers.RecordNewManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class AutumnGift extends ActivtiyAloneBasic implements IActivityAlone
   {
      
      private var bg:MovieClip;
      
      public function AutumnGift()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.setMainPanel();
         super.render();
         this.setView();
      }
      
      protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("autumnGift");
      }
      
      override protected function initView() : void
      {
         super.initView();
         btnGetReward = createMcMoreButton("btn_getReward");
         bg = this.getMc("bg");
         bg.gotoAndStop(2);
      }
      
      protected function setView() : void
      {
         initView();
         setConfigVo(CommonConfig.autumnGiftId);
         createProp();
         var _loc1_:String = Unify.getEndTime(vo);
         this.createTitleText(458,463,277,_loc1_,0,"center",18,16421445,true);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         callGetReward();
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getActivityById(param1);
         _data = {"activeId":param1};
         updateItem();
      }
      
      override public function updateItem() : void
      {
         if(RecordNewManager.getIns().activeList[vo.id] == 1)
         {
            if(btnGetReward)
            {
               removeMcBtnEvent(btnGetReward);
               btnGetReward.buttonmc.gotoAndStop(7);
            }
         }
      }
      
      protected function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemVo = null;
         var _loc2_:int = int(vo.itemIds.length);
         propMessage = this.createPropBodyMessage(440,301,_loc2_,_loc2_,20);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = new ItemVo(vo.itemIds[_loc3_],0);
            propMessage.propBodys[_loc3_].addPropByItemVo(_loc1_);
            _loc3_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

