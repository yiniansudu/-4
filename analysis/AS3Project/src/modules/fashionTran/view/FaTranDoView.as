package modules.fashionTran.view
{
   import flash.display.MovieClip;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.module.FashionTransformVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.backPack.model.BackpackModelManager;
   import modules.basic.BasicViewNumPage;
   import modules.fashionTran.model.FaTranManager;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class FaTranDoView extends BasicViewNumPage
   {
      
      private var propMessage:PropMessage;
      
      private var bodyPropMessage:PropMessage;
      
      private var playVo:PlayerInfoVO;
      
      private var itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      private var clickPropBody:PropBody;
      
      private var tabbar:McTabBar = new McTabBar();
      
      private var curItemVo:ItemVo;
      
      public var entityId:String = "";
      
      public var hasFashion:Boolean;
      
      public var hasItem:Boolean;
      
      public var buyIdNum:Object;
      
      public function FaTranDoView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         onePageNum = 25;
         this.moduleName = "fashionTran";
         mainPanel = getMovieClip("do_panel");
         this.addChild(mainPanel);
         propMessage = createPropBodyMessage(486,146,onePageNum,5,5,7);
         playVo = UserModelManager.getIns().getCurretPlayerInfo();
      }
      
      private function removeBodyProp() : void
      {
         if(bodyPropMessage)
         {
            removePropBodyAll(bodyPropMessage);
            bodyPropMessage.removeFromParent(true);
            bodyPropMessage = null;
         }
      }
      
      public function createBodyPropMessage() : void
      {
         var _loc9_:int = 0;
         var _loc5_:PropBody = null;
         var _loc3_:MovieClip = null;
         var _loc7_:ItemVo = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc6_:* = 0;
         var _loc10_:FashionTransformVo = FaTranManager.getIns().doVo;
         var _loc8_:int = int(_loc10_.itemIds.length);
         hasFashion = hasItem = false;
         removeBodyProp();
         bodyPropMessage = createPropBodyMessage(0,0,_loc8_,0,0,0);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc5_ = bodyPropMessage.propBodys[_loc9_];
            _loc3_ = getMovieClip("icon");
            _loc7_ = new ItemVo();
            _loc3_.visible = false;
            _loc7_.id = _loc10_.itemIds[_loc9_];
            _loc5_.addPropByItemVo(_loc7_);
            if(_loc9_ != _loc8_ - 1)
            {
               _loc2_ = int(_loc10_.itemIds[_loc9_]);
               _loc4_ = int(_loc10_.nums[_loc9_]);
               _loc1_ = 0;
               if(ItemVoManager.getIns().getPropItemType(_loc2_) == "fashion")
               {
                  _loc7_ = playVo.fashionsBag.hasItemById(_loc2_);
                  if(_loc7_)
                  {
                     _loc1_ = _loc7_.count == 0 ? 1 : _loc7_.count;
                     hasFashion = true;
                  }
                  else
                  {
                     _loc1_ = 0;
                  }
               }
               else
               {
                  _loc1_ = playVo.itemsBag.getItemNumById(_loc2_);
               }
               _loc6_ = 16711680;
               if(_loc1_ >= _loc4_)
               {
                  _loc6_ = 16777215;
                  if(_loc9_ != 0)
                  {
                     hasItem = true;
                  }
               }
               _loc5_.addFenShu(_loc1_ + "/" + _loc4_,_loc6_);
            }
            if(_loc9_ == 0)
            {
               _loc5_.x = 282;
               _loc5_.y = 134;
               _loc3_.gotoAndStop(1);
            }
            else if(_loc9_ == _loc8_ - 1)
            {
               _loc5_.x = 283;
               _loc5_.y = 360;
               _loc3_.gotoAndStop(3);
            }
            else
            {
               _loc5_.y = 217;
               _loc3_.gotoAndStop(2);
               buyIdNum = null;
               if(_loc8_ == 3)
               {
                  _loc5_.x = 282;
                  buyIdNum = {
                     "id":_loc5_.prop.ID,
                     "num":_loc4_
                  };
               }
               else if(_loc8_ == 4)
               {
                  _loc5_.x = 204 + (_loc9_ - 1) * 155;
               }
               else if(_loc8_ == 5)
               {
                  _loc5_.x = 204 + (_loc9_ - 1) * 78;
               }
            }
            _loc5_.setIcon(_loc3_,3,19);
            _loc9_++;
         }
         addPropBodyEvent(bodyPropMessage);
         if(hasFashion == true)
         {
            tipType = "backpack";
            _loc7_ = playVo.fashionsBag.hasItemByEntityId(entityId);
            if(_loc7_)
            {
               bodyPropMessage.propBodys[0].prop.itemVo.time = _loc7_.time;
               bodyPropMessage.propBodys[_loc8_ - 1].prop.itemVo.time = _loc7_.time;
               bodyPropMessage.propBodys[0].prop.itemVo.startTime = _loc7_.startTime;
               bodyPropMessage.propBodys[_loc8_ - 1].prop.itemVo.startTime = _loc7_.startTime;
            }
         }
      }
      
      override protected function render() : void
      {
         tabbar = getMcTabBar(["btn_1","btn_2"],mainPanel);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar.tabbarIndex == 0)
         {
            itemVos = playVo.fashionsBag.itemVos.concat();
         }
         else
         {
            itemVos = playVo.itemsBag.itemVos.concat();
         }
         createNumPageBar(itemVos.length,630,481);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc9_:int = 0;
         var _loc2_:PropBody = null;
         var _loc8_:Boolean = false;
         var _loc6_:int = 0;
         var _loc7_:FashionTransformVo = null;
         var _loc3_:FashionTransformVo = null;
         var _loc5_:Vector.<ItemVo> = BackpackModelManager.getIns().getCurrentPageVector(itemVos,onePageNum,param1);
         var _loc4_:Vector.<FashionTransformVo> = FaTranManager.getIns().getSameRoleVos();
         removePropBodyAll(propMessage);
         _loc9_ = 0;
         while(_loc9_ < _loc5_.length)
         {
            _loc2_ = propMessage.propBodys[_loc9_];
            _loc2_.addPropByItemVo(_loc5_[_loc9_]);
            if(tabbar.tabbarIndex == 0)
            {
               _loc8_ = true;
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc7_ = _loc4_[_loc6_];
                  _loc3_ = FaTranManager.getIns().doVo;
                  if(_loc7_.fashionList == _loc3_.fashionList && _loc7_.originalFashionId == _loc2_.prop.ID)
                  {
                     _loc8_ = false;
                  }
                  _loc6_++;
               }
               if(_loc8_)
               {
                  imageIsGray(_loc2_.prop,true);
               }
            }
            _loc9_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc5_:FashionTransformVo = null;
         var _loc4_:String = null;
         super.onMousePropHandler(param1);
         var _loc3_:PropBody = param1.currentTarget as PropBody;
         if(_loc3_.parent == propMessage)
         {
            if(_loc3_.prop && param1.type == "click")
            {
               if(_loc3_.prop.fashionVo != null)
               {
                  _loc2_ = _loc3_.prop.ID;
                  _loc5_ = FaTranManager.getIns().getVoById(_loc2_);
                  if(_loc5_ && _loc5_.fashionList == FaTranManager.getIns().doVo.fashionList)
                  {
                     FaTranManager.getIns().doVo = _loc5_;
                     entityId = _loc3_.prop.itemVo.entityId;
                     createBodyPropMessage();
                  }
                  else
                  {
                     CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(113));
                  }
               }
            }
         }
         else if(_loc3_.prop)
         {
            if(param1.type == "mouseOver")
            {
               _loc4_ = "backpack";
               if(bodyPropMessage.propBodys[0].prop == null)
               {
                  _loc4_ = "mall";
               }
               TipsManager.getIns().ShowPropTips(_loc3_.prop,_loc3_,_loc4_);
            }
            else if(_loc3_ == bodyPropMessage.propBodys[0])
            {
               open();
               TipsManager.getIns().removeTips();
            }
         }
      }
      
      public function open() : void
      {
         createBodyPropMessage();
         bodyPropMessage.propBodys[0].removeProp();
         bodyPropMessage.propBodys[0].icon.visible = true;
         hasFashion = false;
      }
      
      public function updateAll() : void
      {
         tabbar.tabbarIndex = 1;
         tabbar.tabbarIndex = 0;
         open();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

