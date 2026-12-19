package modules.unionRedpacket.view
{
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import modules.unionRedpacket.model.UnRedModelManager;
   import modules.utils.CreateComponent;
   
   public class UnRedGetView extends UnRedBasic
   {
      
      private var myGetTxt:TextField;
      
      private var sendNameTxt:TextField;
      
      private var remainTxt:TextField;
      
      private var sendTimeTxt:TextField;
      
      private var getNumTxt:TextField;
      
      public function UnRedGetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "unionRedpacet";
         mainPanel = getMovieClip("getRed_panel");
         this.addChild(mainPanel);
         text = CreateComponent.createTextMultiline(294,304,335,168,"none",15);
         text.mouseEnabled = true;
         this.addChild(text);
         myGetTxt = CreateComponent.createTextField(342,84,265,40,"center",32,16777113,false);
         sendNameTxt = CreateComponent.createTextField(302,141,340,34,"center",26,16777113,false);
         remainTxt = CreateComponent.createTextField(302,204,340,25,"center",18,16777113,false);
         sendTimeTxt = CreateComponent.createTextField(302,230,340,25,"center",18,0,false);
         getNumTxt = CreateComponent.createTextField(302,263,340,25,"center",18,16777113);
         this.addChild(myGetTxt);
         this.addChild(sendNameTxt);
         this.addChild(remainTxt);
         this.addChild(sendTimeTxt);
         this.addChild(getNumTxt);
      }
      
      public function setData(param1:Object = null) : void
      {
         var _loc6_:Object = null;
         var _loc8_:Object = null;
         var _loc12_:int = 0;
         var _loc10_:Object = null;
         var _loc2_:String = null;
         var _loc7_:String = null;
         if(param1 == null)
         {
            _loc8_ = UnRedModelManager.getIns().catchRedData;
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = _loc8_.gem;
            _loc6_ = UnRedModelManager.getIns().getRedPacket(_loc8_.curIndex);
         }
         else
         {
            _loc6_ = UnRedModelManager.getIns().getRedPacket(int(param1));
         }
         var _loc9_:Array = UnRedModelManager.getIns().getParticipationList(_loc6_.participationList);
         var _loc11_:int = UnRedModelManager.getIns().getMyGem(_loc9_);
         if(_loc11_ > 0)
         {
            myGetTxt.text = "我领到" + _loc11_ + "点券";
         }
         else if(_loc11_ == 0)
         {
            if(_loc6_.returnGem == 0)
            {
               myGetTxt.text = "还没领取";
            }
            else
            {
               myGetTxt.text = "手慢了";
            }
         }
         sendNameTxt.text = _loc6_.name + "的红包";
         sendTimeTxt.text = "发放时间：" + DateModelManager.getIns().getFullDatetime(_loc6_.time,"/");
         var _loc4_:int = _loc6_.totalGem - _loc6_.gem;
         if(_loc6_.returnGem > 0)
         {
            remainTxt.text = "剩余" + _loc6_.returnGem + "点券没有被领取，现已返还";
            _loc4_ = _loc6_.totalGem - _loc6_.returnGem;
         }
         getNumTxt.text = "已领取" + _loc6_.participationNum + "/" + _loc6_.sendNum + "个，共" + _loc4_ + "/" + _loc6_.totalGem + "点券";
         var _loc3_:String = "";
         var _loc5_:Array = ["#FFFFFF","#FFFF00"];
         _loc12_ = 0;
         while(_loc12_ < _loc9_.length)
         {
            _loc10_ = _loc9_[_loc12_];
            _loc2_ = DateModelManager.getIns().getFullDatetime(_loc10_.time);
            _loc2_ = _loc2_.split(" ")[1];
            _loc7_ = "";
            if((_loc6_.returnGem > 0 || _loc6_.participationNum == _loc6_.sendNum) && _loc10_.isMax)
            {
               _loc7_ = "手气最佳";
            }
            _loc3_ = _loc3_ + "<font color=\'" + _loc5_[0] + "\'>" + _loc2_ + " " + _loc10_.name + "领取" + _loc10_.getGem + "点券 " + _loc7_ + "</font><br>";
            _loc12_++;
         }
         _loc3_ = "<textformat leading=\'5\'>" + _loc3_ + "</textformat>";
         text.htmlText = _loc3_;
         createScroll(335,168);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

