package modules.bodyStrong.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.BodyLevVo;
   import models.vo.module.BodyTrainVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.bodyStrong.model.BodyStrongModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.sun.McProgressBar;
   
   public class BSDoView extends BasicView
   {
      
      private var progress:McProgressBar;
      
      private var levelVo:BodyLevVo;
      
      private var body:Object;
      
      private var txtLev:TextField;
      
      private var txtAtt1:TextField;
      
      private var txtAtt2:TextField;
      
      private var txtTicket:TextField;
      
      private var txtExp:TextField;
      
      private var arrow:MovieClip;
      
      private var icon:MovieClip;
      
      private var propMessage:PropMessage;
      
      public function BSDoView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         this.moduleName = "bodyStrong";
         mainPanel = getMovieClip("doPanel");
         this.addChild(mainPanel);
         progress = this.getMcProgress(mainPanel["progress"]);
         progress.value = 0;
         arrow = mainPanel["arrow"];
         icon = mainPanel["icon"];
         propMessage = this.createPropBodyMessage(439,338,1);
         _loc2_ = 0;
         while(_loc2_ < mainPanel.numChildren)
         {
            _loc1_ = mainPanel.getChildAt(_loc2_) as SimpleButton;
            if(_loc1_)
            {
               _loc1_.addEventListener("click",onClick);
               _loc1_.addEventListener("mouseOver",onOver);
            }
            _loc2_++;
         }
         txtLev = this.createTextField(427,211,67,32,"center",24,16776960);
         txtAtt1 = this.createTextField(368,250,77,28,"center",20,0,false);
         txtAtt2 = this.createTextField(488,250,77,28,"center",20,0,false);
         txtTicket = this.createTextField(561,470,133,25,"left",18,16776960,true);
         txtExp = this.createTextField(472,286,70,28,"center",18,16777215,true);
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_.name != "btn_help")
         {
            if(_loc2_.name == "b_prop")
            {
               TipsManager.getIns().showSimpleById(152,param1.currentTarget as DisplayObject);
            }
            else if(_loc2_.name == "b_ticket")
            {
               TipsManager.getIns().showSimpleById(153,param1.currentTarget as DisplayObject);
            }
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name.split("_")[1];
         this.newDispatchEvent("event-click",_loc3_);
      }
      
      public function get ticket() : int
      {
         return levelVo.PointTicket;
      }
      
      public function setData(param1:int) : void
      {
         var _loc3_:BodyTrainVo = null;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Boolean = false;
         levelVo = ItemVoManager.getIns().getBodyLevId(param1);
         body = BodyStrongModelManager.getIns().curr[param1];
         addProp();
         var _loc8_:int = levelVo.expPos;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:Array = levelVo.attributV.split(";");
         if(body)
         {
            _loc7_ = int(body.level);
            _loc4_ = int(body.val);
            _loc3_ = ItemVoManager.getIns().getBodyTrainId(_loc7_);
            if(_loc3_)
            {
               _loc2_ = Unify.getArrayValueByCount(_loc6_,_loc7_);
               _loc9_ = Unify.getArrayValueByCount(_loc6_,_loc7_ + 1);
            }
         }
         else
         {
            _loc3_ = ItemVoManager.getIns().getBodyTrainId(0);
            _loc2_ = 0;
            _loc9_ = int(_loc6_[_loc7_]);
         }
         txtAtt1.text = AttributeValue.attributeToName(levelVo.attributeT) + _loc2_;
         txtAtt2.text = AttributeValue.attributeToName(levelVo.attributeT) + _loc9_;
         txtLev.text = "等级" + _loc7_;
         progress.value = _loc4_ / _loc3_.getValue(_loc8_);
         txtExp.text = _loc4_ + "/" + _loc3_.getValue(_loc8_);
         arrow.visible = true;
         txtAtt1.x = 367;
         if(_loc3_)
         {
            _loc5_ = _loc7_ < levelVo.levelMax;
            btnIsMouseEnabled(getBtn("b_prop"),_loc5_);
            btnIsMouseEnabled(getBtn("b_ticket"),_loc5_);
            if(_loc7_ >= levelVo.levelMax)
            {
               progress.value = 1;
               txtExp.text = "已经满级";
               txtAtt1.x = 420;
               txtAtt2.text = "";
               arrow.visible = false;
            }
         }
         txtTicket.text = "" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
         icon.gotoAndStop(param1 - 10000);
      }
      
      private function addProp() : void
      {
         var _loc4_:uint = 0;
         var _loc3_:PropBody = propMessage.propBodys[0];
         removePropBodyAll(propMessage);
         var _loc5_:ItemVo = new ItemVo();
         _loc5_.id = levelVo.propId;
         _loc5_.count = 0;
         _loc3_.addPropByItemVo(_loc5_);
         addPropBodyEvent(propMessage);
         var _loc1_:int = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(_loc3_.prop.ID);
         var _loc2_:int = levelVo.propNum;
         if(_loc2_ > _loc1_)
         {
            _loc4_ = 16711680;
         }
         else
         {
            _loc4_ = 16777215;
         }
         _loc3_.addFenShu(_loc1_ + "/" + _loc2_,_loc4_);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         if(mainPanel)
         {
            _loc2_ = 0;
            while(_loc2_ < mainPanel.numChildren)
            {
               _loc1_ = mainPanel.getChildAt(_loc2_) as SimpleButton;
               if(_loc1_)
               {
                  _loc1_.removeEventListener("click",onClick);
                  _loc1_.removeEventListener("mouseOver",onOver);
               }
               _loc2_++;
            }
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
            mainPanel = null;
         }
         super.dispose();
      }
   }
}

