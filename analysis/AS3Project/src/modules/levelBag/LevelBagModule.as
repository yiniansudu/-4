package modules.levelBag
{
   import flash.text.TextField;
   import models.managers.ClickRoleHead;
   import models.vo.module.LevelBagVo;
   import modules.BasicModule;
   import modules.backPack.model.BackpackModelManager;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class LevelBagModule extends BasicModule
   {
      
      private var txtFight:TextField;
      
      private var iconLoad:IconLoad;
      
      private var level:int;
      
      private var vos:Array;
      
      private var items:Array = [];
      
      public function LevelBagModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var i:int;
         var vo:LevelBagVo;
         mainPanel = addMovieClip("mainPanel");
         super.render();
         iconLoad = new IconLoad();
         iconLoad.x = 438;
         iconLoad.y = 116;
         this.addChild(iconLoad);
         vos = Unify.vos("LevelBag.xml");
         i = 0;
         while(i < vos.length)
         {
            vo = vos[i];
            vo.order = 0;
            if(ClickRoleHead.playerInfo.giftList.indexOf(vo.id) >= 0)
            {
               vo.order = vo.id;
            }
            i = i + 1;
         }
         Unify.arraySortByParams(vos,["order","id"]);
         level = ClickRoleHead.userVo.level;
         this.createtTitleTextMultiline(202,120,203,50,"",258,16,15656877,true);
         this.createItem();
         this.update();
         txtFight = this.createTextField(202,172,178,25,"left",20,16766976);
         txtFight.text = "当前战力：";
         BackpackModelManager.getIns().requestFightText(txtFight,1,(function():*
         {
            var cb:Function;
            return cb = function(param1:Number):void
            {
               var _loc3_:int = 0;
               var _loc2_:Item = null;
               _loc3_ = 0;
               while(_loc3_ < onePageNum)
               {
                  _loc2_ = items[_loc3_];
                  _loc2_.updateAtkPoint(param1);
                  _loc3_++;
               }
            };
         })());
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 4;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,174,218);
         createNumPageBar(vos.length,460,500);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = items[_loc4_];
            _loc2_.visible = false;
            _loc3_ = param1 * onePageNum + _loc4_;
            if(_loc3_ < vos.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(vos[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      public function updateView() : void
      {
         this.updateViewer(recordPage);
         this.update();
      }
      
      private function update() : void
      {
         var _loc1_:LevelBagVo = vos[0];
         iconLoad.load(iconLoad.getIconUrlByType("activity",_loc1_.icon));
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.ClickRoleHead;
import models.vo.module.LevelBagVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropMessage;

class Item extends BasicView
{
   
   private var icon:MovieClip;
   
   private var btn:SimpleButton;
   
   private var txtLevel:TextField;
   
   private var txtFight:TextField;
   
   private var vo:LevelBagVo;
   
   private var propMessage:PropMessage;
   
   private var atkPoint:Number;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = this.addMovieClip("item");
      icon = this.getMc("icon");
      btn = this.getBtn("btn");
      icon.visible = false;
      icon.y = btn.y;
      txtLevel = this.createTextField(20,23,138,25,"left",18,16766976);
      txtFight = this.createTextField(450,6,138,23,"left",14,16766976);
      propMessage = this.createPropBodyMessage(170,6,4,4,17);
      btn.addEventListener("click",onClick);
   }
   
   public function setData(param1:LevelBagVo) : void
   {
      var _loc8_:int = 0;
      this.vo = param1;
      txtLevel.text = "等级达到：" + param1.level + "级";
      txtFight.text = "战力达到：" + param1.rolePower;
      this.removePropBodyAll(propMessage);
      var _loc2_:Array = Unify.getItemIdByString(param1.itemId);
      var _loc5_:Array = Unify.getItemIdByString(param1.num);
      _loc8_ = 0;
      while(_loc8_ < _loc2_.length)
      {
         propMessage.propBodys[_loc8_].addPropByItemVo(new ItemVo(_loc2_[_loc8_],_loc5_[_loc8_]));
         _loc8_++;
      }
      this.addPropBodyEvent(propMessage);
      var _loc7_:Array = ClickRoleHead.playerInfo.giftList;
      var _loc4_:Boolean = _loc7_.indexOf(param1.id) >= 0;
      icon.visible = _loc4_;
      btn.visible = !_loc4_;
      var _loc6_:Number = Number(atkPoint);
      var _loc3_:Number = ClickRoleHead.userVo.level;
      if(_loc6_ < param1.rolePower || _loc3_ < param1.level)
      {
         this.buttonIsGray(btn,true);
      }
      else
      {
         this.buttonIsGray(btn,false);
      }
   }
   
   public function updateAtkPoint(param1:Number) : void
   {
      atkPoint = param1;
      if(vo)
      {
         this.setData(vo);
      }
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":vo.id});
   }
   
   override public function dispose() : void
   {
      btn.removeEventListener("click",onClick);
      super.dispose();
   }
}
