package viewers.container.uis
{
   import flash.display.DisplayObjectContainer;
   import models.vo.BuffVO;
   import models.vo.UserVO;
   import modules.utils.buff.BuffIcon;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.component.BossBleedBar;
   
   public class BossBleedContainerMediator extends Mediator
   {
      
      public static const NAME:String = "BossBleedContainerMediator";
      
      private var _bossBars:Vector.<BossBleedBar>;
      
      public function BossBleedContainerMediator(param1:Object = null)
      {
         super("BossBleedContainerMediator",param1);
      }
      
      public function get viewer() : BossBleedContainer
      {
         return viewComponent as BossBleedContainer;
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _bossBars = new Vector.<BossBleedBar>();
      }
      
      override public function onRemove() : void
      {
         viewer.removeChildren();
         viewer.parent.removeChild(viewer);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfGoToTown","nfAddBoss","nfRemoveBoss","NF_PLAYER_HP_CHANGE","nfAddBuff","nfDelBuff"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:UserVO = null;
         var _loc3_:Number = NaN;
         switch(param1.getName())
         {
            case "nfGoToTown":
               facade.removeMediator("BossBleedContainerMediator");
               break;
            case "nfAddBoss":
               addBossBleedBar(param1.getBody() as UserVO);
               break;
            case "nfMissionComplete":
               onMissiionComplete(param1.getBody());
               break;
            case "nfRemoveBoss":
               removeBossBleedBar(param1.getBody() as UserVO);
               break;
            case "NF_PLAYER_HP_CHANGE":
               _loc2_ = param1.getBody().userVo;
               _loc3_ = Number(param1.getBody().value);
               if(_loc2_.boss == 1 && _loc3_ > 0)
               {
                  updateBossBar(_loc2_);
                  if(_loc2_.hp <= 0)
                  {
                     removeBossBleedBar(_loc2_);
                  }
               }
               break;
            case "nfAddBuff":
               addBuff(param1.getBody());
               break;
            case "nfDelBuff":
               delBuff(param1.getBody());
         }
      }
      
      private function addBossBleedBar(param1:UserVO) : void
      {
         if(param1.enabled == false)
         {
            return;
         }
         var _loc2_:BossBleedBar = new BossBleedBar();
         _bossBars.push(_loc2_);
         viewer.addChild(_loc2_);
         _loc2_.setUserVo(param1);
         reBoosBarPostion();
      }
      
      private function removeBossBleedBar(param1:UserVO) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _bossBars.length)
         {
            if(_bossBars[_loc2_].userVo.entitieId == param1.entitieId)
            {
               viewer.removeChild(_bossBars[_loc2_]);
               _bossBars.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         reBoosBarPostion();
      }
      
      private function reBoosBarPostion() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _bossBars.length)
         {
            _bossBars[_loc1_].x = 940 / 2;
            _bossBars[_loc1_].y = 54 + _loc1_ * 60;
            _loc1_++;
         }
      }
      
      public function updateBossBar(param1:UserVO) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _bossBars.length)
         {
            if(_bossBars[_loc2_].userVo.entitieId == param1.entitieId)
            {
               _bossBars[_loc2_].update(param1.hp / param1.hpMax);
            }
            _loc2_++;
         }
      }
      
      private function onMissiionComplete(param1:Object) : void
      {
         removeBossBar();
      }
      
      private function removeBossBar() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _bossBars.length)
         {
            _bossBars[_loc1_].destroy();
            _loc1_++;
         }
         _bossBars.length = 0;
      }
      
      public function addBuff(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc2_:BuffIcon = null;
         var _loc4_:BuffVO = param1.buff;
         var _loc3_:UserVO = param1.user;
         var _loc6_:String = param1.url;
         var _loc5_:int = 16;
         _loc7_ = 0;
         while(_loc7_ < _bossBars.length)
         {
            if(_bossBars[_loc7_].userVo.entitieId == _loc3_.entitieId)
            {
               _loc2_ = new BuffIcon(_loc6_,_loc4_);
               _bossBars[_loc7_].addChild(_loc2_);
               _loc2_.y = _loc5_;
               updateBuffIcon(_bossBars[_loc7_]);
            }
            _loc7_++;
         }
      }
      
      public function getBuffById(param1:Number) : BuffIcon
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:BuffIcon = null;
         _loc4_ = 0;
         while(_loc4_ < _bossBars.length)
         {
            _loc3_ = 0;
            while(_loc3_ < _bossBars[_loc4_].numChildren)
            {
               _loc2_ = _bossBars[_loc4_].getChildAt(_loc3_) as BuffIcon;
               if(_loc2_ && _loc2_.buff.config.id == param1)
               {
                  return _loc2_;
               }
               _loc3_++;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function delBuff(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:BuffIcon = null;
         var _loc4_:BuffVO = param1.buff;
         var _loc3_:UserVO = param1.user;
         if(!_loc3_)
         {
            return;
         }
         _loc6_ = 0;
         while(_loc6_ < _bossBars.length)
         {
            if(_bossBars[_loc6_].userVo.entitieId == _loc3_.entitieId)
            {
               _loc5_ = 0;
               while(_loc5_ < _bossBars[_loc6_].numChildren)
               {
                  _loc2_ = _bossBars[_loc6_].getChildAt(_loc5_) as BuffIcon;
                  if(_loc2_ && _loc2_.buff.id == _loc4_.id)
                  {
                     _loc2_.destroy();
                     break;
                  }
                  _loc5_++;
               }
               updateBuffIcon(_bossBars[_loc6_]);
            }
            _loc6_++;
         }
      }
      
      private function updateBuffIcon(param1:DisplayObjectContainer) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = -95;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            if(param1.getChildAt(_loc2_) is BuffIcon)
            {
               param1.getChildAt(_loc2_).x = _loc3_;
               _loc3_ += 32;
            }
            _loc2_++;
         }
      }
   }
}

