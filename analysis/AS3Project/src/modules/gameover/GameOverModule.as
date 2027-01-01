package modules.gameover
{
   import modules.utils.PercentText;
   import com.bit101.components.HBox;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import com.game.utils.Filters;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.system.System;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.DateModelManager;
   import models.managers.EveryWeekManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.UserVO;
   import models.vo.module.DiZangZhiYuanVo;
   import models.vo.module.DungeonTreasureVo;
   import models.vo.module.GameOverVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.createRole.CreateRoleModule;
   import modules.gameover.model.GameOverModelManager;
   import modules.panTao.model.PanTaoProxy;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   
   public class GameOverModule extends ModuleBasic
   {
      
      private var data:Object;
      
      private var score:int;
      
      private var per:int;
      
      private var cartoon:MovieClip;
      
      private var propMessage:PropMessage;
      
      private var timeTxt:TextField;
      
      private var statusTxt:TextField;
      
      private var bestTxt:TextField;
      
      private var lev:LevelConfigVO;
      
      public var isWin:Boolean;
      
      public function GameOverModule(param1:Object)
      {
         this.data = param1;
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "gameOver";
         var _loc1_:int = BattleModelManager.getIns().levelInfo.id;
         if(data.result == 1)
         {
            isWin = true;
            mainContent = getMovieClip("main_win");
            timeTxt = CreateComponent.createTextField(42,7,211,33,"left",26);
            statusTxt = CreateComponent.createTextField(42,7,211,33,"left",26);
            bestTxt = CreateComponent.createTextField(42,7,211,33,"left",26);
            mainContent.mc_ggys.mc.addChild(timeTxt);
            mainContent.mc_ggzt.mc.addChild(statusTxt);
            mainContent.mc_zglj.mc.addChild(bestTxt);
         }
         else
         {
            mainContent = getMovieClip("main_lose");
         }
         if(data.classType == "New" || data.classType == "New3")
         {
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("createRole"),"swf",onLoadC);
         }
         else
         {
            this.addChild(mainContent);
         }
      }
      
      private function onLoadC(... rest) : void
      {
         this.moduleName = "createRole";
         cartoon = getMovieClip(CreateRoleModule.isNZ ? "cartoon_5" : "cartoon_2");
         cartoon.gotoAndStop(1);
         cartoon.addEventListener("click",onClickCartoon);
         this.addChild(cartoon);
         if(CreateRoleModule.isYT)
         {
            cartoonOver();
         }
      }
      
      private function onClickCartoon(param1:MouseEvent) : void
      {
         if(cartoon.currentFrame == cartoon.totalFrames)
         {
            cartoon.removeEventListener("click",onClickCartoon);
            this.backFunction(0);
            this.addEventListener("enterFrame",onEnterFrame);
         }
         else
         {
            cartoon.nextFrame();
         }
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         cartoon.alpha -= 0.05;
         if(cartoon.alpha <= 0)
         {
            cartoonOver();
         }
      }
      
      protected function cartoonOver() : void
      {
         this.removeEventListener("enterFrame",onEnterFrame);
         this.removeChild(cartoon);
         cartoon = null;
         AssetManager.getIns().getAssetByName("createRole").destory();
         this.backFunction(1);
      }
      
      protected function vipAddValue(param1:Number) : Number
      {
         var _loc3_:Number = VipModelManager.getIns().vipVo.flsBuffAdd;
         var _loc2_:Number = 0;
         if(_loc3_ > 0)
         {
            _loc2_ = Math.round(param1 * _loc3_);
         }
         return _loc2_;
      }
      
      override protected function init() : void
      {
         var gailv:*;
         var vipAdd:Number;
         var vipLev:Number;
         var addPre:String;
         var vipVal:String;
         super.init();
         lev = BattleModelManager.getIns().levelInfo;
         if(lev.isPK() || lev.isQC() || lev.isPetPk() || lev.isPetTrain() || lev.isPKSelf())
         {
            return;
         }
         if(data.result == 1)
         {
            per = (data.hpPer + data.mpPer) / 2 * 100;
            mainContent.mc_role.mc.gotoAndStop(ManModelManager.getIns().getRoleIconFrame(UserModelManager.getIns().playerUserVo1.charID));
            calcUseTime();
            calcHpPer();
            calcTotalScore();
            timeTxt.text = "过关时间 " + DateModelManager.getIns().getTimeFormatByNum(data.time,":",2);
            statusTxt.text = "过关状态 " + per + "%";
            bestTxt.text = "最高连击 " + data.hitCombo + "";
            if(lev.isFU() || lev.isLU() || lev.isShou())
            {
               vipAdd = this.vipAddValue(lev.fu);
               vipLev = VipModelManager.getIns().vipVo.id;
               addPre = PercentText.ratio(VipModelManager.getIns().vipVo.flsBuffAdd);
               vipVal = vipAdd > 0 ? "+" + vipAdd + "（VIP" + vipLev + "加成" + addPre + "）" : "";
               gailv = Number(GameOverModelManager.getIns().getBuffEffect(lev.id + "" + lev.level,lev.fu + vipAdd));
            }
            if(lev.isFU())
            {
               timeTxt.text = "福星积分 " + lev.fu + vipVal;
               statusTxt.text = "掉宝加成 " + PercentText.ratio(gailv);
               calcFuTotalScore();
            }
            else if(lev.isLU())
            {
               timeTxt.text = "禄星积分 " + lev.fu + vipVal;
               statusTxt.text = "灵魂加成 " + PercentText.ratio(gailv);
               calcFuTotalScore();
            }
            else if(lev.isShou())
            {
               timeTxt.text = "寿星积分 " + lev.fu + vipVal;
               statusTxt.text = "经验加成 " + PercentText.ratio(gailv);
               calcFuTotalScore();
            }
            else if(lev.id == 2056)
            {
               gailv = GameOverModelManager.getIns().getBuffEffect(lev.id + "" + lev.level,lev.fu,true);
               timeTxt.text = "得分 " + lev.fu;
               statusTxt.text = "获得 " + gailv;
            }
            else if(lev.isCatchSprite())
            {
               timeTxt.text = "心愿积分 " + lev.fu;
               statusTxt.text = "心愿币 " + getXyBi() + "";
               bestTxt.text = "灵魂祝福 " + PercentText.ratio(getXyBuff());
               calcXyTotalScore();
            }
            else if(lev.isSummonCL())
            {
               timeTxt.text = "冲浪距离 " + lev.fu;
               statusTxt.text = "贝壳币 " + lev.fu2 + "";
               bestTxt.text = "海螺珠 " + lev.fu3;
               calcSummerTotalScore();
               if(lev.isSummonCL_train())
               {
                  mainContent.mc_ggzt.visible = false;
                  mainContent.mc_zglj.visible = false;
               }
            }
            else if(lev.isPantao())
            {
               calcPantaoTotalScore();
            }
            mainContent.btn_cxtz.visible = false;
            mainContent.btn_fhdt.visible = false;
            setTimeout((function():*
            {
               var delay:Function;
               return delay = function():void
               {
                  var _loc1_:LevelConfigVO = BattleModelManager.getIns().levelInfo;
                  SimpleTextLog.getIns().log2("levInfo.challengeAgain=" + _loc1_.challengeAgain);
                  if(_loc1_.challengeAgain)
                  {
                     mainContent.btn_cxtz.visible = true;
                  }
                  mainContent.btn_fhdt.visible = true;
                  if(mainContent.btn_reward)
                  {
                     mainContent.btn_reward.visible = true;
                  }
               };
            })(),1200);
         }
         else
         {
            mainContent.mc_role.mc.gotoAndStop(ManModelManager.getIns().getRoleIconFrame(UserModelManager.getIns().playerUserVo1.charID));
            mainContent.btn_cxtz.visible = false;
            mainContent.btn_fhdt.visible = false;
            mainContent.btn_wybq.visible = false;
            mainContent.btn_ckgl.visible = false;
            setTimeout((function():*
            {
               var delay:Function;
               return delay = function():void
               {
                  if(mainContent)
                  {
                     mainContent.btn_cxtz.visible = true;
                     mainContent.btn_fhdt.visible = true;
                     mainContent.btn_wybq.visible = true;
                     mainContent.btn_ckgl.visible = true;
                  }
               };
            })(),500);
         }
      }
      
      private function calcUseTime() : void
      {
         var _loc5_:int = 0;
         var _loc4_:GameOverVo = null;
         var _loc3_:Array = null;
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         _loc5_ = 0;
         while(_loc5_ < ItemVoManager.getIns().gameOverVos.length)
         {
            _loc4_ = ItemVoManager.getIns().gameOverVos[_loc5_];
            _loc3_ = _loc4_.time.split(";");
            _loc1_ = Number(_loc3_[0]) * data.avgClearTime;
            _loc2_ = Number(_loc3_[1]) * data.avgClearTime;
            if(_loc2_ < 0)
            {
               _loc2_ = 1.7976931348623157e+308;
            }
            if(data.time >= _loc1_ && data.time <= _loc2_)
            {
               score += _loc4_.score;
               break;
            }
            _loc5_++;
         }
      }
      
      private function calcHpPer() : void
      {
         var _loc5_:int = 0;
         var _loc4_:GameOverVo = null;
         var _loc3_:Array = null;
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         _loc5_ = 0;
         while(_loc5_ < ItemVoManager.getIns().gameOverVos.length)
         {
            _loc4_ = ItemVoManager.getIns().gameOverVos[_loc5_];
            _loc3_ = _loc4_.status.split(";");
            _loc1_ = Number(_loc3_[0]);
            _loc2_ = Number(_loc3_[1]);
            if(per >= _loc1_ && per <= _loc2_)
            {
               score += _loc4_.score;
               break;
            }
            _loc5_++;
         }
      }
      
      private function calcTotalScore() : void
      {
         var _loc6_:int = 0;
         var _loc5_:GameOverVo = null;
         var _loc4_:Array = null;
         var _loc1_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc2_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < ItemVoManager.getIns().gameOverVos.length)
         {
            _loc5_ = ItemVoManager.getIns().gameOverVos[_loc6_];
            _loc4_ = _loc5_.totalScore.split(";");
            _loc1_ = Number(_loc4_[0]);
            _loc3_ = Number(_loc4_[1]);
            if(score >= _loc1_ && score <= _loc3_)
            {
               _loc2_ = _loc5_.id;
               break;
            }
            _loc6_++;
         }
         mainContent.mc_total.mc.gotoAndStop(_loc2_ + 1);
      }
      
      private function calcFuTotalScore() : void
      {
         var _loc6_:int = 0;
         var _loc5_:GameOverVo = null;
         var _loc4_:Array = null;
         var _loc1_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc2_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < ItemVoManager.getIns().gameOverVos.length)
         {
            _loc5_ = ItemVoManager.getIns().gameOverVos[_loc6_];
            _loc4_ = _loc5_.fuScore.split(";");
            _loc1_ = Number(_loc4_[0]);
            _loc3_ = Number(_loc4_[1]);
            if(lev.fu >= _loc1_ && lev.fu <= _loc3_)
            {
               _loc2_ = _loc5_.id;
               break;
            }
            _loc6_++;
         }
         mainContent.mc_total.mc.gotoAndStop(_loc2_ + 1);
      }
      
      private function calcPantaoTotalScore() : void
      {
         var _loc7_:int = 0;
         var _loc6_:GameOverVo = null;
         var _loc4_:Array = null;
         var _loc1_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:int = int(BattleModelManager.getIns().levelInfo.pantaoBag[1] || 0);
         var _loc2_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < ItemVoManager.getIns().gameOverVos.length)
         {
            _loc6_ = ItemVoManager.getIns().gameOverVos[_loc7_];
            _loc4_ = _loc6_.pantaoScore.split(";");
            _loc1_ = Number(_loc4_[0]);
            _loc3_ = Number(_loc4_[1]);
            if(_loc5_ >= _loc1_ && _loc5_ <= _loc3_)
            {
               _loc2_ = _loc6_.id;
               break;
            }
            _loc7_++;
         }
         mainContent.mc_total.mc.gotoAndStop(_loc2_ + 1);
      }
      
      private function calcSummerTotalScore() : void
      {
         var _loc6_:int = 0;
         var _loc5_:GameOverVo = null;
         var _loc4_:Array = null;
         var _loc1_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc2_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < ItemVoManager.getIns().gameOverVos.length)
         {
            _loc5_ = ItemVoManager.getIns().gameOverVos[_loc6_];
            _loc4_ = _loc5_.summerSurfingScore.split(";");
            _loc1_ = Number(_loc4_[0]);
            _loc3_ = Number(_loc4_[1]);
            if(lev.fu >= _loc1_ && lev.fu <= _loc3_)
            {
               _loc2_ = _loc5_.id;
               break;
            }
            _loc6_++;
         }
         mainContent.mc_total.mc.gotoAndStop(_loc2_ + 1);
      }
      
      private function calcXyTotalScore() : void
      {
         var _loc6_:int = 0;
         var _loc5_:GameOverVo = null;
         var _loc4_:Array = null;
         var _loc1_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc2_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < ItemVoManager.getIns().gameOverVos.length)
         {
            _loc5_ = ItemVoManager.getIns().gameOverVos[_loc6_];
            _loc4_ = _loc5_.xinyuanScore.split(";");
            _loc1_ = Number(_loc4_[0]);
            _loc3_ = Number(_loc4_[1]);
            if(lev.fu >= _loc1_ && lev.fu <= _loc3_)
            {
               _loc2_ = _loc5_.id;
               break;
            }
            _loc6_++;
         }
         mainContent.mc_total.mc.gotoAndStop(_loc2_ + 1);
      }
      
      private function getXyBi() : Number
      {
         var _loc4_:DiZangZhiYuanVo = Unify.vo(1,"DiZangZhiYuan.xml");
         var _loc2_:Array = _loc4_.score;
         var _loc1_:Array = _loc4_.xinYuanBi;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(lev.fu < _loc2_[_loc3_])
            {
               break;
            }
            _loc3_++;
         }
         if(_loc3_ >= _loc2_.length)
         {
            _loc3_ = _loc2_.length - 1;
         }
         return _loc1_[_loc3_];
      }
      
      private function getXyBuff() : Number
      {
         var _loc1_:BuffSceneConfigVo = null;
         var _loc2_:DiZangZhiYuanVo = Unify.vo(1,"DiZangZhiYuan.xml");
         if(lev.fu >= _loc2_.buffScore)
         {
            _loc1_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc2_.buffSceneId);
            return _loc1_.buffEffect;
         }
         return 0;
      }
      
      public function hasBtn(param1:String) : Boolean
      {
         return mainContent[param1];
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function showPetTrainView() : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc1_:ItemVo = null;
         removeChildAll();
         if(isWin)
         {
            mainContent = getMovieClip("pet_train_win");
            _loc2_ = data.rewardData;
            propMessage = createPropBodyMessage(441,288,_loc2_.itemIds.length,5,5,5);
            _loc3_ = 0;
            while(_loc3_ < _loc2_.itemIds.length)
            {
               _loc1_ = new ItemVo();
               _loc1_.setItemIdNum(_loc2_.itemIds[_loc3_],_loc2_.nums[_loc3_]);
               propMessage.propBodys[_loc3_].addPropByItemVo(_loc1_);
               _loc3_++;
            }
            addPropBodyEvent(propMessage);
            this.addChild(propMessage);
         }
         else
         {
            mainContent = getMovieClip("pet_train_lose");
         }
         this.addChildAt(mainContent,0);
      }
      
      public function showPKView(param1:Object) : void
      {
         var exploitPoint:TextField;
         var arenaCoin:TextField;
         var nameTxt1:TextField;
         var nameTxt2:TextField;
         var isPetPk:Boolean;
         var rframe1:int;
         var rframe2:int;
         var i:int;
         var roles:Array;
         var j:int;
         var userVos:Vector.<UserVO>;
         var k:int;
         var data:Object = param1;
         removeChildAll();
         if(isWin)
         {
            mainContent = getMovieClip("pk_main_win");
            exploitPoint = CreateComponent.createTextField(365,366,210,27,"center",20);
            arenaCoin = CreateComponent.createTextField(365,400,210,27,"center",20);
         }
         else
         {
            mainContent = getMovieClip("pk_main_lose");
            arenaCoin = CreateComponent.createTextField(365,372,210,27,"center",20,16763955);
         }
         nameTxt1 = CreateComponent.createTextField(102,381,205,27,"center",20,16763955);
         nameTxt2 = CreateComponent.createTextField(631,381,205,27,"center",20,16763955);
         nameTxt1.text = data.rolename1;
         nameTxt2.text = data.rolename2;
         try
         {
            nameTxt1.mouseEnabled = true;
            nameTxt1.addEventListener("click",function(param1:MouseEvent):void
            {
               System.setClipboard(data.uid1);
               CreateComponent.createAutoWarnBar("已复制UID");
            });
            nameTxt2.mouseEnabled = true;
            nameTxt2.addEventListener("click",function(param1:MouseEvent):void
            {
               System.setClipboard(data.uid2);
               CreateComponent.createAutoWarnBar("已复制UID");
            });
         }
         catch(error:Error)
         {
         }
         isPetPk = false;
         if(data.hasOwnProperty("addArenaCoin"))
         {
            arenaCoin.text = "竞技币: " + data.addArenaCoin;
         }
         if(data.hasOwnProperty("addPetArenaCoin"))
         {
            arenaCoin.text = "斗宠积分: " + data.addPetArenaCoin;
            showPetHead();
            isPetPk = true;
         }
         if(data.exploitPoint)
         {
            exploitPoint.text = "功勋: " + data.exploitPoint;
            mainContent.addChild(exploitPoint);
         }
         mainContent.addChild(nameTxt1);
         mainContent.addChild(nameTxt2);
         mainContent.addChild(arenaCoin);
         rframe1 = 0;
         rframe2 = 0;
         if(isWin)
         {
            rframe2 = 30;
         }
         else
         {
            rframe1 = 30;
         }
         mainContent.role1.gotoAndStop(ManModelManager.getIns().getRoleIconFrame(data.charId1) + rframe1);
         mainContent.role2.gotoAndStop(ManModelManager.getIns().getRoleIconFrame(data.charId2) + rframe2);
         mainContent.role1_2.visible = false;
         mainContent.role2_2.visible = false;
         if(isPetPk == false && UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            mainContent.role1_2.visible = true;
            mainContent.role2_2.visible = true;
            i = 0;
            roles = [mainContent.role1,mainContent.role1_2];
            j = 0;
            while(j < roles.length)
            {
               roles[j].visible = false;
               j = j + 1;
            }
            userVos = BattleModelManager.getIns().pkUser1;
            i = 0;
            while(i < userVos.length)
            {
               roles[i].visible = true;
               roles[i].gotoAndStop(ManModelManager.getIns().getRoleIconFrame(userVos[i].charID) + rframe1);
               i = i + 1;
            }
            userVos = BattleModelManager.getIns().pkUser2;
            roles = [mainContent.role2,mainContent.role2_2];
            k = 0;
            while(k < roles.length)
            {
               roles[k].visible = false;
               k = k + 1;
            }
            i = 0;
            while(i < userVos.length)
            {
               roles[i].visible = true;
               roles[i].gotoAndStop(ManModelManager.getIns().getRoleIconFrame(userVos[i].charID) + rframe2);
               i = i + 1;
            }
         }
         this.addChild(mainContent);
      }
      
      private function showPetHead() : void
      {
         var _loc4_:int = 0;
         var _loc3_:IconLoad = null;
         var _loc1_:IconLoad = null;
         var _loc2_:Vector.<PetInfoVo> = BattleModelManager.getIns().pkPetInfo1;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = new IconLoad();
            _loc3_.type = "petHeadIcon";
            _loc3_.load("petHeadBg.png");
            _loc3_.x = 90 + _loc4_ * 75;
            _loc3_.y = 427;
            _loc1_ = new IconLoad();
            _loc1_.type = "petHeadIcon";
            _loc1_.load(_loc2_[_loc4_].petConfigVo.petHeadIcon);
            _loc3_.addChild(_loc1_);
            mainContent.addChild(_loc3_);
            _loc4_++;
         }
         _loc2_ = BattleModelManager.getIns().pkPetInfo2;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = new IconLoad();
            _loc3_.type = "petHeadIcon";
            _loc3_.load("petHeadBg.png");
            _loc3_.x = 617 + _loc4_ * 75;
            _loc3_.y = 427;
            _loc1_ = new IconLoad();
            _loc1_.type = "petHeadIcon";
            _loc1_.load(_loc2_[_loc4_].petConfigVo.petHeadIcon);
            _loc3_.addChild(_loc1_);
            mainContent.addChild(_loc3_);
            _loc4_++;
         }
      }
      
      public function showQCView() : void
      {
         removeChildAll();
         var _loc6_:UserVO = data.uvo1;
         var _loc5_:UserVO = data.uvo2;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(data.result == 1)
         {
            mainContent = getMovieClip("pk_main_win");
            if(_loc6_.isMePk)
            {
               _loc4_ = 0;
               _loc2_ = 30;
            }
            else if(_loc5_.isMePk)
            {
               _loc2_ = 0;
               _loc4_ = 30;
            }
         }
         else if(data.result == 0)
         {
            mainContent = getMovieClip("pk_main_lose");
            if(_loc6_.isMePk)
            {
               _loc4_ = 30;
               _loc2_ = 0;
            }
            else if(_loc5_.isMePk)
            {
               _loc2_ = 30;
               _loc4_ = 0;
            }
         }
         else if(data.result == 2)
         {
            mainContent = getMovieClip("pk_main_lose");
            if(_loc6_.isMePk)
            {
               _loc4_ = 30;
               _loc2_ = 30;
            }
            else if(_loc5_.isMePk)
            {
               _loc2_ = 30;
               _loc4_ = 30;
            }
         }
         var _loc1_:TextField = CreateComponent.createTextField(102,381,205,27,"center",20,16763955);
         var _loc3_:TextField = CreateComponent.createTextField(631,381,205,27,"center",20,16763955);
         _loc1_.text = _loc6_.name;
         _loc3_.text = _loc5_.name;
         mainContent.addChild(_loc1_);
         mainContent.addChild(_loc3_);
         mainContent.role1.gotoAndStop(ManModelManager.getIns().getRoleIconFrame(_loc6_.charID) + _loc4_);
         mainContent.role2.gotoAndStop(ManModelManager.getIns().getRoleIconFrame(_loc5_.charID) + _loc2_);
         mainContent.role1_2.visible = false;
         mainContent.role2_2.visible = false;
         this.addChild(mainContent);
      }
      
      public function showPanTaoView() : void
      {
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Array = null;
         removeChildAll();
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(data.result == 1)
         {
            mainContent = getMovieClip("panto_win");
         }
         else if(data.result == 0)
         {
            mainContent = getMovieClip("shouwei4_lose");
         }
         mainContent.mc_role.mc.gotoAndStop(ManModelManager.getIns().getRoleIconFrame(UserModelManager.getIns().playerUserVo1.charID));
         this.addChild(mainContent);
         mainContent.btn_reward.visible = false;
         mainContent.btn_fhdt.visible = false;
         if(data.result == 1)
         {
            mainContent.btn_cxtz.mouseEnabled = false;
            mainContent.btn_cxtz.filters = [Filters.grayFilter];
         }
         if(this.data && this.data.result == 1)
         {
            _loc4_ = BattleModelManager.getIns().levelInfo.pantaoBag;
            if(_loc4_)
            {
               143300021;
               143400004;
               _loc7_ = int(_loc4_[1] || 0);
               _loc5_ = [[143300021,_loc7_]];
               _loc7_ = int(_loc4_[2] || 0);
               _loc5_[1] = [143400004,_loc7_];
            }
            _loc3_ = 0;
            if(!_loc4_)
            {
               _loc6_ = PanTaoProxy.panTao2.rewardId.split(";");
               if(BattleModelManager.getIns().levelInfo.id == 2140)
               {
                  _loc3_ = int(_loc6_[0]);
               }
               else if(BattleModelManager.getIns().levelInfo.id == 2141)
               {
                  _loc3_ = int(_loc6_[1]);
               }
            }
            onShowPantaoWin(mainContent,_loc5_ || [],_loc3_);
         }
      }
      
      private function onShowPantaoWin(param1:MovieClip, param2:Object, param3:int) : void
      {
         var _loc9_:int = 0;
         var _loc4_:PropBody = null;
         var _loc8_:RewardVo = null;
         var _loc7_:Array = null;
         var _loc6_:Array = null;
         _loc9_ = 0;
         _loc4_ = null;
         this.lev = BattleModelManager.getIns().levelInfo;
         var _loc5_:HBox = new HBox(param1.mc_showProp);
         var _loc10_:int = int(param1.mc_showProp);
         _loc9_ = 0;
         while(_loc9_ < param2.length)
         {
            _loc4_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
            _loc4_.addEvent();
            _loc4_.newAddEventListener("mouseOver",onMousePropHandler);
            _loc4_.addProp(new Prop(param2[_loc9_][0]));
            _loc4_.addFenShu(param2[_loc9_][1]);
            _loc5_.addChild(_loc4_);
            _loc4_.y -= _loc4_.height / 2;
            _loc9_++;
         }
         if(param3 > 0)
         {
            _loc8_ = ItemVoManager.getIns().getRewardById(param3);
            _loc7_ = _loc8_.itemIds;
            _loc6_ = _loc8_.nums;
            _loc9_ = 0;
            while(_loc9_ < _loc7_.length)
            {
               _loc4_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
               _loc4_.addEvent();
               _loc4_.newAddEventListener("mouseOver",onMousePropHandler);
               _loc4_.addProp(new Prop(_loc7_[_loc9_]));
               _loc4_.addFenShu(_loc6_[_loc9_]);
               _loc5_.addChild(_loc4_);
               _loc4_.y -= _loc4_.height / 2;
               _loc9_++;
            }
         }
         _loc5_.draw();
         _loc5_.x -= _loc5_.width / 2;
      }
      
      public function showShouweiView() : void
      {
         removeChildAll();
         var _loc4_:UserVO = data.uvo1;
         var _loc3_:UserVO = data.uvo2;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(data.result == 1)
         {
            mainContent = getMovieClip("shouwei4_win");
         }
         else if(data.result == 0)
         {
            mainContent = getMovieClip("shouwei4_lose");
         }
         mainContent.mc_role.mc.gotoAndStop(ManModelManager.getIns().getRoleIconFrame(UserModelManager.getIns().playerUserVo1.charID));
         this.addChild(mainContent);
         mainContent.btn_reward.visible = false;
         mainContent.btn_fhdt.visible = false;
         if(this.data && this.data.result == 1)
         {
            onShowWin(mainContent,{});
         }
      }
      
      private function onShowWin(param1:MovieClip, param2:Object) : void
      {
         var _loc9_:RewardVo = null;
         var _loc8_:Array = null;
         var _loc7_:Array = null;
         var _loc10_:int = 0;
         var _loc5_:PropBody = null;
         this.lev = BattleModelManager.getIns().levelInfo;
         var _loc6_:HBox = new HBox(param1.mc_showProp);
         var _loc11_:int = int(param1.mc_showProp);
         var _loc3_:DungeonTreasureVo = Unify.vo(this.lev.id,"DungeonTreasure.xml");
         if(_loc3_)
         {
            _loc9_ = ItemVoManager.getIns().getRewardById(_loc3_.rewardId);
            _loc8_ = _loc9_.itemIds;
            _loc7_ = _loc9_.nums;
            _loc10_ = 0;
            while(_loc10_ < _loc8_.length)
            {
               _loc5_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
               _loc5_.addEvent();
               _loc5_.newAddEventListener("mouseOver",onMousePropHandler);
               _loc5_.addProp(new Prop(_loc8_[_loc10_]));
               _loc5_.addFenShu(_loc7_[_loc10_]);
               _loc6_.addChild(_loc5_);
               _loc5_.y -= _loc5_.height / 2;
               _loc10_++;
            }
            _loc6_.draw();
            _loc6_.x -= _loc6_.width / 2;
         }
         var _loc4_:int = _loc3_.resetNum - EveryWeekManager.getIns().getDtNum(BattleModelManager.getIns().levelInfo.id);
         param1.txt_remain.text = String(_loc4_);
      }
      
      private function removeChildAll() : void
      {
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
         }
         this.removeChildren();
         mainContent.removeChildren();
         mainContent = null;
      }
      
      override public function destroy() : void
      {
         removeChildAll();
         super.destroy();
      }
   }
}

