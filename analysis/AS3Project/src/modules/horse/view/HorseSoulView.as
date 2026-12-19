package modules.horse.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.horse.HorseItemVo;
   import models.vo.module.HorseSoulVo;
   import modules.basic.BasicView;
   import modules.horse.model.HorseModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class HorseSoulView extends BasicView
   {
      
      private var xings:Array = [];
      
      private var guangs:Array = [];
      
      private var lights:Array = [];
      
      private var reds:Array = [];
      
      private var levels:Array = [];
      
      private var horseItemVo:HorseItemVo;
      
      private var index:int = 1;
      
      private var vo:HorseSoulVo;
      
      private var vos:Array;
      
      private var tipMc:MovieClip;
      
      private var tabbar:McTabBar;
      
      private var totalLevel:int = 0;
      
      public var item:Item;
      
      public var skill:Skill;
      
      public function HorseSoulView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc5_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc3_:TextField = null;
         var _loc2_:TextField = null;
         this.moduleName = "horse";
         mainPanel = addMovieClip("soulPanel");
         vos = Unify.vos("HorseSoul.xml");
         _loc5_ = 1;
         while(_loc5_ <= 5)
         {
            _loc1_ = this.getMc("g" + _loc5_);
            _loc1_.light.visible = false;
            _loc1_.red.visible = false;
            lights.push(_loc1_.light);
            reds.push(_loc1_.red);
            guangs.push(_loc1_.name);
            if(_loc5_ < 5)
            {
               _loc4_ = this.getMc("x" + _loc5_);
               xings.push(_loc4_);
               _loc3_ = this.createTextField(18,28,39,22,"center",15);
               _loc3_.text = vos[_loc5_ - 1].name;
               _loc1_.addChild(_loc3_);
               _loc2_ = this.createTextField(18,54,39,22,"center",15,16776960);
               _loc2_.text = "";
               _loc1_.addChild(_loc2_);
               levels.push(_loc2_);
            }
            _loc5_++;
         }
         item = new Item(this.getMc("item"));
         skill = new Skill(this.getMc("skill"));
         skill.visible = false;
         tipMc = this.getMc("sljc");
         tipMc.addEventListener("mouseOver",onMoveOver);
         tabbar = this.getMcTabBar(guangs,mainPanel);
         tabbar.tabbarIndex = 0;
         this.addBtnEventByName("btn_change");
         update();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:MovieClip = tabbar.getMcButtonByIndex(tabbar.tabbarIndex).buttonmc;
         if(_loc2_.name == "g5")
         {
            this.onCenterClick();
         }
         else
         {
            this.selectItem(_loc2_);
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         if(!Unify.isLevel)
         {
            Unify.sendNotification("OPEN_HORSE_SOUL_CHANGE");
         }
         else
         {
            this.alert(0,"副本中不能转换");
         }
      }
      
      private function onMoveOver(param1:MouseEvent) : void
      {
         var _loc7_:int = 0;
         var _loc8_:Object = null;
         var _loc2_:Object = null;
         var _loc10_:int = 0;
         var _loc18_:Array = null;
         var _loc16_:Array = null;
         var _loc6_:int = 0;
         var _loc11_:Array = null;
         var _loc15_:String = null;
         var _loc4_:String = null;
         var _loc14_:String = null;
         var _loc3_:String = null;
         var _loc12_:String = "属性：\n";
         var _loc9_:Object = HorseModelManager.getIns().currentHorse.horseItemVo.horseSoul;
         var _loc5_:Object = {};
         _loc7_ = 0;
         while(_loc7_ < vos.length)
         {
            _loc8_ = vos[_loc7_];
            _loc2_ = _loc9_[_loc8_.id] || {
               "exp":0,
               "level":0
            };
            _loc10_ = int(_loc2_.level);
            _loc18_ = _loc8_.attributV.split(";");
            _loc16_ = _loc8_.attributeT.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc16_.length)
            {
               _loc11_ = String(_loc18_[_loc6_]).split(",");
               _loc15_ = _loc16_[_loc6_];
               _loc4_ = AttributeValue.attributeToName(_loc15_);
               _loc14_ = AttributeValue.attributeToPercent(_loc15_,_loc10_ == -1 ? 0 : _loc11_[_loc10_]);
               if(!_loc5_[_loc4_])
               {
                  _loc5_[_loc4_] = _loc14_.indexOf("%") >= 0 ? _loc14_ : Number(_loc14_);
               }
               else
               {
                  var _loc19_:String = _loc4_;
                  var _loc20_:Number = _loc5_[_loc19_] + Number(_loc14_);
                  _loc5_[_loc19_] = _loc20_;
               }
               _loc6_++;
            }
            _loc7_++;
         }
         var _loc13_:Array = ["攻击","命中","暴击","幸运"];
         _loc7_ = 0;
         while(_loc7_ < _loc13_.length)
         {
            _loc3_ = _loc13_[_loc7_];
            for(var _loc17_:String in _loc5_)
            {
               if(_loc3_ == _loc17_)
               {
                  _loc12_ += _loc17_ + "+" + _loc5_[_loc17_] + "\n";
               }
            }
            _loc7_++;
         }
         TipsManager.getIns().showSimple(TipsManager.white(_loc12_),tipMc);
      }
      
      private function selectItem(param1:MovieClip) : void
      {
         var _loc3_:int = 1;
         index = int(param1.name.substr(1));
         var _loc2_:String = _loc3_ + "000" + index;
         vo = Unify.vo(_loc2_,"HorseSoul.xml");
         item.setData(vo);
         skill.setData(vo);
         this.update();
         skill.visible = false;
         item.visible = true;
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         var _loc6_:Object = null;
         var _loc10_:MovieClip = null;
         var _loc12_:HorseSoulVo = null;
         var _loc7_:Array = null;
         var _loc13_:MovieClip = null;
         var _loc9_:TextField = null;
         var _loc11_:int = 0;
         horseItemVo = HorseModelManager.getIns().currentHorse.horseItemVo;
         item.update();
         skill.update();
         totalLevel = 0;
         var _loc2_:Object = HorseModelManager.getIns().currentHorse.horseItemVo.horseSoul[vo.id] || {
            "exp":0,
            "level":0
         };
         var _loc5_:Object = HorseModelManager.getIns().currentHorse.horseItemVo.horseSoul;
         var _loc8_:int = 4;
         _loc3_ = 0;
         while(_loc3_ < _loc8_)
         {
            xings[_loc3_].gotoAndStop(1);
            _loc3_++;
         }
         for(var _loc4_:String in _loc5_)
         {
            _loc1_ = _loc5_[_loc4_];
            if(_loc1_.level == vo.levelMax)
            {
               _loc6_ = Unify.vo(_loc4_,"HorseSoul.xml");
               xings[_loc6_.pos - 1].gotoAndStop(2);
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _loc8_)
         {
            _loc10_ = reds[_loc3_];
            _loc10_.visible = false;
            _loc12_ = vos[_loc3_];
            _loc7_ = String(Unify.getFmAndFzById(_loc12_.propId).show).split("/");
            if(_loc7_[0] >= _loc7_[1])
            {
               _loc10_.visible = true;
               _loc1_ = _loc5_[_loc12_.id];
               if(_loc1_ && _loc1_.level == vo.levelMax)
               {
                  _loc10_.visible = false;
               }
            }
            _loc13_ = lights[_loc3_];
            _loc13_.visible = false;
            _loc1_ = _loc5_[_loc12_.id];
            if(_loc1_ && _loc1_.level == vo.levelMax)
            {
               _loc13_.visible = true;
            }
            _loc9_ = levels[_loc3_];
            _loc11_ = int(_loc1_ ? _loc1_.level : 0);
            _loc9_.text = "Lv" + _loc11_;
            totalLevel += _loc11_;
            _loc3_++;
         }
         this.getBtn("btn_change").visible = totalLevel >= CommonConfig.horseSoulTransformLevel;
      }
      
      protected function onCenterClick() : void
      {
         skill.visible = true;
         item.visible = false;
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_change");
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.HorseSoulVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.horse.model.HorseModelManager;
import modules.utils.AttributeValue;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.sun.McProgressBar;

class Skill extends BasicView
{
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   private var vo:HorseSoulVo;
   
   public function Skill(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txt1 = TextManager.createTextMultiline(116,0,182,80,14,15444257,true);
      txt2 = TextManager.createTextMultiline(30,86,280,70,16,6233605,false);
      param1.addChild(txt1);
      param1.addChild(txt2);
      txt1.text = Unify.tip(262);
   }
   
   public function update() : void
   {
      var _loc2_:Object = null;
      var _loc1_:Object = HorseModelManager.getIns().currentHorse.horseItemVo.horseSoul;
      var _loc4_:int = 0;
      var _loc9_:int = 4;
      var _loc6_:Array = vo.skillLevel.split(";");
      var _loc3_:int = Number(_loc6_[0]) * 4;
      var _loc5_:int = Number(_loc6_[1]) * 4;
      var _loc7_:Object = HorseModelManager.getIns().currentHorse.horseItemVo.getWSSkill();
      var _loc8_:int = int(_loc7_ ? (_loc7_.lvAll < _loc3_ ? _loc6_[0] : _loc6_[1]) : _loc6_[0]);
      for(var _loc10_:String in _loc1_)
      {
         _loc2_ = _loc1_[_loc10_];
         if(_loc2_.level >= _loc8_)
         {
            _loc4_++;
         }
      }
      txt2.y = 86;
      if(_loc7_)
      {
         if(_loc7_.lvAll < _loc3_)
         {
            txt2.htmlText = TipsManager.align(Unify.tip(269,_loc4_));
         }
         else if(_loc7_.lvAll < _loc5_)
         {
            txt2.htmlText = TipsManager.align(Unify.tip(275,_loc4_));
            txt2.y = 76;
         }
         else
         {
            txt2.htmlText = TipsManager.align(Unify.tip(271));
         }
      }
      else
      {
         txt2.htmlText = TipsManager.align(Unify.tip(269,_loc4_));
      }
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as HorseSoulVo;
   }
   
   override public function set visible(param1:Boolean) : void
   {
      this.mainPanel.visible = param1;
   }
}

class Item extends BasicView
{
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   private var txtName:TextField;
   
   private var propMessage:PropMessage;
   
   private var vo:HorseSoulVo;
   
   private var soul:Object;
   
   private var isMax:Boolean;
   
   private var isProp:Boolean;
   
   protected var progress:McProgressBar;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txt1 = this.createtTitleTextMultiline(70,23,82,50,"",0,14,6233605);
      txt2 = this.createtTitleTextMultiline(185,23,82,50,"",0,14,6233605);
      txtName = TextManager.createTextMultiline(17,45,43,65,14,16777215,true,0,1);
      param1.addChild(txt1);
      param1.addChild(txt2);
      param1.addChild(txtName);
      propMessage = this.createPropBodyMessage(129,64);
      param1.addChild(propMessage);
      progress = getMcProgress(mainPanel["progress"]);
      this.addBtnEventByName("btn_gf");
      this.addBtnEventByName("btn_yjgf");
   }
   
   override public function set visible(param1:Boolean) : void
   {
      this.mainPanel.visible = param1;
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as HorseSoulVo;
      this.update();
   }
   
   public function update() : void
   {
      var _loc6_:int = 0;
      var _loc11_:Array = null;
      var _loc13_:String = null;
      var _loc4_:String = null;
      var _loc12_:String = null;
      var _loc3_:int = 0;
      var _loc7_:int = 0;
      soul = HorseModelManager.getIns().currentHorse.horseItemVo.horseSoul[vo.id] || {
         "exp":0,
         "level":0
      };
      var _loc8_:int = int(soul.exp);
      var _loc17_:int = Number(vo.expT.split(";")[soul.level]);
      progress.value = _loc8_ / _loc17_;
      mainPanel["txt_exp"].text = _loc8_ + "/" + _loc17_;
      var _loc10_:int;
      var _loc14_:int = _loc10_ = int(soul.level);
      var _loc16_:Array = vo.attributV.split(";");
      var _loc15_:Array = vo.attributeT.split(";");
      txt1.text = txt2.text = "";
      _loc6_ = 0;
      while(_loc6_ < _loc15_.length)
      {
         _loc11_ = String(_loc16_[_loc6_]).split(",");
         _loc13_ = _loc15_[_loc6_];
         _loc4_ = AttributeValue.attributeToName(_loc13_);
         _loc12_ = AttributeValue.attributeToPercent(_loc13_,_loc14_ == -1 ? 0 : _loc11_[_loc14_]);
         txt1.text += _loc4_ + "+" + _loc12_ + "\n";
         _loc3_ = _loc10_ + 1;
         _loc12_ = AttributeValue.attributeToPercent(_loc13_,_loc11_[_loc3_]);
         txt2.text += _loc4_ + "+" + _loc12_ + "\n";
         _loc6_++;
      }
      var _loc5_:String = "";
      _loc7_ = 0;
      while(_loc7_ < vo.name.length)
      {
         _loc5_ += " " + vo.name.substr(_loc7_,1) + "\n";
         _loc7_++;
      }
      txtName.htmlText = _loc5_ + TipsManager.yellow("Lv." + _loc10_);
      this.removePropBodyAll(propMessage);
      var _loc9_:PropBody = propMessage.propBodys[0];
      _loc9_.addPropByItemVo(new ItemVo(vo.propId));
      var _loc1_:Object = Unify.getFmAndFzById(vo.propId);
      _loc9_.addFenShu(_loc1_.show,_loc1_.color);
      isProp = _loc1_.color == 16777215;
      this.addPropBodyEvent(propMessage);
      isMax = soul.level == vo.levelMax;
      var _loc2_:MovieClip = this.getMc("arrow");
      txt1.x = 78;
      if(isMax)
      {
         txt1.x = 125;
         Unify.hide(_loc2_,txt2);
         mainPanel["txt_exp"].text = "当前已满级";
         progress.value = 1;
      }
      else
      {
         Unify.show(_loc2_,txt2);
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(isMax)
      {
         this.alert(0,vo.name + "已满级");
         return;
      }
      if(!isProp)
      {
         this.alert(0,"道具不足");
         return;
      }
      var _loc2_:String = param1.currentTarget.name;
      if(_loc2_ == "btn_gf")
      {
         this.newDispatchEvent("event-click",vo.id,0);
      }
      else
      {
         this.newDispatchEvent("event-click",vo.id,1);
      }
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_gf");
      this.removeBtnEventByName("btn_yjgf");
      super.dispose();
   }
}
