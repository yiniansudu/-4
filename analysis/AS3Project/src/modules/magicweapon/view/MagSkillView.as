package modules.magicweapon.view
{
   import flash.text.TextField;
   import models.managers.ClickRoleHead;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MagSkillView extends BasicViewNumPage
   {
      
      private var items:Array;
      
      private var datas:Array;
      
      public function MagSkillView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         this.moduleName = "magicweapon";
         mainPanel = getMovieClip("skillPanel");
         this.addChild(mainPanel);
         var _loc2_:TextField = this.createTitleText(214,120,500,"",371,"center",16,16757760,true);
         _loc2_.filters = Unify.glowFilter();
         onePageNum = 3;
         items = [];
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(items,1,0,5,152,149);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var proxy:RequestProxy;
         var e:MoonEvent = param1;
         if(Unify.showChangeMagic == 1)
         {
            this.alert(940);
            return;
         }
         if(Unify.showChangeMagic == 2)
         {
            this.alert(7);
            return;
         }
         proxy = new RequestProxy();
         proxy.sendMessage("scene.playerFourthHandler.skillAmulet",function(param1:*):void
         {
            ClickRoleHead.userVo.getRootUservo().skillAmulet = param1.skillAmulet;
            ClickRoleHead.userVo.getRootUservo().children.skillAmulet = param1.skillAmulet;
            ClickRoleHead.userVo.getRootUservo().children2.skillAmulet = param1.skillAmulet;
            proxy.sendNotification("NF_PLAYER_CHANGE_MAGIC_WEAPON",ClickRoleHead.pNum);
            updateViewer(recordPage);
         },e.data);
      }
      
      public function update() : void
      {
         var _loc3_:ItemVo = null;
         var _loc4_:int = 0;
         var _loc2_:ItemVo = null;
         datas = [];
         var _loc1_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().equipsBag.itemVos;
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc4_];
            if(_loc2_.growthRate > 0)
            {
               if(_loc2_.entityId == ClickRoleHead.userVo.skillAmulet)
               {
                  _loc3_ = _loc2_;
               }
               else
               {
                  datas.push(_loc2_);
               }
            }
            _loc4_++;
         }
         Unify.arraySortByParams(datas,["id","level"],true);
         if(_loc3_)
         {
            datas.unshift(_loc3_);
         }
         datas.unshift(ClickRoleHead.userVo.equipments.amulet);
         createNumPageBarNew();
      }
      
      protected function createNumPageBarNew() : void
      {
         total = datas.length;
         pageNum = 10;
         createNextPrevNumPage(480,493);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Item = null;
         var _loc4_:Object = null;
         Unify.hide(items);
         var _loc2_:int = int(datas.length);
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc5_ = _loc6_ + onePageNum * param1;
            if(_loc5_ < _loc2_)
            {
               _loc3_ = items[_loc6_];
               _loc4_ = datas[_loc5_];
               if(_loc4_)
               {
                  _loc3_.visible = true;
                  _loc3_.setData(_loc4_);
               }
            }
            _loc6_++;
         }
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.ClickRoleHead;
import models.vo.module.ItemVoManager;
import models.vo.module.MagicweaponVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.propskill.PropBodySkill;
import modules.utils.propskill.PropMessage;
import modules.utils.propskill.PropSkill;

class Item extends BasicView
{
   
   private var propSkillMessage:PropMessage;
   
   private var txtName:TextField;
   
   private var txtSkill:TextField;
   
   private var txtContent:TextField;
   
   private var itemVo:ItemVo;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("skillItem");
      propSkillMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),1);
      propSkillMessage.x = 75;
      propSkillMessage.y = 15;
      this.addChild(propSkillMessage);
      txtName = this.createTextField(55,79,100,23,"center",16,16773120);
      txtSkill = this.createTextField(187,16,100,23,"left",16,16773120);
      txtContent = this.createtTitleTextMultiline(187,41,308,70,"",0,14,0);
      this.getMc("iconQyz").x = this.getBtn("btn_qy").x;
      this.addBtnEventByName("btn_qy");
   }
   
   public function setData(param1:Object) : void
   {
      itemVo = param1 as ItemVo;
      var _loc3_:MagicweaponVo = ItemVoManager.getIns().getMagicweaponVoById(itemVo.id);
      var _loc2_:PropBodySkill = propSkillMessage.propBodys[0];
      _loc2_.addPropSkill(new PropSkill(_loc3_.effect1,null,null,true));
      txtSkill.text = _loc2_.prop.skillVo.name + "Lv." + itemVo.level;
      txtName.text = _loc3_.name;
      txtContent.text = _loc3_.describe;
      this.update();
   }
   
   public function update() : void
   {
      this.hides(["iconAttr","iconSkill","iconWood","btn_qy","iconQyz"]);
      var _loc3_:String = ClickRoleHead.userVo.equipments.amulet.entityId;
      var _loc2_:String = ClickRoleHead.userVo.skillAmulet as String;
      var _loc1_:int = 0;
      if(itemVo.entityId == _loc3_)
      {
         this.show("iconAttr");
         _loc1_++;
      }
      if(itemVo.entityId == _loc2_)
      {
         this.show("iconSkill");
         this.show("iconQyz");
         _loc1_++;
      }
      else
      {
         this.show("btn_qy");
      }
      if(itemVo.fiveElementNames.indexOf("木") >= 0)
      {
         this.show("iconWood");
      }
      if(_loc1_ == 2)
      {
         this.getMc("iconAttr").x = 13;
         this.getMc("iconSkill").x = 38;
      }
      else
      {
         this.getMc("iconAttr").x = this.getMc("iconSkill").x = 24;
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = {
         "pNum":ClickRoleHead.pNum,
         "entityId":itemVo.entityId
      };
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_qy");
   }
}
