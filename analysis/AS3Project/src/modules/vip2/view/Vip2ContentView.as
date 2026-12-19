package modules.vip2.view
{
   import com.game.net.AssetsURL;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.managers.EveryWeekManager;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.module.VIPIconVo;
   import models.vo.module.VIPVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropMessage;
   import org.moon.ScrollBar;
   
   public class Vip2ContentView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      protected var txtNext:TextField;
      
      protected var vipVo:VIPVo;
      
      protected var propMessage:PropMessage;
      
      private var scrollBar:ScrollBar;
      
      private var container:Sprite;
      
      private var vipIcon:MovieClip;
      
      private var ylqIcon:MovieClip;
      
      public var isDaily:Boolean = false;
      
      public function Vip2ContentView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         mainPanel = addMovieClip("vip2ContentPanel");
         propMessage = this.createPropBodyMessage(395,424,5,5,1,1);
         container = new Sprite();
         container.graphics.drawRect(0,0,390,223);
         container.graphics.beginFill(0,0);
         this.addChild(container);
         scrollBar = CreateComponent.createScroll(container,750,190,390,223);
         this.addChild(scrollBar);
         txtCurr = this.createTextField(525,158,90,27,"center",20,16776960,true,5450240);
         txtNext = this.createTextField(286,71,310,27,"center",20,16776960,true,5450240);
         vipIcon = this.getMc("vipIcon");
         ylqIcon = this.getMc("ylqIcon");
         basHelp = new BasicHelp(mainPanel);
         basHelp.tip.addDisplayEvent(vipIcon.name,481);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = int(param1) + 1;
         _loc2_ = _loc2_ < 1 ? 1 : _loc2_;
         vipVo = VipModelManager.getIns().vipVos[_loc2_];
         txtCurr.text = "VIP" + vipVo.id + "特权";
         showProp(vipVo);
         showIcon();
         updateRewardBtn();
      }
      
      private function showIcon() : void
      {
         var _loc5_:int = 0;
         var _loc3_:VIPIconVo = null;
         var _loc1_:IconLoad = null;
         var _loc4_:String = null;
         container.removeChildren();
         var _loc2_:Array = vipVo.vipIcon.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = VipModelManager.getIns().getVIPIconVoById(int(_loc2_[_loc5_]));
            _loc1_ = new IconLoad();
            _loc4_ = AssetsURL.getVipUrl(_loc3_.resourcesId);
            _loc1_.load(_loc4_,0,0,_loc4_);
            container.addChild(_loc1_);
            _loc1_.x = 5 + int(_loc5_ % 3) * 126;
            _loc1_.y = 5 + int(_loc5_ / 3) * 73;
            _loc5_++;
         }
      }
      
      public function showProp(param1:VIPVo) : void
      {
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc8_:int = 0;
         var _loc5_:ItemVo = null;
         removeProp();
         var _loc4_:RewardVo = ItemVoManager.getIns().getRewardById(param1.rewardId);
         var _loc2_:Array = _loc4_.itemIds;
         var _loc3_:Array = _loc4_.nums;
         _loc7_ = 0;
         while(_loc7_ < VipModelManager.getIns().vipGiftList.length)
         {
            _loc6_ = VipModelManager.getIns().vipGiftList[_loc7_];
            if(_loc6_.vipLevel == param1.id)
            {
               _loc2_ = param1.vipDayItem.split(";");
               _loc3_ = param1.vipDayItemNum.split(";");
            }
            _loc7_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc5_ = new ItemVo();
            _loc5_.id = _loc2_[_loc8_];
            _loc5_.count = _loc3_[_loc8_];
            if(ItemVoManager.getIns().getPropItemType(_loc5_.id) == "item")
            {
               propMessage.propBodys[_loc8_].addPropByItemVo(_loc5_);
            }
            else
            {
               propMessage.propBodys[_loc8_].addProp(new Prop(_loc5_.id));
            }
            propMessage.propBodys[_loc8_].visible = true;
            _loc8_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function removeProp() : void
      {
         var _loc2_:int = 0;
         removePropBodyAll(propMessage);
         var _loc1_:int = int(propMessage.propBodys.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            propMessage.propBodys[_loc2_].visible = false;
            _loc2_++;
         }
      }
      
      public function update() : void
      {
         updateRewardBtn();
         showProp(vipVo);
      }
      
      public function updateRewardBtn() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         txtNext.text = "";
         this.hide("ylqIcon");
         this.show("btn_get");
         this.isDaily = false;
         ylqIcon.gotoAndStop(1);
         vipIcon.gotoAndStop(1);
         _loc5_ = 0;
         while(_loc5_ < VipModelManager.getIns().vipGiftList.length)
         {
            _loc1_ = VipModelManager.getIns().vipGiftList[_loc5_];
            if(_loc1_.vipLevel == vipVo.id)
            {
               this.show("ylqIcon");
               this.hide("btn_get");
               vipIcon.gotoAndStop(2);
               if(vipVo.id == VipModelManager.getIns().vipVo.id)
               {
                  if(EveryWeekManager.getIns().vipDailyReward)
                  {
                     ylqIcon.gotoAndStop(1);
                  }
                  else
                  {
                     this.show("btn_get");
                     this.hide("ylqIcon");
                     this.isDaily = true;
                  }
               }
               else
               {
                  ylqIcon.gotoAndStop(2);
               }
               break;
            }
            _loc5_++;
         }
         var _loc4_:Boolean = false;
         if(VipModelManager.getIns().nextRemain > 0)
         {
            _loc2_ = vipVo.id;
            if(VipModelManager.getIns().vipLevel < _loc2_)
            {
               txtNext.text = "再提升" + VipModelManager.getIns().getNextRemainByLevel(_loc2_) + "点VIP经验，可达到VIP" + _loc2_;
            }
            else
            {
               txtNext.text = "再提升" + VipModelManager.getIns().nextRemain + "点VIP经验，可达到VIP" + (int(VipModelManager.getIns().vipLevel + 1));
            }
            if(vipVo.id > VipModelManager.getIns().vipVo.id)
            {
               _loc4_ = true;
            }
         }
         else
         {
            txtNext.text = "VIP等级已达上限";
         }
         var _loc3_:SimpleButton = mainPanel["btn_get"];
         this.buttonIsGray(_loc3_,_loc4_);
         basHelp.tip.updateTip(vipIcon.name,"",480 + vipIcon.currentFrame);
      }
      
      public function get param() : Object
      {
         return {
            "vip":vipVo.id,
            "type":2
         };
      }
   }
}

