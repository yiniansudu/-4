package modules.wardRobe.view
{
   import flash.text.TextField;
   import models.managers.ClickRoleHead;
   import models.vo.module.ItemVoManager;
   import models.vo.module.WardRobeVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.wardRobe.model.WardRobeManager;
   import org.moon.event.MoonEvent;
   
   public class WRBagView extends BasicViewNumPage
   {
      
      private var items:Array;
      
      private var vos:Array;
      
      private var txtExp:TextField;
      
      private var txtNum:TextField;
      
      private var index:int = 0;
      
      private var help:BasicHelp;
      
      private var devLocal_total:int;
      
      protected var page:int;
      
      protected var type:*;
      
      private var devLocal_onePageNum:int;
      
      private var current:int;
      
      public function WRBagView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("panel");
         super.render();
         help = new BasicHelp(mainPanel);
         this.createItem();
         this.createText();
         this.updateBag(0);
      }
      
      private function createText() : void
      {
         txtExp = this.createTextField(117,131,222,24,"center",18,16776960,true);
         txtNum = this.createTextField(608,83,222,24,"left",16);
         txtNum.name = "txtNum";
         mainPanel.addChild(txtNum);
         var _loc1_:Object = ItemVoManager.getIns().getPropVoById(105300016);
         help.tip.addDisplayEvent("txtNum",0,_loc1_.describe);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         devLocal_onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < devLocal_onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,9,13,399,133);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = param1.data;
         var _loc4_:WardRobeVo = _loc3_.vo as WardRobeVo;
         if(_loc3_.type == 0)
         {
            _loc2_ = ClickRoleHead.playerInfo.itemsBag.getItemNumById(105300016);
            if(_loc2_ < _loc4_.num)
            {
               alert(0,"道具不足");
               return;
            }
         }
         this.newDispatchEvent("event-click",param1.data,param1.dataType);
      }
      
      public function updateBag(param1:Object) : void
      {
         if(this.items)
         {
            index = int(param1);
            vos = WardRobeManager.getIns().getVosByIndex(index);
            devLocal_total = vos.length;
            this.showList();
            this.updateTxt();
         }
      }
      
      public function refreshBag() : void
      {
         updateViewer(recordPage);
         this.updateTxt();
      }
      
      protected function showList() : void
      {
         if(mcPageBar)
         {
            mcPageBar.newRemoveEventListener("change",onPageChange);
            mcPageBar.removeFromParent(true);
            mcPageBar = null;
         }
         var _loc1_:int = Math.ceil(devLocal_total / devLocal_onePageNum);
         if(_loc1_ > 1)
         {
            mcPageBar = createPageBar(645,485,_loc1_);
            mcPageBar.newAddEventListener("change",onPageChange);
            this.addChild(mcPageBar);
         }
         updateNextPage();
      }
      
      override protected function onPageChange(param1:MoonEvent) : void
      {
         this.updateNextPage();
      }
      
      protected function updateNextPage() : void
      {
         if(mcPageBar)
         {
            current = mcPageBar.getCurrentPaget();
         }
         else
         {
            current = 1;
         }
         updateViewer(current);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Item = null;
         this.recordPage = param1;
         param1 -= 1;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < devLocal_onePageNum)
         {
            _loc3_ = _loc5_ + param1 * devLocal_onePageNum;
            _loc4_ = vos[_loc3_];
            if(_loc3_ < devLocal_total)
            {
               _loc2_ = items[_loc5_];
               if(_loc4_)
               {
                  _loc2_.visible = true;
                  _loc2_.setData(_loc4_);
               }
            }
            _loc5_++;
         }
      }
      
      public function updateTxt() : void
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:String = ItemVoManager.getIns().getPropName(105300016);
         var _loc1_:int = ClickRoleHead.playerInfo.itemsBag.getItemNumById(105300016);
         txtNum.text = _loc2_ + "：" + _loc1_;
         var _loc4_:Array = ["时装收集进度","装备收集进度","翅膀收集进度","称号收集进度","收集总数量"];
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < vos.length)
         {
            _loc5_ = vos[_loc6_];
            if(_loc5_)
            {
               if(WardRobeManager.getIns().hasActiveById(_loc5_.id))
               {
                  _loc3_++;
               }
            }
            _loc6_++;
         }
         if(index == 4)
         {
            txtExp.text = _loc4_[index] + "：" + devLocal_total;
         }
         else
         {
            txtExp.text = _loc4_[index] + "：" + _loc3_ + "/" + devLocal_total;
         }
      }
      
      public function devGetBagIndex() : int
      {
         return index;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import models.managers.ClickRoleHead;
import models.vo.module.ItemVoManager;
import models.vo.module.WardRobeVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import modules.wardRobe.model.WardRobeManager;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   protected var txtName:TextField;
   
   protected var txtConsume:TextField;
   
   protected var txtCan:TextField;
   
   protected var propMessage:PropMessage;
   
   protected var btn:McMoreButton;
   
   protected var vo:WardRobeVo;
   
   protected var isActive:Boolean;
   
   public function Item(param1:String = null)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("item");
      this.txtName = this.createTextField(39,10,80,24,"center",18,16777215,true);
      this.txtConsume = this.createTextField(17,96,119,20,"center",14,16711680,false);
      this.txtCan = TextManager.createTextMultiline(25,40,24,60,14,0,false,0,-2);
      this.addChild(txtCan);
      txtCan.text = "已拥有";
      txtCan.visible = false;
      this.propMessage = this.createPropBodyMessage(48,37,1);
      btn = this.createMcMoreButton("btn");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:Boolean = false;
      var _loc4_:Boolean = false;
      vo = param1 as WardRobeVo;
      this.txtName.text = vo.name;
      this.removePropBodyAll(propMessage);
      var _loc2_:PropBody = propMessage.propBodys[0];
      _loc2_.addPropByItemVo(new ItemVo(vo.id,0));
      _loc2_.setPropBgVisible(true);
      this.addPropBodyEvent(propMessage);
      btn.currentPage = 0;
      isActive = WardRobeManager.getIns().hasActiveById(vo.id);
      this.txtConsume.textColor = 0;
      txtCan.visible = false;
      if(isActive == true)
      {
         this.txtConsume.text = "已激活";
         this.txtConsume.textColor = 30464;
         _loc3_ = WardRobeManager.getIns().hasPutonById(vo.id);
         if(_loc3_ == false)
         {
            btn.currentPage = 1;
         }
         else
         {
            btn.currentPage = 2;
         }
      }
      else
      {
         this.txtConsume.text = "";
         if(vo.itemId != -1)
         {
            this.txtConsume.text = "消耗：" + ItemVoManager.getIns().getPropName(vo.itemId) + "x" + vo.num;
         }
         else if(vo.type === "fashion")
         {
            _loc4_ = WardRobeManager.getIns().fashionCanActive(vo.id);
            if(_loc4_)
            {
               this.txtConsume.text = "可激活";
               this.txtConsume.textColor = 16711680;
            }
         }
         if(vo.dungeonId > 0)
         {
            txtCan.visible = ClickRoleHead.playerInfo.equipsBag.getItemNumById(vo.id) > 0;
            if(txtCan.visible == false)
            {
               txtCan.visible = ClickRoleHead.userVo.equipments.hasItem(vo.id);
            }
            if(txtCan.visible == false)
            {
               if(ClickRoleHead.userVo.children)
               {
                  txtCan.visible = ClickRoleHead.userVo.children.equipments.hasItem(vo.id);
               }
            }
         }
      }
      _loc2_.x = _loc2_.y = 0;
      if(vo.type === "title")
      {
         _loc2_.setPropBgVisible(false);
         _loc2_.x = -35;
         _loc2_.y = 10;
         if(btn.currentPage == 2)
         {
            if(btn.buttonmc.putonIcon)
            {
               btn.buttonmc.putonIcon.visible = false;
            }
         }
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc5_:Object = null;
      var _loc6_:String = null;
      var _loc4_:PropBody = param1.currentTarget as PropBody;
      var _loc2_:int = int(vo.id);
      var _loc7_:String = vo.name;
      var _loc3_:Boolean = WardRobeManager.getIns().inBodyWardBore(_loc2_);
      if(_loc4_.prop)
      {
         if(param1.type == "click")
         {
            _loc5_ = {
               "index":ClickRoleHead.pNum,
               "id":_loc2_,
               "part":vo.wardRobePart
            };
            this.newDispatchEvent("event-click",_loc5_,"TRY_ON");
         }
         else
         {
            _loc6_ = "名称：" + _loc7_ + "\n";
            _loc6_ = _loc6_ + "单击可试穿";
            _loc6_ = TipsManager.white(_loc6_);
            TipsManager.getIns().showSimple(_loc6_,_loc4_);
         }
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.sendMessage();
   }
   
   private function sendMessage() : void
   {
      this.newDispatchEvent("event-click",{
         "type":btn.currentPage,
         "vo":vo
      });
   }
}
