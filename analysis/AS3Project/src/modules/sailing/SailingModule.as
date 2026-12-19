package modules.sailing
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.sailing.model.SailingModelManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   
   public class SailingModule extends ModuleBasic
   {
      
      private var txtNum:TextField;
      
      private var avo:ActivityVo;
      
      private var propMessage:PropMessage;
      
      public function SailingModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "sailing";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         avo = ItemVoManager.getIns().getActivityById(1191);
         txtNum = this.createTextField(229,355,180,23,"center",18,16766976,true);
         this.createTextField(240,455,180,23,"center",18,16766976,true).text = Unify.getEndTime(avo);
         propMessage = this.createPropBodyMessage(294,289);
         propMessage.propBodys[0].addPropByItemVo(new ItemVo(avo.itemIds[0],1));
         this.addPropBodyEvent(propMessage);
         this.getBtn("btnReward").y = this.getBtn("btn_go").y;
         this.getBtn("btnReward").visible = false;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function updateNum() : void
      {
         txtNum.text = "本周剩余可领取次数：" + SailingModelManager.getIns().remainRewardNum;
         this.getBtn("btn_go").visible = !SailingModelManager.getIns().isNoCanFight;
         this.getBtn("btnReward").visible = SailingModelManager.getIns().isNoCanFight;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

