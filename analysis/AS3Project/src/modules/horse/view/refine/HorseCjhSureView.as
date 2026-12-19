package modules.horse.view.refine
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.constants.ManType;
   import models.managers.ManModelManager;
   import models.proxys.RequestProxy;
   import models.vo.HorseConfigVO;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.horse.model.HorseModelManager;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import viewers.entitys.man.RoleDisplay;
   
   public class HorseCjhSureView extends BasicView
   {
      
      private var roleDisplay:RoleDisplay;
      
      protected var moreMcBtn:McMoreButton = new McMoreButton();
      
      protected var iconLoad:IconLoad;
      
      protected var help:BasicHelp;
      
      protected var txt_xh:TextField;
      
      protected var txt_tip:TextField;
      
      protected var txt_name:TextField;
      
      protected var vo:HorseConfigVO;
      
      public function HorseCjhSureView()
      {
         this.moduleName = "horse";
         super();
      }
      
      override protected function initialization() : void
      {
         createView("cjhSure");
      }
      
      protected function createView(param1:String) : void
      {
         mainPanel = getMovieClip(param1);
         this.addChild(mainPanel);
         moreMcBtn = this.createMcMoreButton("toggle");
         this.getBtn("btn_cancel").addEventListener("click",onClose);
         this.getBtn("btn_sure").addEventListener("click",onSure);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(248);
         txt_xh = this.createTextField(389,288,125,27,"center",16,9120512,false);
         txt_tip = this.createTextField(340,440,219,27,"center",15);
         txt_name = TextManager.createTextMultiline(242,101,75,102,15,16776960,true,0,2);
         mainPanel.addChild(txt_name);
      }
      
      public function onClose(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
      
      protected function onSure(param1:MouseEvent) : void
      {
         var proxy:RequestProxy;
         var buyParam:Object;
         var event:MouseEvent = param1;
         var sendMessage:* = function():void
         {
            var _loc1_:Object = {
               "ticket":moreMcBtn.currentPage,
               "entityId":HorseModelManager.getIns().currentHorse.horseItemVo.entityId
            };
            newDispatchEvent("event-click",_loc1_);
         };
         if(Unify.checkBagItemIsEnough(vo.evoItemId,vo.evoItemNum))
         {
            sendMessage();
         }
         else
         {
            proxy = new RequestProxy();
            buyParam = {
               "itemId":vo.evoItemId,
               "totalNum":vo.evoItemNum,
               "backFun":sendMessage
            };
            proxy.fastBuyItem(buyParam);
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         moreMcBtn.currentPage = 1 - moreMcBtn.currentPage;
         this.updateProperty();
      }
      
      public function update() : void
      {
         moreMcBtn.currentPage = 0;
         updateProperty();
         updateText();
      }
      
      private function updateText() : void
      {
         var _loc4_:int = 0;
         vo = HorseModelManager.getIns().currentHorse.horseConfigVo;
         var _loc3_:int = Unify.getItemNumById(vo.evoItemId);
         txt_xh.text = "进阶消耗" + ItemVoManager.getIns().getPropName(vo.evoItemId) + "：" + vo.evoItemNum + "（当前：" + _loc3_ + "）";
         txt_tip.text = Unify.tip(247,vo.evoTicket);
         var _loc1_:HorseConfigVO = ManModelManager.getIns().getManById(vo.devHorseId,ManType.HORSE) as HorseConfigVO;
         var _loc2_:Array = _loc1_.name.split("");
         txt_name.text = "";
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            txt_name.appendText(_loc2_[_loc4_] + "\n");
            _loc4_++;
         }
         createRoleDisplay(_loc1_.id,456,265);
      }
      
      public function updateProperty() : void
      {
         var _loc2_:HorseConfigVO = HorseModelManager.getIns().currentHorse.horseConfigVo;
         var _loc1_:HorseConfigVO = ManModelManager.getIns().getManById(_loc2_.devHorseId,ManType.HORSE) as HorseConfigVO;
         if(moreMcBtn.currentPage == 0)
         {
            mainPanel.txt_sm.text = _loc2_.hpQualification + Number(_loc2_.hpQuaAdds[0]) + "-" + (_loc2_.hpQualification + Number(_loc2_.hpQuaAdds[1]));
            mainPanel.txt_gj.text = _loc2_.atkQualification + Number(_loc2_.atkQuaAdds[0]) + "-" + (_loc2_.atkQualification + Number(_loc2_.atkQuaAdds[1]));
            mainPanel.txt_fy.text = _loc2_.defQualification + Number(_loc2_.defQuaAdds[0]) + "-" + (_loc2_.defQualification + Number(_loc2_.defQuaAdds[1]));
         }
         else
         {
            mainPanel.txt_sm.text = Math.round(_loc2_.hpQualification + _loc1_.hpQualificationMax - _loc2_.hpQualificationMax);
            mainPanel.txt_gj.text = Math.round(_loc2_.atkQualification + _loc1_.atkQualificationMax - _loc2_.atkQualificationMax);
            mainPanel.txt_fy.text = Math.round(_loc2_.defQualification + _loc1_.defQualificationMax - _loc2_.defQualificationMax);
         }
         mainPanel.txt_sm1.text = Math.round(_loc1_.hpQualificationMax);
         mainPanel.txt_gj1.text = Math.round(_loc1_.atkQualificationMax);
         mainPanel.txt_fy1.text = Math.round(_loc1_.defQualificationMax);
      }
      
      private function createRoleDisplay(param1:int, param2:int, param3:int) : void
      {
         if(roleDisplay)
         {
            mainPanel.removeChild(roleDisplay.display);
            roleDisplay.destory();
            roleDisplay = null;
         }
         roleDisplay = new RoleDisplay();
         roleDisplay.showRoleId(param1,null);
         roleDisplay.display.x = param2;
         roleDisplay.display.y = param3;
         mainPanel.addChild(roleDisplay.display);
      }
   }
}

