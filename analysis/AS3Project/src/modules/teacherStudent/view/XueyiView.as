package modules.teacherStudent.view
{
   import models.vo.module.AccountInfoVo;
   import models.vo.module.LearnSkillVo;
   import modules.basic.BasicView;
   import modules.basic.IData;
   
   public class XueyiView extends BasicView implements IData
   {
      
      private var items:Vector.<Item> = new Vector.<Item>();
      
      private var _id1:int;
      
      private var _id2:int;
      
      private var gem:int;
      
      public function XueyiView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.moduleName = "teacherStudent";
         mainPanel = getMovieClip("xueyi_panel");
         this.addChild(mainPanel);
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = new Item(_loc2_);
            _loc1_.y = 334;
            _loc1_.x = 234 + _loc2_ * 270;
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function update(param1:Object) : void
      {
         updateNum(param1);
      }
      
      private function updateNum(param1:Object) : void
      {
         var _loc3_:Item = items[0];
         var _loc2_:int = 0;
         for(var _loc4_:String in param1)
         {
            if(int(_loc4_) == _loc3_.vo.id)
            {
               _loc2_ = _loc3_.vo.learnNum - param1[_loc4_];
               _loc3_.dayTxt.text = "今日剩余：" + _loc2_ + "次";
               if(param1)
               {
                  this.updateBtn(_loc2_);
               }
            }
         }
      }
      
      private function updateBtn(param1:int) : void
      {
         this.btnIsMouseEnabled(getBtn("btn_mrxy"),param1 > 0);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc7_:int = 0;
         var _loc5_:Item = null;
         var _loc6_:LearnSkillVo = null;
         var _loc8_:AccountInfoVo = param1.vo;
         var _loc4_:Array = param1.learnSkill;
         var _loc3_:Array = ["灵魂：","点券："];
         _loc7_ = 0;
         while(_loc7_ < items.length)
         {
            _loc5_ = items[_loc7_];
            _loc6_ = _loc4_[_loc7_];
            _loc2_ = _loc6_.learnNum == -1 ? "不限" : _loc6_.learnNum + "次";
            _loc5_.moneyTxt.text = _loc3_[_loc7_] + _loc6_.num;
            _loc5_.dayTxt.text = "今日剩余：" + _loc2_;
            _loc5_.setDes(_loc6_.describe,_loc8_.teacherVo.getDay());
            _loc5_.vo = _loc6_;
            if(_loc7_ == 0)
            {
               _id1 = _loc6_.id;
            }
            else
            {
               _id2 = _loc6_.id;
               gem = _loc6_.num;
            }
            _loc7_++;
         }
         updateNum(_loc8_.learnSkill);
      }
      
      override public function dispose() : void
      {
      }
      
      public function get data1() : Object
      {
         return {
            "learnSkillId":_id1,
            "gem":0
         };
      }
      
      public function get data2() : Object
      {
         return {
            "learnSkillId":_id2,
            "gem":gem
         };
      }
   }
}

import flash.text.TextField;
import models.vo.module.LearnSkillVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   public var desTxt:TextField;
   
   public var moneyTxt:TextField;
   
   public var dayTxt:TextField;
   
   public var vo:LearnSkillVo;
   
   public var type:int = 0;
   
   public function Item(param1:int)
   {
      super();
      this.type = param1;
      var _loc2_:Array = [16777215,16776960];
      desTxt = CreateComponent.createTextMultiline(0,-10,215,90,"none",16);
      this.addChild(desTxt);
      moneyTxt = createTextField(15,60,160,23,"left",16,_loc2_[param1]);
      dayTxt = createTextField(15,94,160,23,"left",16,0,false);
   }
   
   public function setDes(param1:String, param2:int) : void
   {
      var _loc3_:Array = param1.split("N");
      desTxt.htmlText = TipsManager.line(_loc3_[0] + param2 + _loc3_[1],5);
   }
}
