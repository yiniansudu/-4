package modules.horse.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.HorseConfigVO;
   import models.vo.horse.HorseInfoVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.horse.model.HorseModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.propskill.PropBodySkill;
   import modules.utils.propskill.PropMessage;
   import modules.utils.propskill.PropSkill;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McProgressBar;
   
   public class HorsePropertyView extends BasicView
   {
      
      protected var sm_progress:McProgressBar;
      
      protected var gj_progress:McProgressBar;
      
      protected var fy_progress:McProgressBar;
      
      protected var propMessage:PropMessage;
      
      protected var onePageNum:int = 5;
      
      protected var clickPropBody:PropBodySkill;
      
      protected var skillTxt:TextField;
      
      protected var btns:Vector.<McButton> = new Vector.<McButton>();
      
      public var consumeData:Object = {};
      
      public function HorsePropertyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "horse";
         mainPanel = getMovieClip("property_panel");
         skillTxt = CreateComponent.createTextField(0,145,110,25,"left",16,0,false);
         this.addChild(skillTxt);
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         sm_progress = getMcProgress(mainPanel["sm_progress"]);
         gj_progress = getMcProgress(mainPanel["gj_progress"]);
         fy_progress = getMcProgress(mainPanel["fy_progress"]);
         createPropSkillMessage();
         update();
      }
      
      protected function createPropSkillMessage() : void
      {
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),onePageNum,5,5,0);
         propMessage.x = 3;
         propMessage.y = 170;
         this.addChild(propMessage);
      }
      
      private function removePropAll() : void
      {
         var _loc2_:PropBodySkill = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc3_];
            _loc2_.visible = false;
            _loc2_.removeLearnBtn();
            _loc2_.removeLock();
            _loc2_.removeEvent();
            _loc2_.newRemoveEventListener("click",onMouseHandler);
            _loc2_.newRemoveEventListener("mouseOver",onMouseHandler);
            _loc3_++;
         }
         propMessage.removePropAll();
         for each(var _loc1_:McButton in btns)
         {
            _loc1_.data = null;
            _loc1_.newRemoveEventListener("event-up",onRefineHandler);
            _loc1_.newRemoveEventListener("event-over",onRefineHandler);
            this.removeChild(_loc1_.buttonmc);
            _loc1_.dispose();
            _loc1_ = null;
         }
         btns.length = 0;
      }
      
      protected function onRefineHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(param1.type == "event-up")
         {
            Unify.sendNotification("OPEN_SKILL_UPGRADE",_loc2_.data);
         }
         else if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.white("点击升级坐骑技能"),_loc2_.buttonmc);
         }
      }
      
      public function get skillIsAoyi() : Boolean
      {
         var _loc1_:HorseInfoVo = HorseModelManager.getIns().currentHorse;
         return _loc1_.horseConfigVo.aoyiSkill == clickPropBody.prop.ID;
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc6_:String = null;
         var _loc5_:Object = null;
         var _loc3_:String = null;
         clickPropBody = param1.currentTarget as PropBodySkill;
         var _loc9_:HorseInfoVo = HorseModelManager.getIns().currentHorse;
         var _loc7_:int = int(_loc9_.horseConfigVo.openEffects[int(clickPropBody.data) - 1]);
         var _loc2_:int = int(_loc9_.horseConfigVo.propNums[int(clickPropBody.data) - 1]);
         var _loc4_:String = "坐骑升级时有几率领悟该技能。<br>";
         if(skillIsAoyi)
         {
            _loc4_ = "";
            _loc7_ = Number(_loc9_.horseConfigVo.aoyiItemId);
            _loc2_ = Number(_loc9_.horseConfigVo.aoyiItemNum);
         }
         var _loc8_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc7_);
         if(param1.type == "click")
         {
            if(clickPropBody.learnBtn)
            {
               trace("======学习技能==========");
               if(_loc8_ && _loc8_.count >= _loc2_)
               {
                  consumeData.propId = _loc7_;
                  consumeData.propNum = _loc2_;
                  _loc5_ = {
                     "entityId":_loc9_.horseItemVo.entityId,
                     "num":int(clickPropBody.data)
                  };
                  this.newDispatchEvent("LEARN_HORSE_SKILL",_loc5_);
               }
               else
               {
                  CreateComponent.createAutoWarnBar("道具不足需要消耗:" + ItemVoManager.getIns().getPropName(_loc7_) + "x" + _loc2_);
               }
            }
         }
         else if(param1.type == "mouseOver")
         {
            if(clickPropBody.lock)
            {
               var chance:Number = Number(String(_loc9_.horseConfigVo.openProbability).split(";")[int(clickPropBody.data)-1]);
               _loc4_ = chance > 0 ? "坐骑升级时有几率领悟该技能" : "当前形态未开放该技能";
               TipsManager.getIns().showSimple(TipsManager.white(_loc4_),clickPropBody);
            }
            else if(clickPropBody.learnBtn)
            {
               _loc6_ = _loc2_ + "个" + ItemVoManager.getIns().getPropName(_loc7_);
               _loc4_ += "消耗" + _loc6_ + "可立即解锁该技能";
               TipsManager.getIns().showSimple(TipsManager.white(_loc4_),clickPropBody);
            }
            if(!clickPropBody.lock && !clickPropBody.learnBtn)
            {
               _loc3_ = "Lv" + _loc9_.getSkillVoById(clickPropBody.prop.skillVo.id).level;
               _loc4_ = clickPropBody.prop.skillVo.name + _loc3_ + "\n" + clickPropBody.prop.skillVo.description;
               TipsManager.getIns().showSimple(TipsManager.white(_loc4_),clickPropBody);
            }
         }
      }
      
      public function updateProperty() : void
      {
         var _loc1_:HorseConfigVO = HorseModelManager.getIns().currentHorse.horseConfigVo;
         sm_progress.value = _loc1_.hpQualification / _loc1_.hpQualificationMax;
         gj_progress.value = _loc1_.atkQualification / _loc1_.atkQualificationMax;
         fy_progress.value = _loc1_.defQualification / _loc1_.defQualificationMax;
         mainPanel.txt_sm.text = _loc1_.hpQualification + "/" + _loc1_.hpQualificationMax;
         mainPanel.txt_gj.text = _loc1_.atkQualification + "/" + _loc1_.atkQualificationMax;
         mainPanel.txt_fy.text = _loc1_.defQualification + "/" + _loc1_.defQualificationMax;
      }
      
      public function update() : void
      {
         updateProperty();
         updateSkill();
      }
      
      protected function addRefineBtn(param1:PropBodySkill, param2:Object) : void
      {
         var _loc3_:McButton = new McButton();
         var _loc4_:MovieClip = getMovieClip("btn_refine");
         _loc3_.buttonmc = _loc4_;
         _loc3_.addEvent();
         _loc3_.isButtonModel = true;
         _loc3_.newAddEventListener("event-up",onRefineHandler);
         _loc3_.newAddEventListener("event-over",onRefineHandler);
         _loc3_.data = param2;
         this.addChild(_loc4_);
         btns.push(_loc3_);
         _loc4_.x = param1.x + 40;
         _loc4_.y = param1.y + 205;
      }
      
      private function updateSkill() : void
      {
         var _loc3_:PropBodySkill = null;
         var _loc4_:Object = null;
         var _loc6_:Boolean = false;
         var _loc5_:int = 0;
         var _loc8_:HorseInfoVo = HorseModelManager.getIns().currentHorse;
         var _loc7_:int = 0;
         removePropAll();
         var _loc2_:int = 0;
         var _loc1_:Array = _loc8_.horseConfigVo.getSkillIds().concat();
         if(_loc8_.horseConfigVo.aoyiSkill > 0)
         {
            _loc1_.push({
               "id":_loc8_.horseConfigVo.aoyiSkill,
               "openLev":0
            });
         }
         _loc7_ = 0;
         while(_loc7_ < _loc1_.length)
         {
            _loc4_ = _loc1_[_loc7_];
            _loc3_ = propMessage.propBodys[_loc7_];
            _loc3_.visible = true;
            _loc3_.addEvent();
            _loc3_.newAddEventListener("click",onMouseHandler);
            _loc3_.newAddEventListener("mouseOver",onMouseHandler);
            _loc3_.addPropSkill(new PropSkill(_loc4_.id,null,false,true));
            _loc3_.data = _loc7_ + 1;
            _loc6_ = false;
            _loc5_ = 0;
            while(_loc5_ < _loc8_.horseSkillVos.length)
            {
               if(_loc4_.id == _loc8_.horseSkillVos[_loc5_].skillId)
               {
                  _loc6_ = true;
               }
               _loc5_++;
            }
            if(_loc6_ == false)
            {
               _loc2_++;
               if(_loc8_.horseItemVo.level >= _loc4_.openLev && (_loc4_.id == _loc8_.horseConfigVo.aoyiSkill || int(_loc8_.horseConfigVo.openEffects[_loc7_]) > 0))
               {
                  _loc3_.addLearnBtn(getMovieClip("learn_btn_mc"));
               }
               else
               {
                  _loc3_.addLock(MaterialManager.getIns().getBitmap("min_lock"));
               }
            }
            if(_loc6_)
            {
               addRefineBtn(_loc3_,{
                  "vo":_loc8_,
                  "id":_loc4_.id
               });
            }
            _loc7_++;
         }
         if(_loc2_ == 0)
         {
            skillTxt.text = "";
         }
         else
         {
            skillTxt.text = "悬停查看技能解锁条件";
         }
      }
      
      override public function dispose() : void
      {
         if(sm_progress)
         {
            sm_progress.dispose();
            gj_progress.dispose();
            fy_progress.dispose();
            propMessage.dispose();
         }
         super.dispose();
      }
   }
}

