package modules.skill.view
{
   import flash.text.TextField;
   import models.vo.SkillConfigVO;
   import models.vo.module.SkillAwakeningVo;
   import models.vo.players.FightSkillVo;
   import modules.basic.BasicView;
   import modules.skill.model.SkillUpgradeModel;
   import modules.utils.CreateComponent;
   import modules.utils.propskill.PropSkill;
   
   public class AwakenView extends BasicView
   {
      
      private var txt_jnmc:TextField;
      
      private var txt_jnmc1:TextField;
      
      private var txt_jnsm1:TextField;
      
      private var txt_jnmc2:TextField;
      
      private var txt_jnsm2:TextField;
      
      private var txt_jxd1:TextField;
      
      private var txt_jxd2:TextField;
      
      private var txt_yqd:TextField;
      
      private var icon:PropSkill;
      
      private var awakenVos:Vector.<SkillAwakeningVo>;
      
      public function AwakenView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "skill";
         mainPanel = getMovieClip("awaken_panel");
         this.addChild(mainPanel);
         txt_jnmc = CreateComponent.createTextField(384.35,143.75,162.95,27.45,"center",20,16777215,true);
         this.addChild(txt_jnmc);
         txt_jnmc1 = CreateComponent.createTextField(249.45,288.75,119.9,25.1,"left",18,16776960,true);
         this.addChild(txt_jnmc1);
         txt_jnsm1 = CreateComponent.createTextMultiline(246.4,316.85,220,100,"left",16,0,false);
         this.addChild(txt_jnsm1);
         txt_jxd1 = CreateComponent.createTextField(350.35,385.75,91.95,25.1,"left",16,0,false);
         this.addChild(txt_jxd1);
         txt_jnmc2 = CreateComponent.createTextField(498.45,288.75,119.9,25.1,"left",18,16776960,true);
         this.addChild(txt_jnmc2);
         txt_jnsm2 = CreateComponent.createTextMultiline(495.4,316.85,220,100,"left",16,0,false);
         this.addChild(txt_jnsm2);
         txt_jxd2 = CreateComponent.createTextField(599.35,385.75,91.95,25.1,"left",16,0,false);
         this.addChild(txt_jxd2);
         txt_yqd = CreateComponent.createTextField(599.35,385.75,91.95,25.1,"center",16,0,false);
         this.addChild(txt_yqd);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:SkillConfigVO = null;
         mainPanel.btn_jx1.mouseEnabled = mainPanel.btn_jx2.mouseEnabled = true;
         mainPanel.arrow1.gotoAndStop(1);
         mainPanel.arrow2.gotoAndStop(1);
         mainPanel.bg_jx1.gotoAndStop(1);
         mainPanel.bg_jx2.gotoAndStop(1);
         imageIsGray(mainPanel.btn_jx1,false);
         imageIsGray(mainPanel.btn_jx2,false);
         mainPanel.btn_jx1.visible = mainPanel.btn_jx2.visible = true;
         txt_yqd.text = "";
         awakenVos = new Vector.<SkillAwakeningVo>();
         var _loc5_:Array = param1.awakeningId.split(";");
         _loc3_ = _loc3_ = SkillUpgradeModel.getIns().getSkillConfigVOByID(param1.skillId);
         var _loc2_:SkillAwakeningVo = SkillUpgradeModel.getIns().getSkillAwakening(int(_loc5_[0]));
         var _loc4_:SkillAwakeningVo = SkillUpgradeModel.getIns().getSkillAwakening(int(_loc5_[1]));
         awakenVos.push(_loc2_,_loc4_);
         txt_jnmc.text = _loc3_.name;
         txt_jnmc1.text = _loc2_.name;
         txt_jnsm1.text = _loc2_.describe;
         txt_jnmc2.text = _loc4_.name;
         txt_jnsm2.text = _loc4_.describe;
         txt_jxd1.text = "" + _loc2_.awakeningCount;
         txt_jxd2.text = "" + _loc4_.awakeningCount;
         if(icon)
         {
            icon.removeFromParent(true);
            icon = null;
         }
         icon = new PropSkill(_loc3_.id);
         icon.x = icon.y = 8;
         mainPanel.skillBody.addChild(icon);
         checkIsAwanken(param1.skillId);
      }
      
      public function update(param1:int) : void
      {
         checkIsAwanken(param1);
      }
      
      public function get isCanSend() : Boolean
      {
         return mainPanel.arrow1.currentFrame != mainPanel.arrow2.currentFrame;
      }
      
      public function resetUpdate() : void
      {
         txt_yqd.text = "";
         mainPanel.btn_jx1.visible = true;
         mainPanel.btn_jx2.visible = true;
         mainPanel.btn_jx1.mouseEnabled = true;
         mainPanel.btn_jx2.mouseEnabled = true;
         imageIsGray(mainPanel.btn_jx1,false);
         imageIsGray(mainPanel.btn_jx2,false);
         mainPanel.arrow1.gotoAndStop(1);
         mainPanel.arrow2.gotoAndStop(1);
         mainPanel.bg_jx1.gotoAndStop(1);
         mainPanel.bg_jx2.gotoAndStop(1);
      }
      
      private function checkIsAwanken(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:FightSkillVo = SkillUpgradeModel.getIns().getFightSkillVoByid(param1);
         if(_loc2_ && _loc2_.awakeSkId > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < awakenVos.length)
            {
               if(awakenVos[_loc3_].id == _loc2_.awakeSkId)
               {
                  if(_loc3_ == 0)
                  {
                     mainPanel.btn_jx1.visible = false;
                     txt_yqd.x = mainPanel.btn_jx1.x + 40;
                     txt_yqd.y = mainPanel.btn_jx1.y + 5;
                     txt_yqd.text = "已觉醒";
                     imageIsGray(mainPanel.btn_jx2,true);
                     mainPanel.btn_jx2.mouseEnabled = false;
                     mainPanel.arrow1.gotoAndStop(2);
                     mainPanel.bg_jx1.gotoAndStop(2);
                  }
                  else
                  {
                     mainPanel.btn_jx2.visible = false;
                     txt_yqd.x = mainPanel.btn_jx2.x + 40;
                     txt_yqd.y = mainPanel.btn_jx2.y + 5;
                     txt_yqd.text = "已觉醒";
                     imageIsGray(mainPanel.btn_jx1,true);
                     mainPanel.btn_jx1.mouseEnabled = false;
                     mainPanel.arrow2.gotoAndStop(2);
                     mainPanel.bg_jx2.gotoAndStop(2);
                  }
               }
               _loc3_++;
            }
         }
      }
   }
}

