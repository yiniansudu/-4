package modules.signIn
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.LandingReward07Vo;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   
   public class SignIn2016Module extends ModuleBasic
   {
      
      private var propMessage:PropMessage;
      
      private var txt:TextField;
      
      private var txt1:TextField;
      
      private var txt2:TextField;
      
      public function SignIn2016Module()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "signIn";
         mainContent = getMovieClip("main2016_panel");
         this.addChild(mainContent);
         propMessage = createPropBodyMessage(384,287,3,3,8);
         txt = CreateComponent.createTextField(422,243,104,32,"center",24,16777215);
         this.addChild(txt);
         txt1 = this.createtTitleTextMultiline(318,450,324,70,"",0,20,16777196,true);
         txt2 = this.createTextField(438,507,84,28,"center",20,16095281);
         txt1.htmlText = TipsManager.align(Unify.tip(267));
         txt2.text = Unify.tip(268);
         update();
         addProp();
      }
      
      private function addProp() : void
      {
         var _loc2_:Array = null;
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc5_:LandingReward07Vo = SignInModelManager.getIns().getLandingReward();
         if(_loc5_)
         {
            _loc2_ = _loc5_.propId.split(";");
            _loc1_ = _loc5_.num.split(";");
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = new ItemVo();
               _loc3_.id = int(_loc2_[_loc4_]);
               _loc3_.count = int(_loc1_[_loc4_]);
               propMessage.propBodys[_loc4_].addPropByItemVo(_loc3_);
               _loc4_++;
            }
            addPropBodyEvent(propMessage);
         }
         else
         {
            Unify.hide(propMessage.propBodys[0],propMessage.propBodys[1],getBtn("btn_lq"));
            txt.text = "领取完";
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function update() : void
      {
         mainContent.icon.visible = false;
         txt.text = "第" + SignInModelManager.getIns().enterDay + "天";
         if(SignInModelManager.getIns().hasGift() == false)
         {
            imageIsGray(getBtn("btn_lq"),true);
            getBtn("btn_lq").mouseEnabled = false;
            getBtn("btn_lq").visible = false;
            mainContent.icon.visible = true;
            mainContent.icon.y = getBtn("btn_lq").y;
         }
      }
      
      override public function destroy() : void
      {
         removePropBodyAll(propMessage);
         propMessage = null;
         super.destroy();
      }
   }
}

