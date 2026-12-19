package modules.magicweaponItemDrop.view
{
   import flash.text.TextField;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.vo.module.MagicweaponItemDropVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MItemDropView extends BasicView
   {
      
      private var txtTitle:TextField;
      
      private var txtNum:TextField;
      
      private var propMessage:PropMessage;
      
      private var btnFight:McMoreButton;
      
      private var num:int;
      
      private var levVo:LevelConfigVO;
      
      private var iconLoad:IconLoad;
      
      public var vo:MagicweaponItemDropVo;
      
      public function MItemDropView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("npc_panel");
         super.render();
         txtTitle = this.createtTitleTextMultiline(361,193,184,90,"",0,18,16777215,true);
         txtNum = this.createTextField(580,298,158,26,"center",18,16770048,true);
         propMessage = this.createPropBodyMessage(0,0,3);
         var _loc1_:PropBody = propMessage.propBodys[0];
         _loc1_.x = 423;
         _loc1_.y = 310;
         var _loc2_:Array = [propMessage.propBodys[1],propMessage.propBodys[2]];
         Unify.displayRank(_loc2_,2,13,0,592,215);
         btnFight = this.createMcMoreButton("btnFight");
         iconLoad = new IconLoad();
         this.getMc("container").addChild(iconLoad);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:PropBody = null;
         this.vo = param1 as MagicweaponItemDropVo;
         this.removePropBodyAll(propMessage);
         Unify.hide(propMessage.array);
         var _loc2_:Array = [this.vo.itemId];
         _loc2_ = _loc2_.concat(this.vo.equips.split(";"));
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = propMessage.propBodys[_loc4_];
            _loc3_.addPropByItemVo(new ItemVo(_loc2_[_loc4_],0));
            _loc3_.visible = true;
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage);
         levVo = LevelModelManager.getIns().getLevelByID(param1.dungeonId);
         num = levVo.remainNum;
         txtNum.text = Unify.tip(368,num);
         if(num == 0)
         {
            txtNum.text = Unify.tip(372);
         }
         btnFight.currentPage = num == 0 ? 1 : 0;
         iconLoad.removeIcon();
         iconLoad.type = "npc";
         iconLoad.load(this.vo.iconId);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         sendMessage();
      }
      
      private function sendMessage() : void
      {
         newDispatchEvent("event-click",vo);
      }
   }
}

