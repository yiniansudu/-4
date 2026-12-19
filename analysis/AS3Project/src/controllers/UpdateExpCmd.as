package controllers
{
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import models.vo.EXPVo;
   import models.vo.module.ItemVoManager;
   import modules.pet.model.PetModelManager;
   import org.moon.sun.McProgressBar;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UpdateExpCmd extends UICommnd
   {
      
      private var expObj:Object;
      
      private var nextLevExp:Number = -1;
      
      private var timer:Timer;
      
      private var levelObj:Object;
      
      private var progress:McProgressBar;
      
      private var type:String;
      
      private var maskSprite:Sprite;
      
      public function UpdateExpCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_UPDATE_EXP";
         type = param1.getType();
         var _loc2_:Object = param1.getBody();
         progress = _loc2_.progress;
         levelObj = {
            "level":0,
            "upgrade":false,
            "pro":0
         };
         expObj = getExpObj(_loc2_.level,_loc2_.exp);
         if(_loc2_.level != _loc2_.currentLevel)
         {
            levelObj.upgrade = true;
         }
         else
         {
            levelObj.upgrade = false;
         }
         levelObj.level = _loc2_.currentLevel;
         levelObj.pro = progress.value;
         progress.value = expObj.value;
         _loc2_.text = expObj.fen;
         playExp();
      }
      
      private function getExpObj(param1:int, param2:int) : Object
      {
         var _loc4_:Object = null;
         var _loc3_:EXPVo = null;
         if(type == "1")
         {
            _loc3_ = ItemVoManager.getIns().getExpVoByLevel(param1);
         }
         if(type == "2")
         {
            _loc3_ = ItemVoManager.getIns().getHorseExpVoByLevel(param1);
         }
         if(type == "3")
         {
            _loc3_ = PetModelManager.getIns().getPetExpById(param1);
         }
         if(_loc3_)
         {
            _loc4_ = {
               "value":param2 / _loc3_.upgradeEXP,
               "fen":param2 + "/" + _loc3_.upgradeEXP
            };
         }
         else
         {
            _loc4_ = {
               "value":1,
               "fen":param2 + "/" + param2
            };
         }
         _loc4_.level = _loc3_.id;
         return _loc4_;
      }
      
      private function playExp() : void
      {
         removeTime();
         progress.value = levelObj.pro;
         nextLevExp = -1;
         timer = new Timer(50);
         timer.addEventListener("timer",onTimer);
         timer.start();
         addMask();
      }
      
      private function removeTime() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onTimer);
            timer = null;
         }
         removeMask();
      }
      
      private function onTimer(param1:TimerEvent = null) : void
      {
         if(nextLevExp == -1)
         {
            progress.value += 0.1;
            if(levelObj.upgrade == false)
            {
               if(progress.value >= expObj.value)
               {
                  progress.value = expObj.value;
                  removeTime();
               }
            }
         }
         if(progress.value >= 1 && nextLevExp == -1)
         {
            nextLevExp = 0;
            progress.value = 0;
         }
         if(nextLevExp >= 0)
         {
            nextLevExp += expObj.value / 10;
            progress.value = nextLevExp;
            if(nextLevExp >= expObj.value)
            {
               progress.value = expObj.value;
               removeTime();
            }
         }
      }
      
      private function addMask() : void
      {
         removeMask();
         maskSprite = new Sprite();
         maskSprite.graphics.beginFill(0,0);
         maskSprite.graphics.drawRect(0,0,1000,1000);
         getTopLayer().addChild(maskSprite);
      }
      
      private function removeMask() : void
      {
         if(maskSprite)
         {
            getTopLayer().removeChild(maskSprite);
            maskSprite = null;
         }
      }
   }
}

