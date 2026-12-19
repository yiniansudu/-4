package modules.pet.view
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.pet.PetItemVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.horse.model.HorseModelManager;
   import modules.pet.model.PetModelManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.sun.McProgressBar;
   
   public class AttributeResetView extends BasicView
   {
      
      protected var sm_progress:McProgressBar;
      
      protected var gj_progress:McProgressBar;
      
      protected var fy_progress:McProgressBar;
      
      protected var propMessage:PropMessage;
      
      protected var itemIds:Array = [];
      
      protected var itemVo:PetItemVo;
      
      public function AttributeResetView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("feed_panel_sure");
         super.render();
         sm_progress = getMcProgress(mainPanel["sm_progress"]);
         gj_progress = getMcProgress(mainPanel["gj_progress"]);
         fy_progress = getMcProgress(mainPanel["fy_progress"]);
         propMessage = this.createPropBodyMessage(298,413,4,4,38);
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:Number = NaN;
         var _loc4_:Object = null;
         itemIds = CommonConfig.attributeResetPropId.split(";");
         var _loc3_:int = (type - 1) * 4;
         itemIds = itemIds.splice(_loc3_,4);
         this.removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < itemIds.length)
         {
            _loc2_ = propMessage.propBodys[_loc5_];
            _loc1_ = Number(itemIds[_loc5_]);
            _loc2_.addPropByItemVo(new ItemVo(_loc1_,0));
            _loc4_ = Unify.getFmAndFzById(_loc1_);
            _loc2_.addFenShu(_loc4_.show,_loc4_.color);
            _loc5_++;
         }
         this.addPropBodyEvent(propMessage);
         this.updateProperty();
         this.updateChange();
      }
      
      public function updateProperty() : void
      {
         var _loc1_:Object = null;
         if(type == 1)
         {
            _loc1_ = PetModelManager.getIns().currentPet.petConfigVo;
            itemVo = PetModelManager.getIns().currentPet.petItemVo;
         }
         else
         {
            _loc1_ = HorseModelManager.getIns().currentHorse.horseConfigVo;
            itemVo = HorseModelManager.getIns().currentHorse.horseItemVo;
         }
         sm_progress.value = itemVo.hpQualification / _loc1_.hpQuaMax;
         gj_progress.value = itemVo.atkQualification / _loc1_.atkQuaMax;
         fy_progress.value = itemVo.defQualification / _loc1_.defQuaMax;
         mainPanel.txt_sm_exp.text = itemVo.hpQualification + "/" + _loc1_.hpQuaMax;
         mainPanel.txt_gj_exp.text = itemVo.atkQualification + "/" + _loc1_.atkQuaMax;
         mainPanel.txt_fy_exp.text = itemVo.defQualification + "/" + _loc1_.defQuaMax;
         mainPanel["txt_sm"].text = Math.round(_loc1_.hpMax);
         mainPanel["txt_gj"].text = Math.round(_loc1_.atk);
         mainPanel["txt_hx"].text = Math.round(_loc1_.reHP);
         mainPanel["txt_fy"].text = Math.round(_loc1_.phyDef);
      }
      
      public function emptyText() : void
      {
         mainPanel.txt_sm_change.text = "";
         mainPanel.txt_gj_change.text = "";
         mainPanel.txt_fy_change.text = "";
      }
      
      public function updateChange(param1:Object = null) : void
      {
         var sm_new:int;
         var gj_new:int;
         var fy_new:int;
         var sm_old:int;
         var gj_old:int;
         var fy_old:int;
         var colors:Array;
         var value:int;
         var setText:*;
         var btn:SimpleButton;
         var data:Object = param1;
         emptyText();
         if(data != null)
         {
            setText = function(param1:TextField, param2:int):void
            {
               var _loc3_:String = null;
               if(param2 != 0)
               {
                  _loc3_ = param2 > 0 ? "+" : "";
                  _loc3_ = TipsManager.selectColor(_loc3_ + param2,colors[param2 > 0 ? 0 : 1]);
                  param1.htmlText = _loc3_;
               }
               else
               {
                  trace("value=" + param2);
               }
            };
            sm_new = int(data.hpQualification || 0);
            gj_new = int(data.atkQualification || 0);
            fy_new = int(data.defQualification || 0);
            sm_old = itemVo.hpQualification;
            gj_old = itemVo.atkQualification;
            fy_old = itemVo.defQualification;
            colors = ["#46FF21","#FF382E"];
            if(sm_new > 0)
            {
               value = sm_new - sm_old;
               setText(mainPanel.txt_sm_change,value);
            }
            if(gj_new > 0)
            {
               value = gj_new - gj_old;
               setText(mainPanel.txt_gj_change,value);
            }
            if(fy_new > 0)
            {
               value = fy_new - fy_old;
               setText(mainPanel.txt_fy_change,value);
            }
            btn = this.getBtn("btn_change");
            if(Unify.objLength(data) < 3)
            {
               if(value < 0)
               {
                  this.buttonIsGray(btn,true);
               }
            }
         }
      }
      
      public function get type() : int
      {
         return moduleName == "pet" ? 1 : 2;
      }
      
      public function getItemIdByIndex(param1:int) : Number
      {
         return itemIds[param1];
      }
      
      public function initButton() : void
      {
         var _loc1_:SimpleButton = this.getBtn("btn_change");
         this.buttonIsGray(_loc1_,false);
         _loc1_ = this.getBtn("btn_retain");
         this.buttonIsGray(_loc1_,false);
      }
      
      public function allButtonGray() : void
      {
         emptyText();
         var _loc1_:SimpleButton = this.getBtn("btn_change");
         this.buttonIsGray(_loc1_,true);
         _loc1_ = this.getBtn("btn_retain");
         this.buttonIsGray(_loc1_,true);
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

