package modules.activityAlone.view
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.MovieClip;
   import models.vo.module.ItemVoManager;
   import modules.utils.LayoutManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class FightMonkey extends CommonDifficulty
   {
      
      public function FightMonkey()
      {
         super();
      }
      
      override protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("fightMonkey");
      }
      
      override protected function setView() : void
      {
         initView();
      }
      
      private function devLocal_createProp() : void
      {
         propMessage = this.createPropBodyMessage(0,0,4);
         LayoutManager.displayRankPart(propMessage.array,[2,2,30,0,258,415],[2,2,30,0,548,415]);
         setTwoId(885,886);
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
         setConfigVo(885);
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(382,338,188,25,"center",18,16776960,true);
         this.createTitleText(343,555,252,"",274,"center",20,16777215,true);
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
         var _loc3_:String = AssetsURL.getCartoonUrl(vo.url);
         AssetManager.getIns().loadAsset(_loc3_,"swf",onLoadComplete);
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc3_:AssetItem = null;
         var _loc2_:MovieClip = null;
         if(this.parent)
         {
            _loc3_ = rest[0];
            _loc2_ = _loc3_.loaderInfo.loader.content as MovieClip;
            this.getMc("container").addChild(_loc2_);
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
            goShopHandler(18);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

