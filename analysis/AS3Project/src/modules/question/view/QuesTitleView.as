package modules.question.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.QuestionVo;
   import modules.basic.BasicView;
   import modules.question.model.QuesModelManager;
   import modules.question.model.ResultVo;
   import modules.question.model.SurvivalAttrVo;
   import modules.question.model.SurvivalInfoVo;
   import modules.utils.CreateComponent;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McCheckBox;
   import org.moon.sun.McRadioGroup;
   
   public class QuesTitleView extends BasicView
   {
      
      private var txt_tm:TextField;
      
      private var txt_bljf:TextField;
      
      private var txt_js:TextField;
      
      private var txt_jk:TextField;
      
      private var txt_zl:TextField;
      
      private var txt_zh:TextField;
      
      private var txt_ml:TextField;
      
      private var txt_yq:TextField;
      
      private var txt_lq:TextField;
      
      private var txt_result1:TextField;
      
      private var txt_result2:TextField;
      
      private var textEffiect:TextEffect;
      
      private var roleMc:MovieClip;
      
      private var resultMc:MovieClip;
      
      private var mcRadioGroup:McRadioGroup;
      
      private var titleRoads:Array;
      
      private var animation:Animation;
      
      private var param:Object;
      
      public function QuesTitleView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "question";
         mainPanel = getMovieClip("title_panel");
         this.addChild(mainPanel);
         roleMc = mainPanel["roleMc"];
         resultMc = mainPanel["resultMc"];
         var _loc1_:Sprite = BasicUI.getRect(1000,1000);
         _loc1_.alpha = 0;
         resultMc.addChildAt(_loc1_,0);
         resultMc.visible = false;
         resultMc.btn_over.addEventListener("click",nextOrOver);
         resultMc.btn_go.addEventListener("click",nextOrOver);
         createText();
         createRadioGroup();
         createTitleRoad();
         createAnimation();
      }
      
      private function createAnimation() : void
      {
         animation = new Animation();
         animation.newAddEventListener("QJZ_END",nextTitle);
         animation.newAddEventListener("XDZ_END",showResultData);
      }
      
      private function nextTitle(param1:MoonEvent) : void
      {
         resultMc.visible = false;
         update();
         mcRadioGroup.devRadioInit();
      }
      
      private function showResultData(param1:MoonEvent) : void
      {
         this.newDispatchEvent("ANSWER",param);
      }
      
      private function nextOrOver(param1:MouseEvent) : void
      {
         if(param1.currentTarget == resultMc.btn_go)
         {
            this.addChild(animation);
            animation.play(2);
         }
         else
         {
            this.newDispatchEvent("GAME_OVER");
         }
      }
      
      private function createTitleRoad() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         titleRoads = [];
         _loc2_ = 1;
         while(_loc2_ <= 10)
         {
            _loc1_ = mainPanel["t_" + _loc2_];
            _loc1_.gotoAndStop(1);
            titleRoads.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function createRadioGroup() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:TextField = null;
         mcRadioGroup = new McRadioGroup();
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = getMovieClip("check_box");
            _loc2_ = CreateComponent.createTextMultiline(38,2,526,45,"left",18);
            _loc2_.text = "65432132";
            _loc1_.addChild(_loc2_);
            _loc1_.text = _loc2_;
            mcRadioGroup.addMcCheckBox(getMcCheckBox(_loc1_));
            _loc3_++;
         }
         mcRadioGroup.gad = 10;
         mcRadioGroup.newAddEventListener("change",onChange);
         mcRadioGroup.x = 280;
         mcRadioGroup.y = 280;
         this.addChild(mcRadioGroup);
      }
      
      private function getMcCheckBox(param1:MovieClip) : McCheckBox
      {
         var _loc2_:McCheckBox = new McCheckBox();
         _loc2_.buttonmc = param1;
         return _loc2_;
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         trace(param1);
         param = {"answer":int(param1.data) + 1};
         param.day = QuesModelManager.getIns().survivalInfoVo.currDay;
         this.addChild(animation);
         animation.play(1);
      }
      
      private function createText() : void
      {
         txt_bljf = CreateComponent.createTextField(57,81.1,76,29.8,"center",22,16777113);
         this.addChild(txt_bljf);
         txt_tm = CreateComponent.createTextMultiline(278.95,192.9,554,85.1,"center",20,16750848);
         this.addChild(txt_tm);
         txt_js = CreateComponent.createTextField(75,212.9,77,25.1,"center",18);
         this.addChild(txt_js);
         txt_jk = CreateComponent.createTextField(75,251.9,77,25.1,"center",18);
         this.addChild(txt_jk);
         txt_zl = CreateComponent.createTextField(75,290.9,77,25.1,"center",18);
         this.addChild(txt_zl);
         txt_zh = CreateComponent.createTextField(75,329.9,77,25.1,"center",18);
         this.addChild(txt_zh);
         txt_ml = CreateComponent.createTextField(75,367.85,77,25.1,"center",18);
         this.addChild(txt_ml);
         txt_yq = CreateComponent.createTextField(75,406.85,77,25.1,"center",18);
         this.addChild(txt_yq);
         txt_lq = CreateComponent.createTextField(75,445.85,77,25.1,"center",18);
         this.addChild(txt_lq);
         textEffiect = new TextEffect(txt_jk,txt_zl,txt_zh,txt_ml,txt_yq,txt_lq);
         txt_result1 = CreateComponent.createTextMultiline(134,35,410,60,"left",22);
         txt_result2 = CreateComponent.createTextField(134,98,410,31,"left",22,16776960);
         resultMc.addChild(txt_result1);
         resultMc.addChild(txt_result2);
      }
      
      public function resetData() : void
      {
         update();
         mcRadioGroup.devRadioInit();
      }
      
      public function showResult() : void
      {
         resultMc.visible = true;
         this.addChild(resultMc);
         var _loc1_:ResultVo = QuesModelManager.getIns().resultVo;
         var _loc2_:SurvivalInfoVo = QuesModelManager.getIns().survivalInfoVo;
         resultMc.icon.gotoAndStop(_loc1_.type);
         txt_result1.text = _loc1_.describe;
         txt_result2.text = _loc1_.attr;
         resultMc.btn_over.visible = false;
         resultMc.btn_go.visible = false;
         if(_loc2_.aresult == 1)
         {
            resultMc.btn_go.visible = true;
         }
         else
         {
            resultMc.btn_over.visible = true;
         }
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc2_:McCheckBox = null;
         var _loc1_:String = null;
         resultMc.visible = false;
         var _loc4_:SurvivalAttrVo = QuesModelManager.getIns().survivalAttrVo;
         var _loc6_:SurvivalInfoVo = QuesModelManager.getIns().survivalInfoVo;
         roleMc.gotoAndStop(_loc4_.id);
         txt_bljf.text = _loc6_.curPoint + "";
         txt_js.text = _loc4_.born + "";
         txt_jk.text = _loc4_.health + "";
         txt_zl.text = _loc4_.power + "";
         txt_zh.text = _loc4_.wisdom + "";
         txt_ml.text = _loc4_.charm + "";
         txt_yq.text = _loc4_.luck + "";
         txt_lq.text = _loc4_.smart + "";
         if(_loc4_.health <= 2)
         {
            txt_jk.textColor = 16711680;
         }
         else
         {
            txt_jk.textColor = 16777215;
         }
         textEffiect.play();
         var _loc3_:QuestionVo = ItemVoManager.getIns().getQuestionId(_loc6_.question[_loc6_.curQ]);
         txt_tm.text = _loc3_.title;
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc2_ = mcRadioGroup.getMcCheckBoxByIndex(_loc5_);
            _loc1_ = _loc3_["result" + (int(_loc5_ + 1))];
            _loc2_.buttonmc.text.text = _loc1_;
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < titleRoads.length)
         {
            if(_loc6_.curQ > _loc5_)
            {
               titleRoads[_loc5_].gotoAndStop(2);
            }
            else
            {
               titleRoads[_loc5_].gotoAndStop(1);
            }
            _loc5_++;
         }
         roleMc.x = titleRoads[_loc6_.curQ].x;
      }
      
      override public function dispose() : void
      {
         animation.newRemoveEventListener("QJZ_END",nextTitle);
         animation.newRemoveEventListener("XDZ_END",showResultData);
         animation.dispose();
         animation = null;
         super.dispose();
      }
   }
}

import com.game.utils.VoBasic;
import flash.display.MovieClip;
import flash.text.TextField;
import flash.text.TextFormat;
import flash.utils.setTimeout;
import modules.basic.BasicView;
import modules.question.model.QuesModelManager;
import modules.question.model.ResultVo;

class Animation extends BasicView
{
   
   public static const XDZ_END:String = "XDZ_END";
   
   public static const QJZ_END:String = "QJZ_END";
   
   private var xdz:MovieClip;
   
   private var qjz:MovieClip;
   
   public function Animation()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "question";
      xdz = getMovieClip("xdz_panel");
      qjz = getMovieClip("qjz_panel");
      setMc(xdz);
      setMc(qjz);
      xdz.addFrameScript(xdz.totalFrames - 1,onStop1);
      qjz.addFrameScript(xdz.totalFrames - 1,onStop2);
   }
   
   private function setMc(param1:MovieClip) : void
   {
      param1.stop();
      param1.x = 940 - param1.width >> 1;
      param1.y = 590 - param1.height >> 1;
   }
   
   private function onStop1() : void
   {
      if(this.contains(xdz))
      {
         this.removeChild(xdz);
         this.newDispatchEvent("XDZ_END");
      }
   }
   
   private function onStop2() : void
   {
      if(this.contains(qjz))
      {
         this.removeChild(qjz);
         this.newDispatchEvent("QJZ_END");
      }
   }
   
   public function play(param1:int) : void
   {
      if(param1 == 1)
      {
         this.addChild(xdz);
         xdz.gotoAndPlay(1);
      }
      else
      {
         this.addChild(qjz);
         qjz.gotoAndPlay(1);
      }
   }
}

class TextEffect extends VoBasic
{
   
   private var txt_jk:TextField;
   
   private var txt_zl:TextField;
   
   private var txt_zh:TextField;
   
   private var txt_ml:TextField;
   
   private var txt_yq:TextField;
   
   private var txt_lq:TextField;
   
   private var health:int = 0;
   
   private var power:int = 0;
   
   private var wisdom:int = 0;
   
   private var charm:int = 0;
   
   private var luck:int = 0;
   
   private var smart:int = 0;
   
   public function TextEffect(param1:*, param2:*, param3:*, param4:*, param5:*, param6:*)
   {
      super();
      txt_jk = param1;
      txt_zl = param2;
      txt_zh = param3;
      txt_ml = param4;
      txt_yq = param5;
      txt_lq = param6;
   }
   
   public function play() : void
   {
      if(QuesModelManager.getIns().resultVo == null)
      {
         return;
      }
      setNewText("health",txt_jk);
      setNewText("power",txt_zl);
      setNewText("wisdom",txt_zh);
      setNewText("charm",txt_ml);
      setNewText("luck",txt_yq);
      setNewText("smart",txt_lq);
      setTimeout(stop,1000);
   }
   
   public function stop() : void
   {
      setOldText("health",txt_jk);
      setOldText("power",txt_zl);
      setOldText("wisdom",txt_zh);
      setOldText("charm",txt_ml);
      setOldText("luck",txt_yq);
      setOldText("smart",txt_lq);
   }
   
   private function setNewText(param1:String, param2:TextField) : void
   {
      var _loc4_:int = 0;
      var _loc3_:String = null;
      var _loc5_:TextFormat = null;
      var _loc6_:ResultVo = QuesModelManager.getIns().resultVo;
      if(_loc6_[param1] != 0)
      {
         _loc4_ = 0;
         this[param1] = int(param2.text);
         _loc4_ = this[param1] + -1 * _loc6_[param1];
         _loc5_ = new TextFormat();
         if(_loc6_[param1] > 0)
         {
            _loc3_ = "+";
            _loc5_.color = 65280;
         }
         else
         {
            _loc3_ = "";
            _loc5_.color = 16711680;
         }
         param2.text = _loc4_ + _loc3_ + _loc6_[param1];
         param2.setTextFormat(_loc5_,param2.text.length - 2,param2.text.length);
      }
   }
   
   private function setOldText(param1:String, param2:TextField) : void
   {
      var _loc3_:Array = null;
      if(this[param1] != 0)
      {
         param2.text = this[param1] + "";
         this[param1] = 0;
      }
      else
      {
         _loc3_ = param2.text.split("-");
         if(_loc3_.length == 2)
         {
            if(_loc3_[0] == _loc3_[1])
            {
               param2.text = "0";
            }
         }
      }
      if(int(param2.text) < 0)
      {
         param2.text = "0";
      }
   }
}
