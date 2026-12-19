package modules.activityAlone.view
{
   import models.vo.module.ItemVoManager;
   import modules.utils.LayoutManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class FightGm extends CommonDifficulty
   {
      
      public function FightGm()
      {
         super();
      }
      
      override protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("fightGm");
      }
      
      override protected function setView() : void
      {
         initView();
      }
      
      private function devLocal_createProp() : void
      {
         propMessage = this.createPropBodyMessage(0,0,4);
         LayoutManager.displayRankPart(propMessage.array,[2,2,25,0,214,277],[2,2,25,0,426,277]);
         setTwoId(674,675);
         addPropBodyEvent(propMessage);
      }
      
      override protected function initView() : void
      {
         initText();
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         if(mainPanel["btnShop"])
         {
            btnShop = mainPanel["btnShop"];
            btnShop.addEventListener("click",onClick);
         }
         btnFight0 = createMcMoreButton("btnFight_0");
         btnFight1 = createMcMoreButton("btnFight_1");
         devLocal_createProp();
         setConfigVo(674);
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(293,500,188,25,"center",18,16776960,true);
         this.createTitleText(195,414,178,"",196,"center",16);
         this.createTitleText(409,414,178,"",197,"center",16);
         this.createTitleText(682,517,240,"",198,"center",20,16478720,true);
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getActivityById(param1);
         var _loc2_:int = getDungeonId(0);
         txtNum.text = "今日剩余挑战次数：" + remainNum;
         _data = {
            "remain":remainNum,
            "id":_loc2_
         };
         if(remainNum == 0)
         {
            btnFight0.currentPage = 1;
            btnFight1.currentPage = 1;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:McMoreButton = param1.currentTarget as McMoreButton;
         var _loc2_:int = int(_loc3_.buttonmc.name.split("_")[1]);
         _data.id = getDungeonId(_loc2_);
         _data["YB"] = getTicket(_loc2_);
         callGoFight();
      }
      
      override public function callGoShop() : void
      {
         if(Boolean(goShopHandler))
         {
            goShopHandler(14);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

