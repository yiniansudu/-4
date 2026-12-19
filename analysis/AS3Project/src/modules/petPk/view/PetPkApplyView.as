package modules.petPk.view
{
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.petPk.model.PetPkModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class PetPkApplyView extends BasicView
   {
      
      private var bmsjTxt:TextField;
      
      private var cssjTxt:TextField;
      
      private var bmrsTxt:TextField;
      
      private var mcBtn:McButton;
      
      public function PetPkApplyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "petPk";
         mainPanel = getMovieClip("apply_panel");
         this.addChild(mainPanel);
         mcBtn = createMcButton("btn_bm",mainPanel);
         shopText();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("apply");
      }
      
      public function update() : void
      {
         if(PetPkModelManager.getIns().userArenaInfo.isApply == 1)
         {
            mcBtn.removeEvent();
            mcBtn.buttonmc.gotoAndStop(4);
            mcBtn.isButtonModel = true;
            mcBtn.newRemoveEventListener("event-down",onMoonHandler);
         }
      }
      
      public function shopText() : void
      {
         bmsjTxt = CreateComponent.createTextField(325,180,515,28,"center",20,16768512,true);
         this.addChild(bmsjTxt);
         cssjTxt = CreateComponent.createTextField(325,222,515,28,"center",20,16768512,true);
         this.addChild(cssjTxt);
         bmrsTxt = CreateComponent.createTextMultiline(325,281,545,100,"none",20,16750080,true);
         this.addChild(bmrsTxt);
         var _loc1_:GlowFilter = new GlowFilter(0,1,5,5,5);
         bmsjTxt.filters = [_loc1_];
         cssjTxt.filters = [_loc1_];
         bmrsTxt.filters = [_loc1_];
         bmsjTxt.text = "报名时间：星期六早上10:00至周日晚上22:00";
         cssjTxt.text = "参赛时间：下周一凌晨00:00至周日23:00";
         bmrsTxt.text = "报名前10万人，进入排行榜。（10万人之后，没有报上名的玩家可以发起挑战，有斗宠积分奖励，但不获得功勋，也没有排名）";
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

