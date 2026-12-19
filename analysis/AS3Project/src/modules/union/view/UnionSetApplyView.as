package modules.union.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.union.model.UnionModelManager;
   import org.moon.TextManager;
   
   public class UnionSetApplyView extends BasicView
   {
      
      private var toggle:MovieClip;
      
      private var txtLevel:TextField;
      
      private var txtPower:TextField;
      
      public function UnionSetApplyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         this.moduleName = "union";
         mainPanel = getMovieClip("union_setApply");
         this.addChild(mainPanel);
         txtLevel = TextManager.createInputTextField(450,228,80,23,"none",16);
         txtPower = TextManager.createInputTextField(450,269,80,23,"none",16);
         txtLevel.maxChars = 3;
         txtPower.maxChars = 7;
         txtLevel.restrict = "0-9";
         txtPower.restrict = "0-9";
         this.addChild(txtLevel);
         this.addChild(txtPower);
         toggle = this.getMc("toggle");
         toggle.buttonMode = true;
         toggle.addEventListener("click",onClick);
      }
      
      override protected function render() : void
      {
         super.render();
         var _loc1_:Object = UnionModelManager.getIns().unionData.setting;
         if(_loc1_.applyJoinAtkPoint)
         {
            txtPower.text = String(_loc1_.applyJoinAtkPoint);
         }
         if(_loc1_.applyJoinLevel)
         {
            txtLevel.text = String(_loc1_.applyJoinLevel);
         }
         if(_loc1_.applyJoinAutoIn)
         {
            toggle.gotoAndStop(1 + _loc1_.applyJoinAutoIn);
         }
         var _loc2_:TextField = this.createTextField(305,415,316,23,"center",16,0,false);
         _loc2_.text = "需要消耗个人贡献：" + UnionModelManager.getIns().unionConfigVo.changeDevote;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         toggle.gotoAndStop(3 - toggle.currentFrame);
      }
      
      public function get hasChange() : Boolean
      {
         var _loc1_:Object = UnionModelManager.getIns().unionData.setting;
         var _loc2_:Boolean = _loc1_.applyJoinAtkPoint == txtPower.text;
         var _loc4_:Boolean = _loc1_.applyJoinLevel == txtLevel.text;
         var _loc3_:Boolean = _loc1_.applyJoinAutoIn == toggle.currentFrame - 1;
         if(_loc2_ && _loc4_ && _loc3_)
         {
            this.alert(0,"未做任何修改");
            return false;
         }
         return true;
      }
      
      public function get param() : Object
      {
         return {"setting":{
            "applyJoinAtkPoint":Number(txtPower.text),
            "applyJoinLevel":Number(txtLevel.text),
            "applyJoinAutoIn":toggle.currentFrame - 1
         }};
      }
   }
}

