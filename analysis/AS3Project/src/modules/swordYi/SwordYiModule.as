package modules.swordYi
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.managers.ClickRoleHead;
   import models.vo.module.SwordShiVo;
   import models.vo.module.SwordYiVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.sword.model.SwordModelManager;
   import modules.swordYi.utils.SwordYiConst;
   import modules.swordYi.view.AttrItem;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class SwordYiModule extends BasicModule
   {
      
      protected var itemTops:Array = [];
      
      protected var itemBottoms:Array = [];
      
      protected var datas:Array = [];
      
      protected var tabbar:McTabBar;
      
      protected var title:MovieClip;
      
      protected var txtLv:TextField;
      
      protected var txtLv2:TextField;
      
      protected var txtTip:TextField;
      
      protected var txtDes:TextField;
      
      protected var txtSwordIcon:TextField;
      
      protected var propMessage:PropMessage;
      
      protected var level:int = 0;
      
      protected var effectMc:MovieClip;
      
      protected var swordMc:MovieClip;
      
      protected var lock:MovieClip;
      
      protected var equipIcon:MovieClip;
      
      protected var swordIcon:MovieClip;
      
      public var currVo:SwordShiVo;
      
      public var isCanUpgrade:int = 0;
      
      public function SwordYiModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         super.render();
         title = this.getMc("title");
         effectMc = this.getMc("effectMc");
         swordMc = this.getMc("swordMc");
         lock = this.getMc("lock");
         equipIcon = this.getMc("equipIcon");
         swordIcon = this.getMc("swordIcon");
         propMessage = this.createPropBodyMessage(340,431,2,2,10);
         txtLv = this.createTextField(194,309,50,25,"left",18,0,false);
         txtLv2 = this.createTextField(581,93,50,25,"left",18,16777215);
         txtTip = this.createTextField(588,282,255,23,"center",15,9582095,false);
         txtDes = this.createtTitleTextMultiline(189,363,322,70,"",0,16,0);
         txtSwordIcon = this.createTitleText(590,363,236,"任意剑势等级至 10 级可点亮一把",0,"center",16,9582095);
         this.createTitleText(213,538,270,"携带一个剑势，释放剑阵时，附带剑势效果",0,"center",16,9582095);
         this.getBtn("btnPutOn").y = this.getBtn("btnPutDown").y;
         this.createItem();
         this.initTabbar();
         this.selectSword();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(431);
         this.addChild(lock);
         lock.x = 520;
         initPlayerHead(false,new Point(10,245),new Point(10,345));
         this.addMcButton(700,38);
      }
      
      public function addMcButton(param1:int, param2:int) : void
      {
         var x:int = param1;
         var y:int = param2;
         CreateComponent.createMcButton("材料获取",x,y,this,function(param1:*):void
         {
            Unify.openModule("propExchange","swordYi");
         });
      }
      
      override protected function updateData() : void
      {
         SwordModelManager.getIns().setP1P2(ClickRoleHead.pNum);
         this.selectSword();
         this.updateButton();
         this.onTabbarNext();
      }
      
      protected function selectSword() : void
      {
         var _loc3_:Object = SwordModelManager.getIns().curr;
         var _loc2_:String = "empty";
         for(var _loc1_ in _loc3_)
         {
            if(_loc3_[_loc1_]["use"])
            {
               _loc2_ = "s_" + _loc1_;
            }
         }
         swordMc.gotoAndStop(_loc2_);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:AttrItem = null;
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            _loc1_ = new AttrItem(this.moduleName,"attrItem1");
            this.addChild(_loc1_);
            itemTops.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(itemTops,2,14,6,541,124);
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new AttrItem2(this.moduleName,"attrItem2");
            AttrItem2(_loc1_).index = _loc2_;
            this.addChild(_loc1_);
            itemBottoms.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(itemBottoms,1,0,-5,577,397);
      }
      
      protected function initTabbar() : void
      {
         var _loc2_:int = 0;
         var _loc3_:SwordShiVo = null;
         var _loc4_:Object = null;
         datas = Unify.vos("SwordShi.xml");
         if(datas.length == 0)
         {
            for each(_loc4_ in [{
               "id":1,
               "name":"幽冥剑势",
               "effect1":9000700,
               "describe":"唤出火莲虚影，朝周围大范围进行攻击",
               "resourceId":6496,
               "icon":"1.png"
            },{
               "id":2,
               "name":"血海剑势",
               "effect1":9000600,
               "describe":"召唤血剑刺向敌人",
               "resourceId":6495,
               "icon":"2.png"
            },{
               "id":3,
               "name":"鬼影剑势",
               "effect1":9000800,
               "describe":"召唤九道剑中魔灵朝敌人飞袭，命中后降低敌人闪避和防御（可叠加九层）",
               "resourceId":6497,
               "icon":"3.png"
            }])
            {
               _loc3_ = new SwordShiVo();
               _loc3_.id = _loc4_.id;
               _loc3_.name = _loc4_.name;
               _loc3_.part = "swordShi";
               _loc3_.effect1 = _loc4_.effect1;
               _loc3_.describe = _loc4_.describe;
               _loc3_.resourceId = _loc4_.resourceId;
               _loc3_.icon = _loc4_.icon;
               _loc3_.levelMax = 10;
               _loc3_.itemId = "185300002;185300002;185300002,185300003;185300002,185300003;185300002,185300003;185300002,185300003;185300002,185300003;185300002,185300003;185300002,185300003;185300002,185300003";
               _loc3_.itemNum = "20;10;10,10;15,20;20,20;25,30;30,30;35,35;40,40;50,50";
               datas.push(_loc3_);
            }
         }
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < datas.length)
         {
            _loc1_.push(datas[_loc2_].name);
            _loc2_++;
         }
         tabbar = this.createMcTabBar(_loc1_);
         tabbar.tabbarIndex = 0;
      }
      
      public function createMcTabBar(param1:Array) : McTabBar
      {
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc5_:TextField = null;
         var _loc2_:McButton = null;
         var _loc4_:McTabBar = new McTabBar();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = this.addMovieClip("btnMenu");
            _loc3_.x = 60;
            _loc3_.y = 85 + _loc6_ * 50;
            _loc5_ = this.createTextField(4,10,100,23,"center",16,16646053);
            _loc5_.text = param1[_loc6_];
            _loc3_.addChild(_loc5_);
            _loc3_.txt = _loc5_;
            _loc3_.name = _loc5_.text;
            _loc2_ = new McButton();
            _loc2_.buttonmc = _loc3_;
            _loc4_.addMcItem(_loc2_);
            _loc6_++;
         }
         _loc4_.newAddEventListener("change",onTabbarChange);
         return _loc4_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         currVo = datas[tabbar.tabbarIndex];
         onTabbarNext();
      }
      
      protected function onTabbarNext() : void
      {
         var _loc11_:Array = null;
         var _loc7_:Array = null;
         var _loc12_:int = 0;
         var _loc10_:Number = Number(NaN);
         var _loc1_:Number = Number(NaN);
         var _loc5_:PropBody = null;
         var _loc6_:Object = null;
         if(currVo == null)
         {
            return;
         }
         var _loc4_:Object = SwordModelManager.getIns().getSwordShi()[currVo.id] || {};
         var _loc3_:int = tabbar.tabbarIndex + 1;
         level = int(_loc4_.lv) || 0;
         txtLv.text = "Lv" + level;
         txtDes.text = currVo.describe;
         title.gotoAndStop(_loc3_);
         effectMc.gotoAndStop(_loc3_);
         this.removePropBodyAll(propMessage);
         var _loc2_:Array = currVo.itemId.split(";");
         var _loc9_:Array = currVo.itemNum.split(";");
         var _loc8_:* = level < _loc2_.length;
         this.propMessage.visible = _loc8_;
         if(_loc8_)
         {
            _loc11_ = _loc2_[level].split(",");
            _loc7_ = _loc9_[level].split(",");
            propMessage.setCenterRank(_loc11_.length);
            _loc12_ = 0;
            while(_loc12_ < _loc11_.length)
            {
               _loc10_ = Number(_loc11_[_loc12_]);
               _loc1_ = Number(_loc7_[_loc12_]);
               _loc5_ = propMessage.propBodys[_loc12_];
               _loc5_.addPropByItemVo(new ItemVo(_loc10_,_loc1_));
               _loc6_ = Unify.getFmAndFzById(_loc10_,_loc1_);
               _loc5_.addFenShu(_loc6_.show,_loc6_.color);
               _loc12_++;
            }
            this.addPropBodyEvent(propMessage);
         }
         this.setButton(level,_loc2_.length);
         this.updateAttr();
         this.updateButton();
         this.updateEquip(level);
      }
      
      protected function updateEquip(param1:int) : void
      {
         equipIcon.visible = false;
         if(param1 == 0)
         {
            return;
         }
         var _loc3_:Object = SwordModelManager.getIns().curr;
         this.setNamesVisible(["btnPutDown","btnPutOn"],false);
         for(var _loc2_ in _loc3_)
         {
            if(_loc3_[_loc2_]["swordShi"] == currVo.id)
            {
               equipIcon.visible = true;
            }
         }
         equipIcon.visible ? this.setNamedVisible("btnPutDown",true) : this.setNamedVisible("btnPutOn",true);
      }
      
      protected function setButton(param1:int, param2:int) : void
      {
         var _loc4_:SimpleButton = this.getBtn("btnUpgrade");
         var _loc3_:SimpleButton = this.getBtn("btnPutDown");
         var _loc5_:SimpleButton = this.getBtn("btnPutOn");
         _loc4_.x = 215;
         _loc3_.x = _loc5_.x = 378;
         this.setNamesVisible(["btnActivity","btnUpgrade","btnPutDown","btnPutOn"],true);
         if(param1 == 0)
         {
            _loc4_.x = 295;
            this.setNamesVisible(["btnUpgrade","btnPutDown","btnPutOn"],false);
         }
         else if(param1 == param2)
         {
            this.setNamesVisible(["btnUpgrade","btnActivity"],false);
            _loc3_.x = _loc5_.x = 295;
         }
         else
         {
            this.setNamesVisible(["btnActivity"],false);
         }
      }
      
      protected function updateButton() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:Object = null;
         var _loc2_:MovieClip = null;
         _loc4_ = 0;
         while(_loc4_ < datas.length)
         {
            _loc3_ = datas[_loc4_];
            _loc1_ = SwordModelManager.getIns().getSwordShi()[_loc3_.id];
            _loc2_ = tabbar.getMcButtonByIndex(_loc4_).buttonmc;
            _loc2_.txt.text = _loc2_.name;
            if(_loc1_ && _loc1_.lv > 0)
            {
               _loc2_.txt.text += "Lv" + _loc1_.lv;
               isCanUpgrade = 1;
            }
            _loc4_++;
         }
      }
      
      protected function updateAttr() : void
      {
         var _loc5_:int = 0;
         var _loc1_:AttrItem = null;
         var _loc2_:int = int(SwordModelManager.getIns().getSwordYi().lv || 0);
         var _loc7_:SwordYiVo = SwordYiConst.getSwordYiVo(_loc2_ > 0 ? _loc2_ : 1);
         var _loc3_:Object = _loc7_.cloneToObject();
         delete _loc3_.id;
         var _loc6_:Array = [];
         for(var _loc4_ in _loc3_)
         {
            _loc6_.push({
               "name":_loc4_,
               "key":_loc4_,
               "value":_loc3_[_loc4_]
            });
         }
         AttributeValue.ArraySortByAttribute(_loc6_);
         _loc5_ = 0;
         while(_loc5_ < itemTops.length)
         {
            _loc1_ = itemTops[_loc5_];
            _loc1_.setData(_loc6_[_loc5_]);
            if(_loc2_ == 0)
            {
               _loc1_.setZero();
            }
            _loc5_++;
         }
         txtLv2.text = "Lv" + _loc2_;
         txtTip.text = _loc2_ == 10 ? "" : "任意剑势达到 Lv" + (_loc2_ + 1) + " 即可升级剑意 Lv" + (_loc2_ + 1);
         this.setNamesVisible(["btnUpgrade2","maxLevel"],true);
         _loc2_ == 10 ? this.setNamedVisible("btnUpgrade2",false) : this.setNamedVisible("maxLevel",false);
         updateAttrZj();
      }
      
      protected function updateAttrZj() : void
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:AttrItem = null;
         var _loc6_:Object = SwordModelManager.getIns().getSwordYi();
         var _loc3_:Object = _loc6_.attr || {};
         var _loc7_:String = "";
         var _loc8_:String = "";
         var _loc9_:Object = SwordModelManager.getIns().getSwordShi();
         var _loc10_:String = null;
         for(_loc10_ in _loc3_)
         {
            if(_loc7_.length > 0)
            {
               _loc7_ += ",";
            }
            _loc7_ += _loc10_ + "=" + _loc3_[_loc10_];
         }
         for(_loc10_ in _loc9_)
         {
            if(_loc8_.length > 0)
            {
               _loc8_ += ",";
            }
            _loc8_ += _loc10_ + ":" + (_loc9_[_loc10_] == null ? "null" : _loc9_[_loc10_].lv);
         }
         SimpleTextLog.getIns().log("SWORDYI_ZJ_STATE lv=" + (int(_loc6_.lv || 0)) + " attr=" + (_loc7_.length > 0 ? _loc7_ : "empty") + " swordShi=" + (_loc8_.length > 0 ? _loc8_ : "empty"));
         lock.visible = (int(_loc6_.lv || 0)) < 10;
         var _loc1_:int = 0;
         _loc5_ = buildOrderedZhuanJingAttrs(_loc3_);
         SimpleTextLog.getIns().log("SWORDYI_ZJ_RENDER count=" + _loc5_.length + " lockVisible=" + lock.visible);
         _loc4_ = 0;
         while(_loc4_ < itemBottoms.length)
         {
            _loc2_ = itemBottoms[_loc4_];
            if(_loc4_ < _loc5_.length)
            {
               _loc2_.setData(_loc5_[_loc4_]);
               _loc1_++;
            }
            else
            {
               AttrItem2(_loc2_).setClose(_loc4_ - 1);
            }
            _loc4_++;
         }
         if(_loc1_ == 4)
         {
            txtSwordIcon.text = "三把剑势修炼至10级后激活全部属性";
            swordIcon.visible = false;
         }
      }
      
      protected function buildOrderedZhuanJingAttrs(param1:Object) : Array
      {
         var key:String = null;
         var value:Number = Number(NaN);
         var list:Array = [];
         var added:Object = {};
         var order:Array = ["hpMax","phyDef","mpMax","atk"];
         if(param1 == null)
         {
            return list;
         }
         for each(key in order)
         {
            if(param1.hasOwnProperty(key))
            {
               value = Number(param1[key]);
               if(!isNaN(value))
               {
                  list.push({
                     "name":key,
                     "key":key,
                     "value":value
                  });
                  added[key] = true;
               }
            }
         }
         for(key in param1)
         {
            value = Number(param1[key]);
            if(!added[key] && !isNaN(value))
            {
               list.push({
                  "name":key,
                  "key":key,
                  "value":value
               });
            }
         }
         return list;
      }
      
      public function update() : void
      {
         onTabbarNext();
      }
      
      protected function setNamesVisible(param1:Array, param2:Boolean) : void
      {
         var _loc3_:String = null;
         for each(_loc3_ in param1)
         {
            this.setNamedVisible(_loc3_,param2);
         }
      }
      
      protected function setNamedVisible(param1:String, param2:Boolean) : void
      {
         if(mainPanel[param1] != null)
         {
            mainPanel[param1].visible = param2;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

