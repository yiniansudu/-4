package modules.resurrection
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import controllers.team2.TeamHorseModelManager;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.RecordNewManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.ApplicationFacade;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import viewers.container.BattleMap;
   import viewers.container.layers.UILayer;
   import viewers.container.layers.UILayerMediator;
   
   public class ResurrectionTeamHorseBoss
   {
      
      private var mc:MovieClip;
      
      private var propBody:PropBody;
      
      private var textfield:TextField;
      
      private var isVip:Boolean;
      
      private var timer:Timer;
      
      public function ResurrectionTeamHorseBoss()
      {
         super();
         var _loc2_:String = ResourceManager.getIns().getAssetURLByName("teamhorseMission");
         var _loc1_:AssetItem = AssetManager.getIns().getAsset(_loc2_);
         if(!_loc1_)
         {
            AssetManager.getIns().loadAsset(_loc2_,"swf",onLoadUI);
         }
         else
         {
            this.onLoadUI(null);
         }
      }
      
      public function get facade() : ApplicationFacade
      {
         return ApplicationFacade.getInstance();
      }
      
      private function onLoadUI(... rest) : void
      {
         var _loc4_:AssetItem = AssetManager.getIns().getAssetByName("teamhorseMission");
         var _loc3_:Class = _loc4_.loaderInfo.applicationDomain.getDefinition("mc_fh") as Class;
         mc = new _loc3_();
         getUILayer().addChild(mc);
         var _loc2_:Shape = new Shape();
         _loc2_.graphics.beginFill(0,0);
         _loc2_.graphics.drawRect(0,0,1,1);
         _loc2_.width = 1200;
         _loc2_.height = 600;
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         mc.addChildAt(_loc2_,0);
         mc.x = 940 / 2;
         mc.y = 590 / 2;
         addProp();
         addText();
         onRegister();
      }
      
      private function addText() : void
      {
         mc.txt_sl.text = "1";
      }
      
      private function addProp() : void
      {
         var _loc2_:Object = null;
         propBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
         mc.mc_prop.addChild(propBody);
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
      
      private function getMcChild(param1:String) : *
      {
         return mc[param1];
      }
      
      public function onRegister() : void
      {
         var _loc2_:MovieClip = getMcChild("mc_p1");
         var _loc3_:MovieClip = getMcChild("mc_p2");
         var _loc1_:MovieClip = getMcChild("mc_normal");
         var _loc4_:MovieClip = getMcChild("mc_vip");
         SimpleTextLog.getIns().log("VipModelManager.getIns().resurrectionNum=" + VipModelManager.getIns().resurrectionNum);
         SimpleTextLog.getIns().log("BattleModelManager.getIns().resurrectionTime=" + BattleModelManager.getIns().resurrectionTime);
         if(VipModelManager.getIns().resurrectionNum > 0 && BattleModelManager.getIns().levelInfo.freeResurrection)
         {
            _loc1_.visible = false;
            _loc4_.txt_slvip.text = String(VipModelManager.getIns().resurrectionNum);
            isVip = true;
         }
         else
         {
            _loc4_.visible = false;
            isVip = false;
         }
         _loc3_.visible = false;
         textfield = _loc2_.txt_time;
         _loc2_.btn_fh.addEventListener("click",onSendMessage);
         _loc2_.btn_cancel.addEventListener("click",onSendMessage);
         _loc3_.btn_fh.addEventListener("click",onSendMessage);
         _loc3_.btn_cancel.addEventListener("click",onSendMessage);
         var _loc5_:MovieClip = getMcChild("mc_useTip");
         if(BattleModelManager.getIns().resurrectionTime < 0)
         {
            _loc5_.visible = false;
         }
         else
         {
            _loc5_.txt_num.text = BattleModelManager.getIns().resurrectionTime.toString();
         }
         textfield.mouseEnabled = false;
         timer = new Timer(1000,10);
         timer.addEventListener("timer",onTime);
         timer.addEventListener("timerComplete",onTimeC);
         timer.start();
      }
      
      private function removeTimer() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onTime);
            timer.removeEventListener("timerComplete",onTimeC);
         }
         timer = null;
      }
      
      protected function onTimeC(param1:TimerEvent) : void
      {
         TeamHorseModelManager.getIns().sendMeDead();
         this.destroy();
      }
      
      private function onTime(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.currentTarget as Timer;
         if(textfield)
         {
            textfield.text = "(" + (_loc2_.repeatCount - _loc2_.currentCount) + ")";
         }
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_cancel":
               this.onTimeC(null);
               break;
            case "btn_fh":
               this.mc.mouseEnabled = this.mc.mouseChildren = false;
               sendRevive();
               break;
            case "btn_fh1":
            case "btn_fh2":
         }
      }
      
      private function sendRevive() : void
      {
         var _loc1_:RequestVO = null;
         if(isVip)
         {
            _loc1_ = new RequestVO("scene.playerFourthHandler.resurgence",{
               "useNum":1,
               "pNum":1
            },backFunctionVip);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
         else
         {
            _loc1_ = new RequestVO("scene.playerHandler.useItem1",{
               "useNum":1,
               "itemId":CommonConfig.resurrectionItem,
               "pNum":1
            },backFunction);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         if(param1.hasOwnProperty("code"))
         {
            if(param1.code == 200)
            {
               _loc2_ = new UpdateVo();
               _loc2_.type = 2;
               _loc2_.itemId = param1.itemId;
               _loc2_.num = param1.useNum;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
               reVive(1);
               return;
            }
         }
         facade.sendNotification("cmdMissionComplete",{"result":0});
      }
      
      private function backFunctionVip(param1:Object) : void
      {
         if(param1.hasOwnProperty("code"))
         {
            if(param1.code == 200)
            {
               if(param1.hasOwnProperty("resurgenceNum"))
               {
                  RecordNewManager.getIns().resurgenceNum = param1.resurgenceNum;
               }
               if(param1.isFree)
               {
                  if(param1.pNum == 1)
                  {
                     reVive(1);
                  }
                  return;
               }
            }
         }
         facade.sendNotification("cmdMissionComplete",{"result":0});
      }
      
      private function reVive(param1:int) : void
      {
         BattleModelManager.getIns().resurrectionTime = BattleModelManager.getIns().resurrectionTime - 1;
         var _loc2_:UserVO = BattleMap.Ins.player1.userVo;
         var _loc4_:int = _loc2_.getCurrentUVO().x;
         var _loc3_:int = _loc2_.getCurrentUVO().y;
         if(_loc3_ != -1)
         {
            _loc3_ -= 10;
         }
         _loc2_.x = _loc4_;
         _loc2_.y = _loc3_;
         _loc2_ = _loc2_.getCurrentUVO();
         _loc2_.x = _loc4_;
         _loc2_.y = _loc3_;
         _loc2_.onStart();
         _loc2_.onBattle();
         if(_loc2_.parent)
         {
            _loc2_.parent.x = _loc4_;
            _loc2_.parent.y = _loc3_;
            _loc2_.parent.onStart();
            _loc2_.parent.onBattle();
         }
         else if(_loc2_.children)
         {
            _loc2_.children.x = _loc4_;
            _loc2_.children.y = _loc3_;
            _loc2_.children.onStart();
            _loc2_.children.onBattle();
         }
         else if(_loc2_.children2)
         {
            _loc2_.children2.x = _loc4_;
            _loc2_.children2.y = _loc3_;
            _loc2_.children2.onStart();
            _loc2_.children2.onBattle();
         }
         if(!(_loc4_ == -1 && _loc3_ == -1))
         {
            BattleMap.Ins.createPlayer1(_loc2_,param1,false);
            BattleMap.Ins.checkResetBattleItem();
            BuffModelManager.getIns().createBuff([1000301],null,0,_loc2_);
            facade.sendNotification(Const.NF_UPDATE_KEY_SET,_loc2_);
         }
         this.destroy();
      }
      
      public function destroy() : void
      {
         removeTimer();
         if(mc.parent && mc.parent.contains(mc))
         {
            mc.parent.removeChild(mc);
         }
         propBody.removeEvent();
         propBody.newRemoveEventListener("mouseOver",onMouseHandler);
         propBody.removeFromParent(true);
         propBody = null;
      }
      
      public function getUILayer() : UILayer
      {
         var _loc1_:UILayerMediator = ApplicationFacade.getInstance().retrieveMediator("UILayerMediator") as UILayerMediator;
         return _loc1_.getViewComponent() as UILayer;
      }
   }
}

