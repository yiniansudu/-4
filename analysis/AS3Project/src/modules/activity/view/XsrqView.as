package modules.activity.view
{
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.RecordNewManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.systemset.model.SystemVo;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McCheckBox;
   
   public class XsrqView extends BasicView
   {
      
      public var vo:ActivityVo;
      
      private var propMessage:PropMessage;
      
      private var txtNum:TextField;
      
      protected var checkboxSz:McCheckBox;
      
      public function XsrqView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("xsrq_activity");
         this.addChild(mainPanel);
         createText();
         createProp();
         createCheckBox();
      }
      
      private function createCheckBox() : void
      {
         checkboxSz = new McCheckBox();
         checkboxSz.buttonmc = mainPanel["checkbox_sz"];
         checkboxSz.isButtonModel = true;
         checkboxSz.addEvent();
         checkboxSz.newAddEventListener("event-up",onShowFashion);
      }
      
      protected function onShowFashion(param1:MoonEvent) : void
      {
         var _loc2_:SystemVo = GameData.systemData.readSo();
         _loc2_.openXiongShou = 1 - _loc2_.openXiongShou;
         GameData.systemData.writeSo(_loc2_);
      }
      
      private function createProp() : void
      {
         propMessage = this.createPropBodyMessage(742,348,1);
         this.addChild(propMessage);
      }
      
      private function createText() : void
      {
         txtNum = CreateComponent.createTextField(681,364,64,30,"left",22,16777215);
         mainPanel.addChild(txtNum);
         var _loc1_:TextField = CreateComponent.createTextField(408,408,320,27,"left",18,16777113);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(510);
         mainPanel.addChild(_loc1_);
      }
      
      public function setData(param1:Object) : void
      {
         vo = ActivityVo(param1);
         this.removePropBodyAll(propMessage);
         propMessage.propBodys[0].addPropByItemVo(new ItemVo(Number(vo.itemId),0));
         this.addPropBodyEvent(propMessage);
         var _loc2_:int = RecordNewManager.getIns().dungeonActivityCnt;
         _loc2_ = _loc2_ >= CommonConfig.dungeonActivityMax ? CommonConfig.dungeonActivityMax : _loc2_;
         txtNum.text = _loc2_ + "/" + CommonConfig.dungeonActivityMax;
         var _loc3_:SystemVo = GameData.systemData.readSo();
         checkboxSz.index = 1 - _loc3_.openXiongShou;
      }
      
      override public function dispose() : void
      {
         vo = null;
      }
   }
}

