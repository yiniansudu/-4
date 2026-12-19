package modules.union.model
{
   import com.game.utils.VoBasic;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.UnionDevoteVo;
   import models.vo.module.UnionVo;
   import org.moon.TipsManager;
   
   public class UnionLogVo extends VoBasic
   {
      
      public var type:int;
      
      public var time:Number;
      
      public var name1:String;
      
      public var name2:String;
      
      public var uid1:String;
      
      public var uid2:String;
      
      public var level:int;
      
      public var devoteId:int;
      
      public var message:String;
      
      public var curDayAllDevote:int;
      
      public var week:int;
      
      public var original:String;
      
      public var un1:String;
      
      public var un2:String;
      
      public var itemId:String;
      
      public var itemName:String;
      
      public function UnionLogVo()
      {
         super();
      }
      
      public function buildFromString(param1:String) : void
      {
         this.original = param1;
         var _loc2_:Array = param1.split(" ");
         time = Number(_loc2_[0]);
         type = Number(_loc2_[1]);
         name1 = _loc2_[2];
         if(type == 0)
         {
            name2 = _loc2_[3];
         }
         else if(type == 3)
         {
            level = Number(_loc2_[3]);
            devoteId = Number(_loc2_[4]);
            curDayAllDevote = Number(_loc2_[5]);
            un1 = _loc2_[6];
            un2 = _loc2_[7];
         }
         else if(type == 4)
         {
            message = _loc2_[3];
         }
         else if(type == 5)
         {
            level = Number(_loc2_[3]);
            devoteId = Number(_loc2_[4]);
            curDayAllDevote = Number(_loc2_[5]);
            week = Number(_loc2_[6]);
            un1 = _loc2_[7];
            un2 = _loc2_[8];
         }
         else if(type == 6)
         {
            devoteId = Number(_loc2_[3]);
            curDayAllDevote = Number(_loc2_[4]);
         }
         else if(type == 9)
         {
            name2 = _loc2_[3];
            itemId = _loc2_[4];
            itemName = ItemVoManager.getIns().getPropName(Number(itemId));
         }
         if(name1)
         {
            uid1 = name1.split("(")[1];
            name1 = name1.split("(")[0];
         }
         if(name2)
         {
            uid2 = name2.split("(")[1];
            name2 = name2.split("(")[0];
         }
      }
      
      public function get log() : String
      {
         var _loc9_:UnionDevoteVo = null;
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc1_:int = 0;
         var _loc2_:UnionVo = null;
         var _loc4_:int = 0;
         var _loc8_:String = null;
         var _loc12_:String = null;
         var _loc11_:Date = null;
         var _loc10_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = "";
         if(type == 0)
         {
            _loc7_ = name2 + "被" + name1 + "踢出联盟";
         }
         else if(type == 1)
         {
            _loc7_ = name1 + "退出联盟";
         }
         else if(type == 2)
         {
            _loc7_ = name1 + "加入联盟";
         }
         else if(type == 3)
         {
            _loc9_ = UnionModelManager.getIns().getUnionDevoteVoById(devoteId);
            if(_loc9_)
            {
               _loc5_ = _loc9_.value;
               _loc3_ = un1 ? un1 : _loc9_.unionExpAdd;
               _loc1_ = int(un2 ? un2 : _loc9_.roleDevoteAdd);
               if(_loc9_.id == 1)
               {
                  _loc2_ = UnionModelManager.getIns().getUnionVoById(level);
                  _loc4_ = 0;
                  _loc8_ = curDayAllDevote + "/" + _loc4_;
                  if(curDayAllDevote == _loc4_)
                  {
                     _loc3_ = "0";
                  }
                  _loc7_ = name1 + "贡献" + _loc5_ + "灵魂，个人贡献+" + _loc1_ + "，联盟资金+" + _loc3_;
               }
               else if(_loc9_.id == 2)
               {
                  _loc12_ = _loc3_ == "0" ? "银锭" : "夜明珠";
                  _loc7_ = name1 + "贡献1个" + _loc12_ + "，个人贡献+" + _loc1_ + "，联盟资金+" + _loc3_;
               }
               else
               {
                  _loc7_ = name1 + "贡献" + _loc5_ + "点券，个人贡献+" + _loc1_ + "，联盟资金+" + _loc3_;
               }
            }
            else
            {
               _loc7_ = name1 + "贡献日志异常";
            }
         }
         else if(type == 4)
         {
            _loc7_ = name1 + "：" + message;
         }
         else if(type == 5)
         {
            _loc9_ = UnionModelManager.getIns().getUnionDevoteVoById(devoteId);
            if(_loc9_)
            {
               _loc5_ = _loc9_.value;
               _loc3_ = un1 ? un1 : _loc9_.unionExpAdd;
               _loc1_ = int(un2 ? un2 : _loc9_.roleDevoteAdd);
               if(_loc9_.id == 1)
               {
                  _loc2_ = UnionModelManager.getIns().getUnionVoById(level);
                  _loc4_ = 0;
                  _loc8_ = curDayAllDevote + "/" + _loc4_;
                  if(curDayAllDevote == _loc4_)
                  {
                     _loc3_ = "0";
                  }
                  _loc11_ = new Date();
                  _loc11_.time = time;
                  _loc10_ = _loc11_.day == 0 ? 7 : _loc11_.day;
                  _loc11_.setDate(_loc11_.date - (_loc10_ - week));
                  _loc6_ = int(_loc11_.month + 1) + "月" + _loc11_.date + "日";
                  _loc7_ = name1 + "补贡成功，个人贡献+" + _loc1_ + "，联盟资金+" + _loc3_;
               }
            }
            else
            {
               _loc7_ = name1 + "补贡日志异常";
            }
         }
         else if(type == 6)
         {
            _loc7_ = "挑战联盟BOSS，联盟资金+" + devoteId;
         }
         else if(type == 9)
         {
            _loc7_ = name1 + "铲除了" + name2 + "种植的" + itemName;
         }
         _loc6_ = DateModelManager.getIns().getFullDateTimeHz(time);
         _loc6_ = _loc6_.split("年")[1];
         return TipsManager.black(_loc6_) + "  " + TipsManager.common(_loc7_);
      }
   }
}

