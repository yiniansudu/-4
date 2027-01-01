package modules.pet.view.refine
{
   import modules.utils.PercentText;
   import flash.text.TextField;
   import models.vo.horse.HorseSkillLevVo;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.propskill.PropBodySkill;
   import modules.utils.propskill.PropMessage;
   import modules.utils.propskill.PropSkill;
   import org.moon.TextManager;
   
   public class PetSkillUpgradeView extends BasicView
   {
      
      protected var propMessage:PropMessage;
      
      protected var txtName:TextField;
      
      protected var txtTips:TextField;
      
      protected var txtLevel:TextField;
      
      protected var txtConsume:TextField;
      
      protected var txtCurr:TextField;
      
      protected var txtNext:TextField;
      
      protected var txtNum:TextField;
      
      protected var txtDownTip:TextField;
      
      protected var infoVo:PetInfoVo;
      
      protected var skillId:int;
      
      protected var myNum:int;
      
      protected var needNum:int;
      
      protected var needItemId:Number;
      
      public function PetSkillUpgradeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("skillUpgrade");
         super.render();
         this.createPropSkillMessage(431,133,1);
         txtName = this.createTextField(400,195,118,27,"center",20);
         txtTips = this.createTextField(324,227,276,24,"center",16,2822921,false);
         txtLevel = this.createTextField(385,290,155,27,"center",20,9120512,false);
         txtConsume = this.createTextField(385,324,155,27,"center",20,9120512,false);
         txtCurr = this.createTextField(372,387,49,27,"center",20,9120512,false);
         txtNext = this.createTextField(498,387,49,27,"center",20,9120512,false);
         txtNum = this.createTextField(293,500,55,25,"left",18);
         txtDownTip = this.createTextField(249,387,130,27,"left",18,2822921,false);
         this.getBtn("btn_cancel").x = this.getBtn("btn_upgrade_more").x;
      }
      
      protected function createPropSkillMessage(param1:int, param2:int, param3:int) : void
      {
         propMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),param3,6,6,0);
         propMessage.x = param1;
         propMessage.y = param2;
         this.addChild(propMessage);
      }
      
      public function setData(param1:Object) : void
      {
         infoVo = param1.vo;
         skillId = param1.id;
         update();
         this.hide("btn_cancel");
      }
      
      public function skillUpgrade() : void
      {
         infoVo.skillUpgrade(skillId);
         update();
      }
      
      public function update() : void
      {
         var _loc1_:HorseSkillLevVo = null;
         var _loc3_:int = infoVo.getSkillVoById(skillId).level;
         var _loc2_:String = skillId + "_" + _loc3_;
         var _loc5_:String = skillId + "_" + (_loc3_ + 1);
         var _loc6_:HorseSkillLevVo = Unify.vo(_loc2_,"HorseSkillLev.xml");
         if(ItemVoManager.getIns().hasConfigVoById(_loc5_,"HorseSkillLev.xml"))
         {
            _loc1_ = Unify.vo(_loc5_,"HorseSkillLev.xml");
         }
         var _loc4_:PropBodySkill = propMessage.propBodys[0];
         _loc4_.addPropSkill(new PropSkill(skillId,null,false,true));
         txtName.text = _loc6_.name + "Lv." + _loc6_.level;
         if(_loc4_.prop.skillVo.description.length > 56)
         {
            TextManager.setFontSize(txtTips,12,1);
         }
         else
         {
            TextManager.setFontSize(txtTips,16,4);
         }
         txtTips.text = _loc4_.prop.skillVo.description;
         if(_loc1_)
         {
            needNum = _loc1_.num;
            needItemId = _loc1_.itemId;
            this.shows(["btn_upgrade","btn_upgrade_more","arrow"]);
            txtLevel.text = "宠物等级到达：" + _loc1_.horseLev;
            txtConsume.text = "消耗幻梦果：" + needNum;
            txtCurr.text = PercentText.points(_loc6_.skillPower);
            txtNext.text = PercentText.points(_loc1_.skillPower);
            txtDownTip.text = "技能强度提升：";
            txtDownTip.x = 247;
         }
         else
         {
            this.hides(["btn_upgrade","btn_upgrade_more","btn_cancel","arrow"]);
            txtLevel.text = "宠物技能当前已满级";
            txtConsume.text = "";
            txtCurr.text = "";
            txtNext.text = "";
            txtDownTip.text = "技能强度：" + PercentText.points(_loc6_.skillPower);
            txtDownTip.x = 388;
         }
         myNum = Unify.getItemNumById(_loc6_.itemId);
         txtNum.text = "" + myNum;
      }
      
      public function get param() : Object
      {
         return {
            "entityId":infoVo.petItemVo.entityId,
            "skillId":skillId
         };
      }
      
      public function get pData() : Object
      {
         return {
            "itemId":needItemId,
            "itemNum":needNum
         };
      }
      
      public function get hasItem() : Boolean
      {
         return true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

