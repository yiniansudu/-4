package viewers.container.uis
{
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.ActivityTaskManager;
   import models.managers.DateModelManager;
   import models.managers.LoginRewardOtherManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LandingRewardVo;
   import models.vo.module.RechargeAddVo;
   import models.vo.module.SafeLevVo;
   import modules.activity.model.ActivityModelManager;
   import modules.dailyTask.model.DailyTaskManager;
   import modules.landingReward15.model.LR15Manager;
   import modules.signIn.SignInModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ToolRightBarMediator extends Mediator
   {
      
      public static const NAME:String = "RightBarMediator";
      
      private var gameLiveVo:ActivityVo;
      
      public function ToolRightBarMediator(param1:Object)
      {
         super("RightBarMediator",param1);
      }
      
      public function get viewer() : ToolRightBarViewer
      {
         return getViewComponent() as ToolRightBarViewer;
      }
      
      override public function onRegister() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         super.onRegister();
         _loc2_ = 0;
         while(_loc2_ < viewer.rightTool.numChildren)
         {
            _loc1_ = viewer.rightTool.getChildAt(_loc2_) as SimpleButton;
            if(_loc1_)
            {
               _loc1_.addEventListener("click",onClick);
            }
            _loc2_++;
         }
      }
      
      private function update() : void
      {
         LocalHold.showMsg("七日签到: checkSevenDayBtn();");
         LocalHold.showMsg("活动检查: checkActivity();");
         checkShouChongBtn();
         checkBtnLight();
         checkBtnHideShow();
         viewer.updatebtn();
         this.doSafeLev2();
      }
      
      private function doSafeLev2() : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:SafeLevVo = null;
         var _loc1_:String = null;
         if(RecordNewManager.getIns().safeLev == 2)
         {
            if(viewer)
            {
               _loc2_ = Unify.vos("SafeLev.xml");
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  _loc3_ = _loc2_[_loc4_];
                  _loc1_ = _loc3_.content;
                  viewer.removeBtn(_loc1_);
                  viewer.setBtnLight({
                     "state":"remove",
                     "type":_loc1_
                  });
                  _loc4_++;
               }
            }
            viewer.updatebtn();
         }
      }
      
      private function checkBtnHideShow() : void
      {
         var _loc3_:Boolean = false;
         var _loc1_:String = null;
         var _loc2_:Object = RecordNewManager.getIns().activeList;
         if(_loc2_)
         {
            _loc3_ = Boolean(_loc2_.hasOwnProperty(586));
            _loc1_ = "antiAddiction";
            if(_loc3_)
            {
               viewer.removeBtn2(_loc1_);
            }
            else
            {
               viewer.pushBtn2(_loc1_);
            }
         }
      }
      
      private function checkActivity() : void
      {
         var _loc4_:Boolean = false;
         var _loc3_:int = 0;
         var _loc1_:String = null;
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.rechargeClient);
         if(_loc4_)
         {
            viewer.pushBtn("btn_czhk");
         }
         else
         {
            viewer.removeBtn("btn_czhk");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(484);
         if(_loc4_)
         {
            viewer.pushBtn2("btn_zqlb");
         }
         else
         {
            viewer.removeBtn2("btn_zqlb");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(513);
         if(_loc4_)
         {
            viewer.pushBtn2("btn_qdlb");
         }
         else
         {
            viewer.removeBtn2("btn_qdlb");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(480);
         if(_loc4_)
         {
            viewer.pushBtn2("dailyTask");
         }
         else
         {
            viewer.removeBtn2("dailyTask");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.schoolOpenId);
         if(_loc4_)
         {
            viewer.pushBtn2("giftBag");
         }
         else
         {
            viewer.removeBtn2("giftBag");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.autumnGiftId);
         if(_loc4_)
         {
            viewer.pushBtn2("autumnGift");
         }
         else
         {
            viewer.removeBtn2("autumnGift");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(LR15Manager.getIns().helpVo.activityId);
         if(_loc4_)
         {
            viewer.pushBtn2("landingReward15");
         }
         else
         {
            viewer.removeBtn2("landingReward15");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.milSoulId);
         if(_loc4_)
         {
            viewer.pushBtn("btn_bwlh");
         }
         else
         {
            viewer.removeBtn("btn_bwlh");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.summerHoliday);
         if(_loc4_)
         {
            viewer.pushBtn("btn_fwsj");
         }
         else
         {
            viewer.removeBtn("btn_fwsj");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.summerGift);
         if(_loc4_ && !SignInModelManager.getIns().isAllGet)
         {
            viewer.pushBtn("btn_sjljs");
         }
         else
         {
            viewer.removeBtn("btn_sjljs");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(605);
         if(_loc4_)
         {
            viewer.pushBtn("thank_day");
         }
         else
         {
            viewer.removeBtn("thank_day");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.qingMingGiftId);
         if(_loc4_)
         {
            viewer.pushBtn("qingmingGift");
         }
         else
         {
            viewer.removeBtn("qingmingGift");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.liuyiGiftId);
         if(_loc4_)
         {
            viewer.pushBtn("liuyiGift");
         }
         else
         {
            viewer.removeBtn("liuyiGift");
         }
         _loc4_ = ActivityModelManager.getIns().activityIsOpenById(CommonConfig.shuQiJiaYouId);
         if(_loc4_)
         {
            viewer.pushBtn2("shuQiJiaYou");
         }
         else
         {
            viewer.removeBtn2("shuQiJiaYou");
         }
         oldPlayerReturn();
         var _loc2_:Array = ["btn_vip","landingReward15"];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = String(_loc2_[_loc3_]);
            if(viewer.hasInBtnNames(_loc1_))
            {
               checkLight(_loc1_);
            }
            _loc3_++;
         }
      }
      
      private function oldPlayerReturn() : void
      {
         viewer.removeBtn2("oldPlayer");
         updateLight("oldPlayer",false);
         var _loc2_:Object = Unify.currPlayer.oldPlayerReturn;
         if(_loc2_)
         {
            if(_loc2_.expiredTime > GameData.time)
            {
               viewer.pushBtn2("oldPlayer");
               checkLight("oldPlayer");
            }
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc2_:String = _loc3_.name;
         switch(_loc2_)
         {
            case "btn_zslb":
               Unify.openWebByUrl(CommonConfig.zhuanshulibao);
               break;
            case "btn_qdlb":
               Unify.openWebByUrl(CommonConfig.qiandaolibao);
               break;
            case "btn_sj":
               onClickWorld();
               break;
            case "btn_shouchong":
               facade.sendNotification("CMD_CREATE_RECHARGE",1);
               break;
            case "btn_vip":
               facade.sendNotification("CMD_CREATE_MODULE",null,"vip2");
               break;
            case "btn_qtdl":
               facade.sendNotification("CMD_CREATE_LOGINGIFT");
               break;
            case "btn_czhk":
               facade.sendNotification("CMD_CREATE_RECHARGE",5);
               break;
            case "btn_yxzb":
               facade.sendNotification("CMD_CREATE_MODULE",null,"gameLive");
               break;
            case "btn_bwlh":
               facade.sendNotification("CMD_CREATE_MILLION");
               setLightByName(_loc2_);
               break;
            case "btn_wyqd":
               facade.sendNotification("CMD_CREATE_NEW_YEAR_SIGN");
               break;
            case "btn_fwsj":
               facade.sendNotification("CMD_CREATE_INTEGRAL_ACTIVITY");
               setLightByName(_loc2_,1);
               break;
            case "btn_sjljs":
               facade.sendNotification("CMD_CREATE_SIGNIN");
               setLightByName(_loc2_);
               break;
            case "thank_day":
               facade.sendNotification("CMD_CREATE_MODULE",_loc2_,"loginReward");
               break;
            case "autumnGift":
            case "qingmingGift":
            case "liuyiGift":
            case "shuQiJiaYou":
               facade.sendNotification("CMD_CREATE_MODULE",_loc2_,"activityAlone");
               break;
            default:
               facade.sendNotification("CMD_CREATE_MODULE",null,_loc2_);
         }
      }
      
      protected function onClickWorld() : void
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().p1.level >= 20)
         {
            UserModelManager.getIns().townID = 0;
            facade.sendNotification("CMD_CHANGE_SCENE");
            facade.sendNotification("nfGoToTown",{"townId":0});
         }
         else
         {
            CreateComponent.createAutoWarnBar("等级20级开启",3,27);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_UPDATE_SHOUCHONG_BTN","nfGoToTown",Const.UPDATE_RECORD_NEW,Const.CLOSE_MODULE,"UPDATE_LIGHT_BY_NAME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfGoToTown":
               if(UserModelManager.getIns().townID == 0)
               {
                  viewer.hide(false);
               }
               else
               {
                  viewer.hide(true);
               }
               update();
               break;
            case "NF_UPDATE_SHOUCHONG_BTN":
               update();
               break;
            case Const.UPDATE_RECORD_NEW:
               if(UserModelManager.getIns().getCurretPlayerInfo())
               {
                  update();
               }
               break;
            case Const.CLOSE_MODULE:
               this.checkBtnLight();
               break;
            case "UPDATE_LIGHT_BY_NAME":
               checkLight(String(param1.getBody()));
         }
      }
      
      private function checkShouChongBtn() : void
      {
         var _loc4_:Boolean = false;
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         var _loc5_:RechargeAddVo = null;
         if(UserModelManager.getIns().getCurretPlayerInfo().rechargeOrder == CommonConfig.rechargeOrder)
         {
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().userGiftList;
            _loc7_ = 0;
            while(_loc7_ < _loc2_.length)
            {
               if(_loc2_[_loc7_] == CommonConfig.rechargeRewardId)
               {
                  _loc4_ = true;
               }
               _loc7_++;
            }
            if(_loc4_)
            {
               viewer.removeBtn("btn_shouchong");
               viewer.setBtnLight({
                  "state":"remove",
                  "type":"btn_shouchong"
               });
            }
            else
            {
               viewer.setBtnLight({
                  "state":"add",
                  "type":"btn_shouchong"
               });
               viewer.pushBtn("btn_shouchong");
            }
         }
         else
         {
            viewer.pushBtn("btn_shouchong");
         }
         var _loc1_:Object = RecordNewManager.getIns().rechargeAdd;
         var _loc6_:Vector.<RechargeAddVo> = ItemVoManager.getIns().rechargeAddVos;
         var _loc3_:Vector.<RechargeAddVo> = new Vector.<RechargeAddVo>();
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc7_];
            if(_loc5_.id < 10)
            {
               _loc3_.push(_loc5_);
            }
            _loc7_++;
         }
         if(_loc1_ == null)
         {
            return;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc7_];
            if(_loc1_.count >= _loc5_.recharge)
            {
               _loc4_ = true;
               if(_loc1_.giftList[_loc5_.id] && _loc1_.giftList[_loc5_.id].length == 4)
               {
                  _loc4_ = false;
               }
               if(_loc4_)
               {
                  break;
               }
            }
            _loc7_++;
         }
         if(_loc4_)
         {
            viewer.setBtnLight({
               "state":"add",
               "type":"btn_czhk"
            });
         }
         else
         {
            viewer.setBtnLight({
               "state":"remove",
               "type":"btn_czhk"
            });
         }
      }
      
      private function checkSevenDayBtn() : void
      {
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Vector.<LandingRewardVo> = ItemVoManager.getIns().landingRewardVos;
         var _loc4_:Array = UserModelManager.getIns().getCurretPlayerInfo().giftList;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               if(_loc4_[_loc3_] == _loc2_[_loc6_].rewardId1 || _loc4_[_loc3_] == _loc2_[_loc6_].rewardId2)
               {
                  _loc1_++;
               }
               _loc3_++;
            }
            _loc6_++;
         }
         viewer.setBtnLight({
            "state":"remove",
            "type":"btn_qtdl"
         });
         if(_loc1_ < _loc2_.length)
         {
            viewer.pushBtn2("btn_qtdl");
            if(UserModelManager.getIns().getCurretPlayerInfo().enterNum >= _loc1_ + 1)
            {
               viewer.setBtnLight({
                  "state":"add",
                  "type":"btn_qtdl"
               });
            }
         }
         else
         {
            viewer.removeBtn2("btn_qtdl");
         }
         var _loc5_:Boolean = ActivityModelManager.getIns().activityIsOpenById(116);
         if(_loc5_)
         {
            viewer.pushBtn("btn_wyqd");
         }
         else
         {
            viewer.removeBtn("btn_wyqd");
         }
      }
      
      private function checkBtnLight() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         _loc1_ = "dailyTask";
         if(viewer.hasInBtnNames(_loc1_))
         {
            _loc2_ = DailyTaskManager.getIns().hasReward ? "add" : "remove";
            viewer.setBtnLight({
               "state":_loc2_,
               "type":_loc1_
            });
         }
         _loc1_ = "thank_day";
         if(viewer.hasInBtnNames(_loc1_))
         {
            _loc2_ = LoginRewardOtherManager.getIns().todayIsGetReward ? "remove" : "add";
            viewer.setBtnLight({
               "state":_loc2_,
               "type":_loc1_
            });
         }
         _loc1_ = "autumnGift";
         if(viewer.hasInBtnNames(_loc1_))
         {
            if(RecordNewManager.getIns().activeList)
            {
               _loc2_ = RecordNewManager.getIns().activeList[CommonConfig.autumnGiftId] == 1 ? "remove" : "add";
               viewer.setBtnLight({
                  "state":_loc2_,
                  "type":_loc1_
               });
            }
         }
         _loc1_ = "qingmingGift";
         if(viewer.hasInBtnNames(_loc1_))
         {
            if(RecordNewManager.getIns().activeList)
            {
               _loc2_ = RecordNewManager.getIns().activeList[Unify.rid + "_" + CommonConfig.qingMingGiftId] == 1 ? "remove" : "add";
               viewer.setBtnLight({
                  "state":_loc2_,
                  "type":_loc1_
               });
            }
         }
         _loc1_ = "liuyiGift";
         if(viewer.hasInBtnNames(_loc1_))
         {
            if(RecordNewManager.getIns().activeList)
            {
               _loc2_ = RecordNewManager.getIns().activeList[Unify.rid + "_" + CommonConfig.liuyiGiftId] == 1 ? "remove" : "add";
               viewer.setBtnLight({
                  "state":_loc2_,
                  "type":_loc1_
               });
            }
         }
         _loc1_ = "shuQiJiaYou";
         if(viewer.hasInBtnNames(_loc1_))
         {
            if(RecordNewManager.getIns().activeList)
            {
               _loc2_ = RecordNewManager.getIns().activeList[Unify.rid + "_" + CommonConfig.shuQiJiaYouId] == 1 ? "remove" : "add";
               viewer.setBtnLight({
                  "state":_loc2_,
                  "type":_loc1_
               });
            }
         }
         setLocalLight();
      }
      
      private function setLightByName(param1:String, param2:int = 0) : void
      {
         JudgmentManager.setOneLight(param1,param2);
         setLocalLight();
      }
      
      private function setLocalLight() : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc4_:ActivityVo = null;
         var _loc2_:Array = ["btn_fwsj","btn_sjljs","btn_bwlh"];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            viewer.setBtnLight({
               "state":"remove",
               "type":_loc2_[_loc5_]
            });
            _loc5_++;
         }
         var _loc1_:String = "btn_fwsj";
         if(viewer.hasInBtnNames(_loc1_))
         {
            _loc3_ = JudgmentManager.getOneLight(_loc1_,1) ? "add" : "remove";
            viewer.setBtnLight({
               "state":_loc3_,
               "type":_loc1_
            });
         }
         _loc1_ = "btn_sjljs";
         if(viewer.hasInBtnNames(_loc1_))
         {
            _loc3_ = JudgmentManager.getOneLight(_loc1_) ? "add" : "remove";
            viewer.setBtnLight({
               "state":_loc3_,
               "type":_loc1_
            });
         }
         _loc1_ = "btn_bwlh";
         if(viewer.hasInBtnNames(_loc1_))
         {
            _loc4_ = Unify.vo(CommonConfig.milSoulId,"Activity.xml");
            if(DateModelManager.getIns().isTimeWithin(_loc4_.childIds[0],_loc4_.childIds[1]))
            {
               _loc3_ = JudgmentManager.getOneLight(_loc1_) ? "add" : "remove";
               viewer.setBtnLight({
                  "state":_loc3_,
                  "type":_loc1_
               });
            }
         }
      }
      
      private function checkLight(param1:String) : void
      {
         var _loc2_:Boolean = false;
         if(viewer.hasInBtnNames(param1))
         {
            switch(param1)
            {
               case "btn_vip":
                  _loc2_ = VipModelManager.getIns().canGetReward;
                  break;
               case "oldPlayer":
                  _loc2_ = ActivityTaskManager.getIns().canOldPlayerReward;
                  break;
               case "landingReward15":
                  _loc2_ = LR15Manager.getIns().redPoint;
            }
         }
         this.updateLight(param1,_loc2_);
      }
      
      private function updateLight(param1:String, param2:Boolean) : void
      {
         if(param2)
         {
            viewer.setBtnLight({
               "state":"add",
               "type":param1
            });
         }
         else
         {
            viewer.setBtnLight({
               "state":"remove",
               "type":param1
            });
         }
         viewer.setBtnLight({
            "state":"remove",
            "type":param1
         });
      }
   }
}

