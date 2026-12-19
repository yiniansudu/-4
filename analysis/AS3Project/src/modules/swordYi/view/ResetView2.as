package modules.swordYi.view
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.display.MovieClip;
   import modules.sword.model.SwordModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   
   public class ResetView2 extends ResetView1
   {
      
      private var lefts:Array = [];
      
      private var rights:Array = [];
      
      public function ResetView2(param1:MovieClip, param2:String = null)
      {
         super(param1,param2);
      }
      
      override protected function initView() : void
      {
         var i:int = 0;
         var item:AttrItem4 = null;
         while(i < 4)
         {
            item = new AttrItem4(this.moduleName,"attrItem4");
            this.addItem(item);
            lefts.push(item);
            item = new AttrItem4(this.moduleName,"attrItem4");
            this.addItem(item);
            rights.push(item);
            i++;
         }
         Unify.displayRank(lefts,1,1,12,41,130);
         Unify.displayRank(rights,1,1,12,244,130);
      }
      
      override public function setData(param1:Object = null) : void
      {
         var hasPair:Boolean = param1 != null && (param1.hasOwnProperty("oldAttr") || param1.hasOwnProperty("newAttr"));
         var columns:Array = [this.lefts,this.rights];
         var values:Array = [normalizeAttr(hasPair ? param1.oldAttr : SwordModelManager.getIns().getSwordYi()),normalizeAttr(hasPair ? param1.newAttr : param1)];
         var compare:Object = {};
         SimpleTextLog.getIns().log("SWORDYI_RESETVIEW2_STATEFIX active=true");
         SimpleTextLog.getIns().log("SWORDYI_RESET_DATA hasPair=" + hasPair + " old=" + describeAttr(values[0]) + " new=" + describeAttr(values[1]) + " oldCount=" + buildOrderedAttrList(values[0]).length + " newCount=" + buildOrderedAttrList(values[1]).length);
         var columnIndex:int = 0;
         while(columnIndex < 2)
         {
            renderColumn(columns[columnIndex],values[columnIndex],compare,columnIndex == 1);
            columnIndex++;
         }
      }
      
      private function normalizeAttr(param1:Object) : Object
      {
         if(param1 == null)
         {
            return {};
         }
         if(param1.attr != null)
         {
            return param1.attr;
         }
         if(param1.swordYi != null && param1.swordYi.attr != null)
         {
            return param1.swordYi.attr;
         }
         return param1;
      }
      
      private function describeAttr(param1:Object) : String
      {
         var result:String = "";
         var key:String = null;
         if(param1 == null)
         {
            return "null";
         }
         for(key in param1)
         {
            if(result.length > 0)
            {
               result += ",";
            }
            result += key + "=" + param1[key];
         }
         return result.length > 0 ? result : "empty";
      }
      
      private function renderColumn(param1:Array, param2:Object, param3:Object, param4:Boolean) : void
      {
         var i:int = 0;
         var data:Object = null;
         var item:AttrItem4 = null;
         var oldValue:Number = Number(NaN);
         var list:Array = buildOrderedAttrList(param2);
         SimpleTextLog.getIns().log("SWORDYI_RESET_COLUMN side=" + (param4 ? "new" : "old") + " count=" + list.length);
         Unify.hide(param1);
         while(i < list.length && i < param1.length)
         {
            data = list[i];
            item = param1[i];
            item.setData(data);
            item.visible = true;
            SimpleTextLog.getIns().log("SWORDYI_RESET_ROW side=" + (param4 ? "new" : "old") + " index=" + i + " key=" + data.key + " raw=" + data.value + " name=" + AttributeValue.attributeToName(data.name) + " percent=" + AttributeValue.attributeToPercent(data.name,data.value) + " itemVisible=" + item.visible + " panelVisible=" + item.getMainPanel().visible);
            if(param4)
            {
               oldValue = Number(param3[data.key]);
               if(!isNaN(oldValue))
               {
                  if(Number(data.value) > oldValue)
                  {
                     item.arrow.gotoAndStop(1);
                  }
                  else if(Number(data.value) < oldValue)
                  {
                     item.arrow.gotoAndStop(2);
                  }
                  else
                  {
                     item.arrow.gotoAndStop(3);
                  }
               }
               else
               {
                  item.arrow.gotoAndStop(3);
               }
            }
            else
            {
               param3[data.key] = Number(data.value);
               item.arrow.gotoAndStop(3);
            }
            i++;
         }
      }
   }
}

