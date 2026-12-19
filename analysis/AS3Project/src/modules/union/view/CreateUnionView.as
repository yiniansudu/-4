package modules.union.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   
   public class CreateUnionView extends UnionBasicView
   {
      
      private var nameTxt:TextField;
      
      private var describeTxt:TextField;
      
      private var warnText:TextField;
      
      public function CreateUnionView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         mainPanel = getMovieClip("create_union");
         nameTxt = CreateComponent.createTextField(326,262,272,27,"none",20,16777113);
         nameTxt.selectable = true;
         nameTxt.mouseEnabled = true;
         nameTxt.type = "input";
         nameTxt.maxChars = 6;
         mainPanel.addChild(nameTxt);
         describeTxt = CreateComponent.createTextField(300,300,328,30,"center",20);
         mainPanel.addChild(describeTxt);
         describeTxt.text = "创建联盟需要消耗【" + ItemVoManager.getIns().getPropName(CommonConfig.createUnionProp) + "】";
         warnText = CreateComponent.createTextField(302,330,328,30,"center",14,16711680);
         mainPanel.addChild(warnText);
         warnText.text = "联盟每天会消耗一定资金，若资金连续两天为0，联盟将被冻结。";
         mainPanel.btn_qd.addEventListener("click",onClick);
         mainPanel.btn_qx.addEventListener("click",onClick);
      }
      
      override protected function render() : void
      {
         super.render();
         this.addChild(mainPanel);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(mainPanel)
         {
            if(param1.currentTarget == mainPanel.btn_qd)
            {
               if(checkNameSame(nameTxt.text))
               {
                  CreateComponent.createAutoWarnBar("不能创建同名联盟",3,66);
               }
               else
               {
                  this.newDispatchEvent("sure",nameTxt.text);
               }
            }
            else if(param1.currentTarget == mainPanel.btn_qx)
            {
               this.newDispatchEvent("CLOSE_MAIN");
            }
         }
      }
      
      private function checkNameSame(param1:String) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:Array = UnionModelManager.getIns().unionList;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_ && _loc3_.name == param1)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      override public function dispose() : void
      {
         mainPanel.btn_qd.removeEventListener("click",onClick);
         mainPanel.btn_qx.removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

