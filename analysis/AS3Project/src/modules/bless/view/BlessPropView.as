package modules.bless.view
{
   import models.vo.players.ItemVo;
   import modules.bless.model.BlessModelManager;
   
   public class BlessPropView extends BlessBuffView
   {
      
      public function BlessPropView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "bless";
         mainPanel = getMovieClip("prop_panel");
      }
      
      override protected function createProp() : void
      {
         updateProp();
      }
      
      override protected function updateTxt() : void
      {
         var _loc1_:String = null;
         if(blessVo.evolveProp != -1)
         {
            _loc1_ = BlessModelManager.getIns().getName();
            txt1.text = "消耗" + blessVo.evolveNum + "个" + _loc1_ + "圣石，进阶" + _loc1_ + "守护";
         }
         else
         {
            txt1.text = "";
            maxLevel();
         }
         txt2.text = blessVo.describe2;
      }
      
      override public function updateProp() : void
      {
         var _loc1_:ItemVo = null;
         blessVo = BlessModelManager.getIns().blessVo;
         if(blessVo && blessVo.evolveProp != -1)
         {
            _loc1_ = new ItemVo();
            _loc1_.id = blessVo.evolveProp;
            if(propBody)
            {
               removePropBodyAll(propMessage);
               propBody.removeProp();
            }
            propBody = propMessage.propBodys[0];
            propBody.addPropByItemVo(_loc1_);
            addPropBodyEvent(propMessage);
            fm = blessVo.evolveNum;
            addPropBodyEvent(propMessage);
            update();
         }
         updateTxt();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

