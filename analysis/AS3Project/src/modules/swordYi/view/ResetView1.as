package modules.swordYi.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.ClickRoleHead;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SwordYiZhuanJingVo;
   import modules.basic.BasicView;
   import modules.sword.model.SwordModelManager;
   import modules.swordYi.utils.SwordYiConst;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class ResetView1 extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var txt:TextField;
      
      protected var txtProp1:TextField;
      
      protected var txtProp2:TextField;
      
      private var tabbar:McTabBar;
      
      private var svo:SwordYiZhuanJingVo;
      
      private var nameDic:Object = {};
      
      private var attrCount:int = 0;
      
      private var cost:Object = {};
      
      public function ResetView1(param1:MovieClip, param2:String = null)
      {
         super();
         this.mainPanel = param1;
         this.moduleName = param2;
         param1.y = 102;
         initData();
         initView();
      }
      
      protected function initData() : void
      {
         svo = SwordYiConst.getZhuanJingVo();
         var a:Array = svo.swordYiZhuanJingReset.split(";");
         var b:Array = svo.swordYiZhuanJingSuperReset.split(";");
         nameDic[0] = {
            "name":ItemVoManager.getIns().getPropName(a[0]),
            "id":a[0],
            "count":a[1]
         };
         nameDic[1] = {
            "name":ItemVoManager.getIns().getPropName(b[0]),
            "id":b[0],
            "count":b[1].split(",")
         };
      }
      
      protected function initView() : void
      {
         var i:int = 0;
         while(i < 4)
         {
            var item:AttrItem3 = new AttrItem3(this.moduleName,"attrItem3");
            item.index = i;
            item.newAddEventListener("event-click",onClick);
            addItem(item);
            items.push(item);
            i++;
         }
         Unify.displayRank(items,1,0,12,52,95);
         createText();
         tabbar = getMcTabBar(["btn1","btn2"],mainPanel);
         tabbar.tabbarIndex = 0;
      }
      
      protected function createText() : void
      {
         addItem(createTitleText(103,270,93,nameDic[0].name + "洗炼",0,"left",14,0));
         addItem(createTitleText(260,270,93,nameDic[1].name + "洗炼",0,"left",14,0));
         txt = createTextField(140,300,130,20,"center",14,0,false);
         txtProp1 = createTextField(50,340,100,20,"left",14,0,false);
         txtProp2 = createTextField(283,340,100,20,"left",14,0,false);
         addItem(txt);
         addItem(txtProp1);
         addItem(txtProp2);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         for each(var item in items)
         {
            item.setType(tabbar.tabbarIndex);
         }
         updateText();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var selected:int = 0;
         for each(var item in items)
         {
            if(item.isSelect)
            {
               selected++;
            }
         }
         if(selected == attrCount)
         {
            (param1.currentTarget as AttrItem3).unSelect();
            alert(0,"请勿全部锁定");
            return;
         }
         updateText();
      }
      
      public function updateTextProp() : void
      {
         txtProp1.text = nameDic[0].name + ":" + Unify.getItemNumById(nameDic[0].id);
         txtProp2.text = nameDic[1].name + ":" + Unify.getItemNumById(nameDic[1].id);
      }
      
      protected function updateText() : void
      {
         var data:Object = nameDic[tabbar.tabbarIndex];
         if(tabbar.tabbarIndex == 0)
         {
            txt.text = "消耗" + data.name + "x" + data.count;
         }
         else
         {
            var locked:int = 0;
            for each(var item in items)
            {
               if(item.isSelect)
               {
                  locked++;
               }
            }
            txt.text = "消耗" + data.name + "x" + data.count[locked];
            cost = {
               "id":data.id,
               "count":data.count[locked]
            };
         }
      }
      
      public function setData(param1:Object = null) : void
      {
         attrCount = 0;
         var attrs:Object = SwordModelManager.getIns().getSwordYi().attr || {};
         var list:Array = buildOrderedAttrList(attrs);
         var i:int = 0;
         while(i < items.length)
         {
            var item:AttrItem3 = items[i];
            if(i < list.length)
            {
               item.setData(list[i]);
               var _loc7_:int = int(attrCount + 1);
               attrCount = _loc7_;
            }
            else
            {
               item.setClose(i - 1);
            }
            i++;
         }
      }
      
      protected function buildOrderedAttrList(param1:Object) : Array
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
      
      override public function set visible(param1:Boolean) : void
      {
         mainPanel.visible = param1;
      }
      
      public function get param() : Object
      {
         var result:Object = {"pNum":ClickRoleHead.pNum};
         if(tabbar.tabbarIndex == 1)
         {
            result["super"] = 1;
            var locks:Array = [];
            for each(var item in items)
            {
               if(item.isSelect)
               {
                  locks.push(item.attrName);
               }
            }
            result["lock"] = locks;
            result["cost"] = cost;
         }
         return result;
      }
   }
}

