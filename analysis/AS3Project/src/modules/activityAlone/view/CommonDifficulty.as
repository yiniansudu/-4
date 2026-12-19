package modules.activityAlone.view
{
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class CommonDifficulty extends ActivtiyAloneBasic implements IActivityAlone
   {
      
      protected var btnFight0:McMoreButton;
      
      protected var btnFight1:McMoreButton;
      
      protected var vo1:ActivityVo;
      
      protected var vo2:ActivityVo;
      
      public function CommonDifficulty()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.setMainPanel();
         super.render();
         this.setView();
      }
      
      protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("bullKing");
      }
      
      override protected function initView() : void
      {
         super.initView();
         btnFight0 = createMcMoreButton("btnFight_0");
         btnFight1 = createMcMoreButton("btnFight_1");
      }
      
      protected function setView() : void
      {
         initView();
         setConfigVo(674);
         createProp();
         this.createTitleText(692,540,255,"",370,"left",20,16776960,true);
         this.createTitleText(628,455,154,"",778,"center",14);
         this.setIconLoad(403,155);
      }
      
      protected function setIconLoad(param1:int, param2:int) : void
      {
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         _data.id = getDungeonId(int(_loc2_.buttonmc.name.split("_")[1]));
         callGoFight();
      }
      
      protected function get remainNum() : int
      {
         var _loc1_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo1.dungeonId);
         var _loc3_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(vo2.dungeonId);
         Unify.log(_loc1_.dailyCountMax + "," + _loc1_.dailyCount + "," + _loc3_.dailyCount);
         var _loc2_:int = _loc1_.dailyCountMax - _loc1_.dailyCount - _loc3_.dailyCount;
         return _loc2_ <= 0 ? 0 : _loc2_;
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
         this.addTip();
      }
      
      protected function createProp() : void
      {
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc4_:int = int(vo.itemIds.length);
         propMessage = this.createPropBodyMessage(0,0,_loc4_,_loc4_);
         var _loc1_:int = Math.floor(_loc4_ / 2);
         var _loc2_:int = Math.ceil(_loc4_ / 2);
         LayoutManager.displayRankPart(propMessage.array,[_loc1_,_loc1_,2,0,404,290],[_loc2_,_loc2_,2,0,404,401]);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = new ItemVo(vo.itemIds[_loc5_],0);
            propMessage.propBodys[_loc5_].addPropByItemVo(_loc3_);
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(458,491,188,25,"left",18,16776960,true);
      }
      
      protected function setTwoId(param1:int, param2:int) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:ItemVo = null;
         vo1 = ItemVoManager.getIns().getActivityById(param1);
         vo2 = ItemVoManager.getIns().getActivityById(param2);
         if(propMessage)
         {
            _loc3_ = vo1.itemIds;
            _loc3_ = _loc3_.concat(vo2.itemIds);
            _loc5_ = int(_loc3_.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc4_ = new ItemVo();
               _loc4_.id = _loc3_[_loc6_];
               if(_loc6_ < propMessage.propBodys.length)
               {
                  propMessage.propBodys[_loc6_].addPropByItemVo(_loc4_);
               }
               _loc6_++;
            }
         }
      }
      
      override protected function getDungeonId(param1:int) : int
      {
         return param1 == 0 ? vo1.dungeonId : vo2.dungeonId;
      }
      
      public function getTicket(param1:int) : int
      {
         return param1 == 0 ? vo1.challengeAgainPointTicket : vo2.challengeAgainPointTicket;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

