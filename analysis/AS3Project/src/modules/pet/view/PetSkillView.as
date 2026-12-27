package modules.pet.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.PetConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import models.vo.pet.PetSkillConfigVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.pet.model.PetModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.propskill.PropBodySkill;
   import modules.utils.propskill.PropMessage;
   import modules.utils.propskill.PropSkill;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNextPrevNumBar;
   import org.moon.sun.McProgressBar;
   
   public class PetSkillView extends BasicView
   {
      
      protected var sm_progress:McProgressBar;
      
      protected var gj_progress:McProgressBar;
      
      protected var fy_progress:McProgressBar;
      
      protected var propMessage:PropMessage;
      
      protected var onePageNum:int = 17;

      protected var skillPage:int = 1;

      protected var skillPageBar:McNextPrevNumBar;
      
      protected var clickPropBody:PropBodySkill;
      
      protected var mcBtns:Vector.<McButton> = new Vector.<McButton>();
      
      public var consumeData:Object = {};
      
      public function PetSkillView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "pet";
         mainPanel = getMovieClip("skill_panel");
         this.addChild(mainPanel);
         sm_progress = getMcProgress(mainPanel["sm_progress"]);
         gj_progress = getMcProgress(mainPanel["gj_progress"]);
         fy_progress = getMcProgress(mainPanel["fy_progress"]);
         createPropSkillMessage();
      }
      
      protected function createPropSkillMessage() : void
      {
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),onePageNum,6,5,5);
         // The 17-slot grid uses the same 6-column skin as the small panel.
         // Keep every learned skill, open space and lock inside the right pane.
         propMessage.scaleX = propMessage.scaleY = Math.min(1,300 / propMessage.width,138 / propMessage.height);
         propMessage.x = 498;
         propMessage.y = 364;
         this.addChild(propMessage);
         skillPageBar = new McNextPrevNumBar();
         skillPageBar.setPageNum(9);
         skillPageBar.setData(getSkillPageCount());
         skillPageBar.createPageBar(640,520);
         skillPageBar.newAddEventListener("change",onNumTabBarHandler);
         this.addChild(skillPageBar);
      }

      private function getSkillSlotCount() : int
      {
         return PetModelManager.getIns().petSkillConfigVos.length;
      }

      private function getSkillPageCount() : int
      {
         return Math.max(1,Math.ceil(getSkillSlotCount() / onePageNum));
      }

      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         skillPage = Math.max(1,Math.min(getSkillPageCount(),int(param1.data)));
         updateSkill();
      }
      
      private function removePropAll() : void
      {
         var _loc1_:PropBodySkill = null;
         var _loc2_:int = 0;
         propMessage.removePropAll();
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            _loc1_.removeLearnBtn();
            _loc1_.addLock(MaterialManager.getIns().getBitmap("min_lock"));
            _loc1_.removeEvent();
            _loc1_.newRemoveEventListener("click",onMouseHandler);
            _loc1_.newRemoveEventListener("mouseOver",onMouseHandler);
            _loc2_++;
         }
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc4_:PetInfoVo = null;
         var _loc3_:String = null;
         clickPropBody = param1.currentTarget as PropBodySkill;
         var _loc2_:String = "";
         if(param1.type == "mouseOver")
         {
            if(clickPropBody.lock)
            {
               TipsManager.getIns().showSimple(TipsManager.white("悟性不再限制技能栏数量。技能栏按宠物技能表开放，共" + getSkillSlotCount() + "格，当前第" + skillPage + "/" + getSkillPageCount() + "页。启灵果仍只会从本宠物原生技能和共享被动中领悟，不会领悟其他宠物专属技能。"),clickPropBody);
            }
            else
            {
               if(clickPropBody.data.describe != null)
               {
                  _loc2_ = clickPropBody.prop.skillVo.name + "\n" + clickPropBody.data.describe;
               }
               else
               {
                  _loc4_ = PetModelManager.getIns().currentPet;
                  _loc3_ = "Lv" + _loc4_.getSkillVoById(clickPropBody.prop.skillVo.id).level;
                  _loc2_ = clickPropBody.prop.skillVo.name + _loc3_ + "\n" + clickPropBody.prop.skillVo.description;
               }
               TipsManager.getIns().showSimple(TipsManager.white(_loc2_),clickPropBody);
            }
         }
      }
      
      public function updateProperty() : void
      {
         var _loc2_:PetConfigVO = PetModelManager.getIns().currentPet.petConfigVo;
         var _loc1_:PetItemVo = PetModelManager.getIns().currentPet.petItemVo;
         sm_progress.value = _loc1_.hpQualification / _loc2_.hpQuaMax;
         gj_progress.value = _loc1_.atkQualification / _loc2_.atkQuaMax;
         fy_progress.value = _loc1_.defQualification / _loc2_.defQuaMax;
         mainPanel.txt_sm.text = _loc1_.hpQualification + "/" + _loc2_.hpQuaMax;
         mainPanel.txt_gj.text = _loc1_.atkQualification + "/" + _loc2_.atkQuaMax;
         mainPanel.txt_fy.text = _loc1_.defQualification + "/" + _loc2_.defQuaMax;
      }
      
      public function update() : void
      {
         updateProperty();
         updateSkill();
         updateAoYi();
      }
      
      private function updateAoYi() : void
      {
         var _loc2_:PetInfoVo = PetModelManager.getIns().currentPet;
         var _loc1_:SimpleButton = mainPanel["btn_aoyi"] as SimpleButton;
         _loc1_.removeEventListener("mouseOver",onClickAoYi);
         _loc1_.removeEventListener("click",onClickAoYi);
         _loc1_.addEventListener("mouseOver",onClickAoYi);
         _loc1_.addEventListener("click",onClickAoYi);
         _loc1_.visible = false;
         if(_loc2_.petConfigVo.grow == 3)
         {
            _loc1_.visible = true;
            if(_loc2_.hasAoYiSkill)
            {
               _loc1_.visible = false;
            }
         }
      }
      
      private function onClickAoYi(param1:MouseEvent) : void
      {
         var str:String;
         var petItemVo:PetItemVo;
         var num:int;
         var isSkill:Boolean;
         var isItem:Boolean;
         var warnBar:WarnBar;
         var e:MouseEvent = param1;
         var btnAoYi:SimpleButton = mainPanel["btn_aoyi"] as SimpleButton;
         var vo:PetInfoVo = PetModelManager.getIns().currentPet;
         var propName:String = ItemVoManager.getIns().getPropName(vo.petConfigVo.aoyiItemId);
         if(e.type == "mouseOver")
         {
            str = Unify.tip(111,propName);
            TipsManager.getIns().showSimple(TipsManager.white(str),btnAoYi);
         }
         else
         {
            petItemVo = vo.petItemVo;
            num = petItemVo.getFosterValue();
            isSkill = vo.petSkillVos.length < getSkillSlotCount();
            isItem = Boolean(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(vo.petConfigVo.aoyiItemId));
            if(num < vo.petConfigVo.aoyiTrainMax)
            {
               CreateComponent.createAutoWarnBar("宠物培养总天赋点需要达到6点");
               return;
            }
            if(isSkill == false)
            {
               CreateComponent.createAutoWarnBar("技能栏不足，请预留一个技能栏");
               return;
            }
            if(isItem == false)
            {
               CreateComponent.createAutoWarnBar(propName + "道具不足");
               return;
            }
            warnBar = CreateComponent.createWarnBar("是否消耗" + propName + "，领悟奥义技能");
            warnBar.newAddEventListener("sure",(function():*
            {
               var onWarnBar:Function;
               return onWarnBar = function(param1:MoonEvent):void
               {
                  newDispatchEvent("AO_YI",{"entityId":petItemVo.entityId});
               };
            })());
         }
      }
      
      private function updateSkill() : void
      {
         var _loc6_:PropBodySkill = null;
         var _loc3_:McButton = null;
         var _loc2_:MovieClip = null;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc5_:PetSkillConfigVo = null;
         var _loc4_:String = null;
         var _loc11_:PetInfoVo = PetModelManager.getIns().currentPet;
         var _loc9_:int = 0;
         removePropAll();
         var _loc1_:int = getSkillSlotCount();
         var _loc10_:int = (skillPage - 1) * onePageNum;
         var _loc12_:int = Math.min(onePageNum,_loc1_ - _loc10_);
         if(_loc10_ >= _loc1_)
         {
            skillPage = 1;
            _loc10_ = 0;
            _loc12_ = Math.min(onePageNum,_loc1_);
         }
         _loc9_ = 0;
         while(_loc9_ < mcBtns.length)
         {
            _loc3_ = mcBtns[_loc9_];
            _loc3_.removeEvent();
            _loc3_.newRemoveEventListener("event-up",onSkill);
            _loc3_.newRemoveEventListener("event-over",onSkill);
            _loc3_.dispose();
            _loc9_++;
         }
         mcBtns.length = 0;
         _loc9_ = 0;
         while(_loc9_ < _loc12_)
         {
            _loc6_ = propMessage.propBodys[_loc9_];
            _loc6_.visible = true;
            _loc6_.removeLock();
            _loc6_.removeLearnBtn();
            _loc2_ = getMovieClip("addSkill");
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc2_;
            _loc3_.name = "add";
            _loc6_.addLearnBtn(_loc2_,10,10);
            mcBtns.push(_loc3_);
            _loc9_++;
         }
         while(_loc9_ < onePageNum)
         {
            _loc6_ = propMessage.propBodys[_loc9_++];
            _loc6_.addEvent();
            _loc6_.newAddEventListener("mouseOver",onMouseHandler);
         }
         Unify.arraySortByParam(_loc11_.petSkillVos,"order");
         _loc9_ = _loc10_;
         while(_loc9_ < _loc11_.petSkillVos.length && _loc9_ < _loc10_ + _loc12_)
         {
            _loc7_ = _loc11_.petSkillVos[_loc9_];
            _loc8_ = int(_loc7_.skillId);
            _loc6_ = propMessage.propBodys[_loc9_ - _loc10_];
            _loc6_.visible = true;
            _loc6_.addEvent();
            _loc6_.newAddEventListener("click",onMouseHandler);
            _loc6_.newAddEventListener("mouseOver",onMouseHandler);
            _loc6_.addPropSkill(new PropSkill(_loc8_,null,false,true));
            _loc6_.data.describe = _loc7_.describe;
            _loc6_.removeLock();
            _loc6_.removeLearnBtn();
            _loc5_ = PetModelManager.getIns().getPetSkillConfigById(_loc8_);
            _loc4_ = (!_loc5_ || _loc5_.type == 0) ? "btn_refine" : "removeSkill";
            _loc2_ = getMovieClip(_loc4_);
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc2_;
            _loc3_.name = _loc7_.skillId;
            _loc2_.name = _loc4_;
            if(_loc4_ == "removeSkill")
            {
               _loc6_.addLearnBtn(_loc2_,42,-4);
            }
            else
            {
               _loc6_.addLearnBtn(_loc2_,36,33);
            }
            mcBtns.push(_loc3_);
            _loc9_++;
         }
         _loc9_ = _loc12_;
         while(_loc9_ < onePageNum)
         {
            _loc6_ = propMessage.propBodys[_loc9_++];
            _loc6_.visible = false;
         }
         _loc9_ = 0;
         while(_loc9_ < mcBtns.length)
         {
            _loc3_ = mcBtns[_loc9_];
            _loc3_.addEvent();
            _loc3_.isButtonModel = true;
            _loc3_.newAddEventListener("event-up",onSkill);
            _loc3_.newAddEventListener("event-over",onSkill);
            _loc9_++;
         }
      }
      
      private function onSkill(param1:MoonEvent) : void
      {
         var str:String;
         var itemVo:ItemVo;
         var name:String;
         var warnStr:String;
         var sendMessage:*;
         var e:MoonEvent = param1;
         var mc:McButton = e.currentTarget as McButton;
         var param:Object = {};
         if(mc.name == "add")
         {
            param.itemId = 158100001;
            str = ItemVoManager.getIns().getTipsContentById(68);
         }
         else
         {
            param.itemId = 157100001;
            param.skillId = mc.name;
            str = "遗忘此技能";
         }
         if(e.type == "event-up")
         {
            sendMessage = function():void
            {
               newDispatchEvent("scene.playerHandler.useItem1",param);
            };
            if(mc.buttonmc.name == "btn_refine")
            {
               newDispatchEvent("OPEN_SKILL_UPGRADE",param);
               return;
            }
            itemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(param.itemId);
            if(itemVo && itemVo.count > 0)
            {
               name = ItemVoManager.getIns().getPropName(param.itemId);
               if(mc.name == "add")
               {
                  warnStr = "是否消耗一个" + name + "学习新技能？";
               }
               else
               {
                  warnStr = "是否消耗一个" + name + "遗忘此技能？";
               }
               this.againSure(0,warnStr).backFunction = sendMessage;
            }
            else
            {
               Unify.checkAndFastBuy(param.itemId,1,sendMessage);
            }
         }
         else
         {
            TipsManager.getIns().showSimple(TipsManager.white(str),mc.buttonmc);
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
         if(skillPageBar)
         {
            skillPageBar.newRemoveEventListener("change",onNumTabBarHandler);
            skillPageBar.removeFromParent(true);
            skillPageBar = null;
         }
         super.dispose();
      }
   }
}

