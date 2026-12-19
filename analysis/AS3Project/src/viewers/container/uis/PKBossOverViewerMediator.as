package viewers.container.uis
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.Font;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.BattleModelManager;
   import models.vo.RequestVO;
   import modules.union.model.UnionModelManager;
   import modules.utils.MaterialManager;
   import modules.utils.buff.IconBasic;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PKBossOverViewerMediator extends Mediator
   {
      
      public static const NAME:String = "PKBossOverViewerMediator";
      
      private var _mc:MovieClip;
      
      private var win:Boolean;
      
      private var res:Object;
      
      public function PKBossOverViewerMediator(param1:Object, param2:Boolean, param3:Object = null)
      {
         this.res = param3;
         this.win = param2;
         this._mc = param1 as MovieClip;
         super("PKBossOverViewerMediator",param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return super.listNotificationInterests();
      }
      
      override public function onRegister() : void
      {
         var _loc2_:RequestVO = null;
         super.onRegister();
         var _loc1_:Class = MaterialManager.getIns().getClass("Font1");
         Font.registerFont(_loc1_);
         this._mc.btn_go.addEventListener("click",onGo);
         if(!res)
         {
            _loc2_ = new RequestVO("scene.leagueBossHandler.getLeagueBossRewardInfo",null,onGetReward);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else
         {
            BattleModelManager.getIns().pkLegBossVO.buildReward(res);
            buildUI();
         }
      }
      
      private function onGetReward(param1:Object) : void
      {
         SimpleTextLog.getIns().log("===============getLeagueBossRewardInfo",JSON.stringify(param1));
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            BattleModelManager.getIns().pkLegBossVO.buildReward(param1);
            buildUI();
            UnionModelManager.getIns().personData.isCanGetBossReward = 1;
            UnionModelManager.getIns().unionData.leagueBossStatus = 2;
         }
      }
      
      private function buildUI() : void
      {
         var _loc2_:Class = null;
         var _loc12_:int = 0;
         var _loc15_:Object = null;
         var _loc14_:MovieClip = null;
         var _loc13_:Class = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc9_:int = 0;
         var _loc3_:Object = null;
         var _loc6_:MovieClip = null;
         var _loc10_:TextField = null;
         var _loc1_:IconBasic = null;
         var _loc7_:Array = BattleModelManager.getIns().pkLegBossVO.Reward;
         var _loc11_:Number = 199;
         var _loc8_:Number = 100;
         _loc12_ = 0;
         while(_loc12_ < _loc7_.length)
         {
            _loc15_ = _loc7_[_loc12_];
            if(_loc15_.type == 1 && _loc15_.items.length > 0)
            {
               _loc2_ = AssetManager.getIns().getClass("ui4001","reward1");
            }
            else if(_loc15_.type == 2 && _loc15_.items.length > 0)
            {
               _loc2_ = AssetManager.getIns().getClass("ui4001","reward2");
            }
            else if(_loc15_.type == 3 && _loc15_.items.length > 0)
            {
               _loc2_ = AssetManager.getIns().getClass("ui4001","reward3");
            }
            if(_loc2_)
            {
               _loc14_ = new _loc2_();
               _loc14_.mouseEnabled = _loc14_.mouseChildren = false;
               _loc14_.cacheAsBitmap = true;
               _loc14_.x = _loc11_;
               _loc14_.y = _loc8_;
               this._mc.addChild(_loc14_);
               _loc8_ += 115;
               if(_loc15_.type == 2)
               {
                  _loc14_.txt_name.text = "你的伤害排名第" + BattleModelManager.getIns().pkLegBossVO.MyRankInd + "，将获得以下奖励：";
               }
               else if(_loc15_.type == 3)
               {
                  _loc14_.txt_name.text = "你一共造成" + BattleModelManager.getIns().pkLegBossVO.playerCurrentDamage + "伤害，将获得以下奖励:";
               }
               _loc13_ = AssetManager.getIns().getClass("ui4001","rewarditem");
               _loc4_ = 15;
               _loc5_ = 48;
               _loc9_ = 0;
               while(_loc9_ < _loc15_.items.length)
               {
                  _loc3_ = _loc15_.items[_loc9_];
                  _loc6_ = new _loc13_();
                  _loc14_.addChild(_loc6_);
                  _loc6_.x = _loc4_;
                  _loc6_.y = _loc5_;
                  _loc4_ += 176;
                  _loc10_ = buildText(_loc6_.txt_1);
                  _loc10_.text = _loc3_.name + "x" + _loc3_.num;
                  _loc6_.addChild(_loc10_);
                  _loc1_ = new IconBasic(_loc3_.picUrl);
                  _loc1_.x = _loc1_.y = 3;
                  _loc6_.addChild(_loc1_);
                  _loc9_++;
               }
            }
            _loc12_++;
         }
      }
      
      private function buildText(param1:TextField) : TextField
      {
         var _loc3_:TextField = new TextField();
         _loc3_.autoSize = "left";
         _loc3_.embedFonts = true;
         _loc3_.selectable = false;
         var _loc4_:TextFormat = new TextFormat();
         _loc4_.font = "FZCuYuan-M03S";
         _loc4_.size = 18;
         _loc4_.color = 16777215;
         _loc3_.defaultTextFormat = _loc4_;
         var _loc2_:GlowFilter = new GlowFilter(0,1,3,3,4);
         _loc3_.filters = [_loc2_];
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         param1.visible = false;
         return _loc3_;
      }
      
      protected function onGo(param1:MouseEvent) : void
      {
         facade.sendNotification("cmdRequestServer",new RequestVO(BattleModelManager.getLeagueBossRoute("league.leagueHandler.leaveLeagueBossRoom","scene.leagueBossNewHandler.exitLeagueBoss"),{}));
         facade.removeMediator("PKBossOverViewerMediator");
         if(false)
         {
            facade.sendNotification("cmdCreateBattle",1004,"CMD_CREATE_UNION_BOSS");
         }
         else
         {
            facade.sendNotification("cmdGoToTown");
         }
      }
      
      override public function onRemove() : void
      {
         if(this._mc && this._mc.parent && this._mc.parent.contains(this._mc))
         {
            this._mc.parent.removeChild(this._mc);
            this._mc = null;
         }
         super.onRemove();
      }
   }
}

