package modules.magicweapon.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   
   public class MagPropertyView extends BasicView
   {
      
      private var oldTxt:TxtItem;
      
      private var newTxt:TxtItem;
      
      private var txt:TextField;
      
      public function MagPropertyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "magicweapon";
         mainPanel = getMovieClip("property_panel");
         this.addChild(mainPanel);
         oldTxt = new TxtItem();
         this.addChild(oldTxt);
         newTxt = new TxtItem();
         this.addChild(newTxt);
         oldTxt.x = 295;
         oldTxt.y = 120;
         newTxt.x = 610;
         newTxt.y = 120;
         txt = CreateComponent.createTextField(300,470,340,26,"center",18);
         this.addChild(txt);
         txt.text = "你确定将新属性替换旧属性吗？";
      }
      
      public function update(param1:Object) : void
      {
         var _loc3_:UserVO = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
         var _loc4_:ItemVo = _loc3_.equipments.amulet;
         oldTxt.setProperty(_loc4_);
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1);
         newTxt.setProperty(_loc2_);
         newTxt.contrast(oldTxt.txts);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.geom.Point;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;

class TxtItem extends BasicView
{
   
   public var txts:Vector.<TextField>;
   
   private var icons:Vector.<MovieClip>;
   
   private var total:int = 11;
   
   public function TxtItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc2_:int = 0;
      var _loc1_:TextField = null;
      this.moduleName = "magicweapon";
      txts = new Vector.<TextField>();
      icons = new Vector.<MovieClip>();
      _loc2_ = 0;
      while(_loc2_ < total)
      {
         _loc1_ = CreateComponent.createTextField(0,_loc2_ * 30,92,23,"center",16);
         _loc1_.text = "0";
         this.addChild(_loc1_);
         txts.push(_loc1_);
         _loc2_++;
      }
   }
   
   public function setProperty(param1:ItemVo) : void
   {
      txts[0].text = "" + param1.level;
      txts[1].text = "" + param1.growthRate;
      txts[2].text = "" + param1.fiveElementNames;
      txts[3].text = "" + param1.hpMax;
      txts[4].text = "" + param1.mpMax;
      txts[5].text = "" + param1.atk;
      txts[6].text = "" + param1.phyDef;
      txts[7].text = "" + param1.reHP;
      txts[8].text = "" + param1.reMP;
      if(param1.suckBlood)
      {
         txts[9].text = "" + param1.suckBlood;
         txts[10].text = "" + param1.backLash;
      }
      else
      {
         txts[9].text = "0";
         txts[10].text = "0";
      }
   }
   
   public function contrast(param1:Vector.<TextField>) : void
   {
      var _loc4_:int = 0;
      var _loc2_:TextField = null;
      var _loc3_:TextField = null;
      _loc4_ = 0;
      while(_loc4_ < icons.length)
      {
         this.removeChild(icons[_loc4_]);
         _loc4_++;
      }
      icons.length = 0;
      _loc4_ = 0;
      while(_loc4_ < total)
      {
         _loc2_ = txts[_loc4_];
         _loc3_ = param1[_loc4_];
         if(Number(_loc2_.text) > Number(_loc3_.text))
         {
            setArrow(new Point(_loc2_.x,_loc2_.y),1);
         }
         else if(Number(_loc2_.text) < Number(_loc3_.text))
         {
            setArrow(new Point(_loc2_.x,_loc2_.y),2);
         }
         _loc4_++;
      }
   }
   
   private function setArrow(param1:Point, param2:int) : void
   {
      var _loc3_:MovieClip = getMovieClip("arrow");
      _loc3_.x = 98;
      _loc3_.y = param1.y;
      _loc3_.gotoAndStop(param2);
      this.addChild(_loc3_);
      this.icons.push(_loc3_);
   }
}
