package modules.horse.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.horse.HorseInfoVo;
   import modules.basic.BasicView;
   import modules.horse.model.HorseModelManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McRLPageBar;
   
   public class HorseSoulChangeView extends BasicView
   {
      
      private var horseInfoVo:HorseInfoVo;
      
      protected var onePage:int = 3;
      
      protected var propBar:McRLPageBar;
      
      protected var horseVos:Vector.<HorseInfoVo>;
      
      protected var hvos:Array = [];
      
      protected var horseItems:Array = [];
      
      protected var txtTip:TextField;
      
      protected var left:HorseItemSelect;
      
      protected var right:HorseItemSelect;
      
      public function HorseSoulChangeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc2_:HorseItem = null;
         this.moduleName = "horse";
         mainPanel = addMovieClip("soulChange");
         this.addBtnEventByName("btn_close");
         this.addBtnEventByName("btn_change");
         _loc3_ = 1;
         while(_loc3_ <= onePage)
         {
            _loc2_ = new HorseItem(this.getMc("item" + _loc3_));
            _loc2_.newAddEventListener("event-click",onClick);
            horseItems.push(_loc2_);
            _loc3_++;
         }
         left = new HorseItemSelect(this.getMc("left"));
         right = new HorseItemSelect(this.getMc("right"));
         horseVos = HorseModelManager.getIns().getHorseInfoVos();
         var _loc1_:int = horseVos.length - 1;
         _loc1_ = Math.ceil(_loc1_ / onePage);
         propBar = new McRLPageBar();
         propBar.setMcButton(this.getMc("btn1"),this.getMc("btn2"),onePage,_loc1_);
         propBar.newAddEventListener("chage",onPropBar);
         txtTip = this.createTextField(172,436,555,24,"center",16,16772467);
      }
      
      protected function onPropBar(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:HorseItem = null;
         var _loc4_:int = 0;
         var _loc3_:int = propBar.currentPage - 1;
         trace(_loc3_);
         this.initHorseItem();
         _loc5_ = 0;
         while(_loc5_ < onePage)
         {
            _loc2_ = horseItems[_loc5_];
            _loc4_ = _loc5_ + _loc3_ * onePage;
            if(_loc4_ < hvos.length)
            {
               _loc2_.setData(hvos[_loc4_]);
            }
            else
            {
               _loc2_.setData(null);
            }
            _loc5_++;
         }
      }
      
      protected function initHorseItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:HorseItem = null;
         _loc2_ = 0;
         while(_loc2_ < onePage)
         {
            _loc1_ = horseItems[_loc2_];
            _loc1_.gotoFrame(1);
            _loc2_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.initHorseItem();
         var _loc2_:HorseItem = param1.data as HorseItem;
         _loc2_.gotoFrame(3);
         right.setData(_loc2_.data);
         left.showOther(right.showTxts);
         right.showOther(left.showTxts);
         var _loc3_:Array = [CommonConfig.horseSoulTransformTicket,left.data.name,right.data.name];
         txtTip.htmlText = Unify.tip(287,_loc3_);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var ps:Array;
         var e:MouseEvent = param1;
         var btnName:String = e.target.name;
         if(btnName == "btn_close")
         {
            this.newDispatchEvent("event-click",null,btnName);
         }
         else if(hasCan)
         {
            ps = [CommonConfig.horseSoulTransformTicket,left.data.name,right.data.name];
            this.againSure(0,Unify.tip(288,ps)).backFunction = function():void
            {
               newDispatchEvent("event-click",param,btnName);
            };
         }
      }
      
      public function update() : void
      {
         var i:int;
         var hvo:HorseInfoVo;
         horseInfoVo = HorseModelManager.getIns().currentHorse;
         txtTip.htmlText = Unify.tip(286,[CommonConfig.horseSoulTransformTicket,horseInfoVo.name]);
         hvos = [];
         i = 0;
         while(i < horseVos.length)
         {
            hvo = horseVos[i];
            if(hvo.horseItemVo.entityId != horseInfoVo.horseItemVo.entityId)
            {
               hvos.push(hvo);
            }
            i = i + 1;
         }
         hvos.sort(function(param1:*, param2:*):int
         {
            return param2.horseItemVo.level - param1.horseItemVo.level;
         });
         propBar.setCurrentPageAndUpdatePage(1);
         left.setData(horseInfoVo);
         right.setData(null);
      }
      
      public function get hasCan() : Boolean
      {
         if(right.data)
         {
            return true;
         }
         this.alert(289,"请选择要转换的坐骑");
         return false;
      }
      
      public function get param() : Object
      {
         return {
            "entityId1":left.data.horseItemVo.entityId,
            "entityId2":right.data.horseItemVo.entityId
         };
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_close");
         this.removeBtnEventByName("btn_change");
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.horse.HorseInfoVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.IconLoad;
import modules.utils.Unify;

class HorseItemSelect extends BasicView
{
   
   public var data:HorseInfoVo;
   
   public var showTxts:Array;
   
   private var txtName:TextField;
   
   private var txtLevel:TextField;
   
   private var txtGj:TextField;
   
   private var txtMz:TextField;
   
   private var txtBj:TextField;
   
   private var txtXy:TextField;
   
   private var vos:Array;
   
   private var iconLoad:IconLoad;
   
   public function HorseItemSelect(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      vos = Unify.vos("HorseSoul.xml");
      txtName = this.createTextField(62,31,110,28,"left",20,16745472);
      txtLevel = this.createTextField(5,48,28,23,"center",16);
      txtGj = this.createTextField(109,75,110,21,"center",14);
      txtMz = this.createTextField(109,102,110,21,"center",14);
      txtBj = this.createTextField(109,130,110,21,"center",14);
      txtXy = this.createTextField(109,157,110,21,"center",14);
      this.mainPanel.addChild(txtName);
      this.mainPanel.addChild(txtLevel);
      this.mainPanel.addChild(txtGj);
      this.mainPanel.addChild(txtMz);
      this.mainPanel.addChild(txtBj);
      this.mainPanel.addChild(txtXy);
      iconLoad = new IconLoad();
      this.mainPanel.icon.addChild(iconLoad);
   }
   
   public function setData(param1:HorseInfoVo) : void
   {
      var _loc7_:int = 0;
      var _loc8_:Object = null;
      var _loc2_:Object = null;
      var _loc10_:int = 0;
      var _loc17_:Array = null;
      var _loc15_:Array = null;
      var _loc5_:int = 0;
      var _loc11_:Array = null;
      var _loc14_:String = null;
      var _loc3_:String = null;
      var _loc13_:String = null;
      this.data = param1;
      if(param1 == null)
      {
         Unify.textClear([txtName,txtLevel,txtGj,txtMz,txtBj,txtXy]);
         iconLoad.removeIcon();
         return;
      }
      txtName.text = param1.name;
      txtLevel.text = String(param1.horseItemVo.level);
      var _loc6_:String = param1.horseConfigVo.head2;
      iconLoad.load(iconLoad.getIconUrlByType("horseHead",_loc6_));
      var _loc9_:Object = param1.horseItemVo.horseSoul;
      var _loc4_:Object = {};
      _loc7_ = 0;
      while(_loc7_ < vos.length)
      {
         _loc8_ = vos[_loc7_];
         _loc2_ = _loc9_[_loc8_.id] || {
            "exp":0,
            "level":0
         };
         _loc10_ = int(_loc2_.level);
         _loc17_ = _loc8_.attributV.split(";");
         _loc15_ = _loc8_.attributeT.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc15_.length)
         {
            _loc11_ = String(_loc17_[_loc5_]).split(",");
            _loc14_ = _loc15_[_loc5_];
            _loc3_ = AttributeValue.attributeToName(_loc14_);
            _loc13_ = AttributeValue.attributeToPercent(_loc14_,_loc10_ == -1 ? 0 : _loc11_[_loc10_]);
            if(!_loc4_[_loc3_])
            {
               _loc4_[_loc3_] = _loc13_.indexOf("%") >= 0 ? _loc13_ : Number(_loc13_);
            }
            else
            {
               var _loc18_:String = _loc3_;
               var _loc19_:Number = _loc4_[_loc18_] + Number(_loc13_);
               _loc4_[_loc18_] = _loc19_;
            }
            _loc5_++;
         }
         _loc7_++;
      }
      var _loc12_:Array = ["攻击","命中","暴击","幸运"];
      for(var _loc16_:String in _loc4_)
      {
         switch(_loc16_)
         {
            case _loc12_[0]:
               txtGj.text = "+" + _loc4_[_loc16_];
               break;
            case _loc12_[1]:
               txtMz.text = "+" + _loc4_[_loc16_];
               break;
            case _loc12_[2]:
               txtBj.text = "+" + _loc4_[_loc16_];
               break;
            case _loc12_[3]:
               txtXy.text = "+" + _loc4_[_loc16_];
         }
      }
      showTxts = [txtGj.text,txtMz.text,txtBj.text,txtXy.text];
   }
   
   public function showOther(param1:Array) : void
   {
      txtGj.text = param1[0];
      txtMz.text = param1[1];
      txtBj.text = param1[2];
      txtXy.text = param1[3];
   }
   
   public function get entityId() : String
   {
      return this.data.horseItemVo.entityId;
   }
}

class HorseItem extends BasicView
{
   
   public var data:HorseInfoVo;
   
   private var txtName:TextField;
   
   private var txtLevel:TextField;
   
   private var iconLoad:IconLoad;
   
   public function HorseItem(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.mainPanel.gotoAndStop(1);
      this.mainPanel.buttonMode = true;
      this.mainPanel.addEventListener("click",onClick);
      txtName = this.createTextField(63,21,86,28,"left",20,16745472);
      txtLevel = this.createTextField(5,38,28,23,"center",16);
      iconLoad = new IconLoad();
      this.mainPanel.addChild(txtName);
      this.mainPanel.addChild(txtLevel);
      this.mainPanel.icon.addChild(iconLoad);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      if(this.data)
      {
         this.newDispatchEvent("event-click",this);
      }
   }
   
   public function setData(param1:HorseInfoVo) : void
   {
      this.data = param1;
      if(param1 == null)
      {
         Unify.textClear([txtName,txtLevel]);
         iconLoad.removeIcon();
         return;
      }
      txtName.text = param1.name;
      txtLevel.text = String(param1.horseItemVo.level);
      var _loc2_:String = param1.horseConfigVo.head2;
      iconLoad.load(iconLoad.getIconUrlByType("horseHead",_loc2_));
   }
   
   public function getName() : String
   {
      return this.mainPanel.name;
   }
   
   public function gotoFrame(param1:int) : void
   {
      this.mainPanel.gotoAndStop(param1);
   }
}
