package modules.union.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   import modules.utils.Open4399Filter;
   import modules.utils.Unify;
   
   public class UnionSeekView
   {
      
      public static const UNION_LIST:int = 1;
      
      public static const APPLY_LIST:int = 2;
      
      public static const SHOW_SEEK:int = 3;
      
      public static const SHOW_TOTAL:int = 4;
      
      public var showType:int;
      
      public var backFunction:Function;
      
      public var backShowTotalFun:Function;
      
      private var backDatas:Array;
      
      private var seekDatas:Array;
      
      private var container:MovieClip;
      
      private var type:int;
      
      private var text:TextField;
      
      private var seekName:String;
      
      public function UnionSeekView(param1:MovieClip, param2:int)
      {
         super();
         showType = 4;
         this.container = param1;
         this.type = param2;
         param1.label.gotoAndStop(param2);
         param1.label.visible = false;
         text = CreateComponent.createTextField(88,5,189,25,"none",16,0,false);
         text.selectable = true;
         text.mouseEnabled = true;
         text.type = "input";
         param1.addChild(text);
         var _loc3_:TextField = CreateComponent.createTextField(0,7,80,25,"none",18,0,false);
         param1.addChild(_loc3_);
         if(param2 == 1)
         {
            seekName = "联盟名称";
         }
         else
         {
            seekName = "玩家名称";
         }
         _loc3_.text = seekName;
         param1.btn_ss.addEventListener("click",onStartSeek);
         param1.btn_xsqb.addEventListener("click",onShowTotal);
      }
      
      public function setSeekDatas(param1:Array) : void
      {
         seekDatas = param1;
      }
      
      public function onShowTotal(param1:MouseEvent) : void
      {
         if(Boolean(backShowTotalFun))
         {
            backShowTotalFun();
            showType = 4;
         }
      }
      
      private function onStartSeek(param1:MouseEvent) : void
      {
         var _loc2_:String = text.text;
         if(_loc2_ == "")
         {
            CreateComponent.createAutoWarnBar("请输入名字");
            return;
         }
         Open4399Filter.getIns().checkString({"str":text.text},checkCallBack);
      }
      
      private function checkCallBack(param1:Boolean) : void
      {
         if(param1)
         {
            refreshData();
         }
         else
         {
            Unify.alert(0,"内容包含敏感字符");
         }
      }
      
      public function refreshData() : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc1_:RegExp = null;
         var _loc2_:Array = null;
         backDatas = [];
         var _loc6_:int = 0;
         var _loc5_:String = text.text;
         _loc6_ = 0;
         while(_loc6_ < seekDatas.length)
         {
            _loc4_ = seekDatas[_loc6_];
            _loc3_ = _loc4_.name || _loc4_.leagueId;
            _loc1_ = new RegExp(_loc5_,"g");
            _loc2_ = _loc3_.match(_loc1_);
            if(_loc2_.length > 0)
            {
               backDatas.push(_loc6_);
            }
            _loc6_++;
         }
         if(Boolean(backFunction))
         {
            showType = 3;
            backFunction(backDatas);
         }
         if(backDatas.length == 0)
         {
            if(type == 1)
            {
               CreateComponent.createAutoWarnBar("不存在该联盟");
            }
            else
            {
               CreateComponent.createAutoWarnBar("不存在该玩家");
            }
         }
      }
      
      public function dispose() : void
      {
         container.btn_ss.removeEventListener("click",onStartSeek);
         container.btn_xsqb.removeEventListener("click",onShowTotal);
         backDatas = null;
         seekDatas = null;
         container = null;
         text = null;
      }
   }
}

