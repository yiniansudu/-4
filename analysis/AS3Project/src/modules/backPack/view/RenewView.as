package modules.backPack.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.FashionVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.prop.Prop;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McCheckBox;
   import org.moon.sun.McRadioGroup;
   import org.moon.utils.Scale9Image;
   
   public class RenewView extends BasicView
   {
      
      private var mcRadioGroup:McRadioGroup;
      
      private var prop:Prop;
      
      private var num:int = 5;
      
      private var background:Scale9Image;
      
      private var btnSure:McButton;
      
      private var btnCancel:McButton;
      
      private var data:Object = {};
      
      private var txtName:TextField;
      
      private var ybs:Array;
      
      public function RenewView()
      {
         super();
         this.moduleName = "backpack";
         _width = 470;
         _height = 200;
      }
      
      override protected function render() : void
      {
         mainPanel = getMovieClip("renew_panel");
         this.addChild(mainPanel);
         btnSure = createMcButton("btn_sure");
         btnCancel = createMcButton("btn_cancel");
         background = MaterialManager.getIns().getScale9Image("warn_background_2");
         background.x = 250;
         background.y = 130;
         txtName = this.createTextField(310,150,100,23,"left",20);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc4_:TextField = null;
         prop = param1 as Prop;
         var _loc6_:FashionVo = prop.fashionVo;
         var _loc3_:Array = _loc6_.renewTime.split(";");
         ybs = _loc6_.renewYB.split(";");
         data.entityId = prop.itemVo.entityId;
         data.renewId = 0;
         data.YB = int(ybs[data.renewId]);
         num = _loc3_.length;
         txtName.text = _loc6_.name;
         if(mcRadioGroup)
         {
            mcRadioGroup.newRemoveEventListener("change",onChange);
            mcRadioGroup.removeFromParent(true);
            mcRadioGroup = null;
         }
         mcRadioGroup = new McRadioGroup();
         _loc5_ = 0;
         while(_loc5_ < num)
         {
            if(_loc3_[_loc5_] == -1)
            {
               if(VipModelManager.getIns().vipVo.isRenewPermanent <= 0)
               {
                  break;
               }
            }
            _loc2_ = getMovieClip("check_box");
            _loc4_ = CreateComponent.createTextField(40,3,150,25,"left",20);
            _loc4_.text = changeDay(_loc3_[_loc5_]) + "（花费" + ybs[_loc5_] + "点券）";
            _loc2_.addChild(_loc4_);
            _loc2_.YB = ybs[_loc5_];
            mcRadioGroup.addMcCheckBox(getMcCheckBox(_loc2_));
            _loc5_++;
         }
         mcRadioGroup.gad = 10;
         mcRadioGroup.barIndex = 0;
         mcRadioGroup.newAddEventListener("change",onChange);
         mcRadioGroup.x = 310;
         mcRadioGroup.y = 227;
         this.addChild(mcRadioGroup);
         _height = 190 + num * 35;
         background.width = _width;
         background.height = _height;
         this.addChildAt(background,0);
         btnSure.buttonmc.y = background.y + background.height - 75;
         btnCancel.buttonmc.y = background.y + background.height - 75;
      }
      
      private function changeDay(param1:int) : String
      {
         if(param1 == -1)
         {
            return "永久";
         }
         return param1 + "天";
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         trace(param1);
         data.renewId = int(param1.data);
         data.YB = int(ybs[data.renewId]);
      }
      
      private function getMcCheckBox(param1:MovieClip) : McCheckBox
      {
         var _loc2_:McCheckBox = new McCheckBox();
         _loc2_.buttonmc = param1;
         return _loc2_;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         if(_loc2_.name.split("_")[0] == "btn")
         {
            if(_loc2_.name.split("_")[1] == "sure")
            {
               this.newDispatchEvent("change",data);
            }
            this.removeFromParent();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(mcRadioGroup)
         {
            mcRadioGroup = null;
         }
      }
   }
}

