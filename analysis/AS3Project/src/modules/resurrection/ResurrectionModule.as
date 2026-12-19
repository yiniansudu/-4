package modules.resurrection
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class ResurrectionModule extends ModuleBasic
   {
      
      private var propBody:PropBody;
      
      private var txtNum:TextField;
      
      public function ResurrectionModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "resurrection";
         mainContent = getMovieClip("mc_fh");
         this.addChild(mainContent);
         addProp();
         addText();
      }
      
      private function addText() : void
      {
         mainContent.txt_sl.text = "" + UserModelManager.getIns().getCurretPlayerInfo().pMode;
      }
      
      private function addProp() : void
      {
         var _loc2_:Object = null;
         propBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
         propBody.x = 287.5;
         propBody.y = 232;
         mainContent.addChild(propBody);
         var _loc1_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(CommonConfig.resurrectionItem);
         if(!_loc1_)
         {
            _loc1_ = new ItemVo();
            _loc2_ = ItemVoManager.getIns().getPropVoById(CommonConfig.resurrectionItem).cloneToObject();
            _loc1_.buildFromObject(_loc2_);
            _loc1_.count = 0;
         }
         propBody.addPropByItemVo(_loc1_);
         propBody.addFenShu(_loc1_.count + "");
         propBody.addEvent();
         propBody.newAddEventListener("mouseOver",onMouseHandler);
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         TipsManager.getIns().ShowPropTips(propBody.prop,propBody);
      }
      
      public function getMcChild(param1:String) : *
      {
         if(param1 == null)
         {
            return mainContent;
         }
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         propBody.removeEvent();
         propBody.newRemoveEventListener("mouseOver",onMouseHandler);
         propBody.removeFromParent(true);
         propBody = null;
         super.destroy();
      }
   }
}

