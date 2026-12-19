package modules.bless.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.BlessVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.bless.model.BlessModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   
   public class BlessBuffView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      public var blessVo:BlessVo;
      
      protected var propBody:PropBody;
      
      protected var txt1:TextField;
      
      protected var txt2:TextField;
      
      protected var fm:int;
      
      public function BlessBuffView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "bless";
         mainPanel = getMovieClip("buff_panel");
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         propMessage = createPropBodyMessage(446,269,1);
         createText();
         createProp();
      }
      
      private function createText() : void
      {
         txt1 = CreateComponent.createTextField(283,358,376,27,"center",20);
         txt2 = CreateComponent.createTextMultiline(252,395,460,55,"none",20,16763955);
         this.addChild(txt1);
         this.addChild(txt2);
      }
      
      protected function updateTxt() : void
      {
         var _loc1_:String = null;
         if(blessVo.propId != -1)
         {
            _loc1_ = BlessModelManager.getIns().getName();
            txt1.text = "消耗" + blessVo.num + "个圣兽之力，祈求" + _loc1_ + "守护";
         }
         else
         {
            maxLevel();
         }
         txt2.text = blessVo.describe1;
      }
      
      protected function maxLevel() : void
      {
         if(propBody)
         {
            propBody.visible = false;
         }
         getBtn("btn_send").visible = false;
         if(txt2)
         {
            this.removeChild(txt2);
            txt2 = CreateComponent.createTextField(252,395,460,55,"center",20,16763955);
            this.addChild(txt2);
         }
         txt2.text = blessVo.describe1;
      }
      
      protected function createProp() : void
      {
         updateProp();
         updateTxt();
      }
      
      public function update() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:ItemVo = propBody.prop.itemVo;
         var _loc1_:int = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(_loc3_.id);
         if(fm > _loc1_)
         {
            _loc2_ = 16711680;
            btnIsMouseEnabled(getBtn("btn_send"),false);
         }
         else
         {
            _loc2_ = 16777215;
            btnIsMouseEnabled(getBtn("btn_send"),true);
         }
         propBody.addFenShu(_loc1_ + "/" + fm,_loc2_);
      }
      
      public function updateProp() : void
      {
         blessVo = BlessModelManager.getIns().blessVo;
         var _loc1_:ItemVo = new ItemVo();
         _loc1_.id = blessVo.propId;
         if(propBody)
         {
            removePropBodyAll(propMessage);
            propBody.removeProp();
         }
         propBody = propMessage.propBodys[0];
         propBody.addPropByItemVo(_loc1_);
         addPropBodyEvent(propMessage);
         fm = blessVo.num;
         addPropBodyEvent(propMessage);
         update();
         updateTxt();
      }
      
      public function get data() : Object
      {
         return {"id":blessVo.id};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

