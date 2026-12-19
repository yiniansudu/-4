package modules.maze.view
{
   import com.greensock.TweenLite;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import modules.basic.BasicView;
   import modules.maze.model.MazeModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class EndShow extends BasicView
   {
      
      public static const TIMEOVER:String = "TIMEOVER";
      
      public static const REMOVEMAIN:String = "REMOVEMAIN";
      
      private var content:TextField;
      
      private var clearTime:Number;
      
      private var maskSprite:Sprite;
      
      private var itemId:int;
      
      private var btnCancel:SimpleButton;
      
      public function EndShow()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "maze";
         content = CreateComponent.createTextField(80,150,440,27,"center",20,16776960);
         maskSprite = CreateComponent.createRect(620,345,1);
         this.addChild(maskSprite);
         this.addChild(content);
         btnCancel = this.getSimpleButton("warn_button_cancel");
         btnCancel.addEventListener("click",onClick);
         btnCancel.x = 253;
         btnCancel.y = 190;
         this.addChild(btnCancel);
      }
      
      public function setItemId(param1:int, param2:int = 2000) : void
      {
         itemId = param1;
         var _loc3_:int = MazeModelManager.getIns().currentVo.cds[0] * 60;
         if(param1 > 0)
         {
            CreateComponent.createAutoWarnBar("恭喜获得迷宫宝箱");
            imageIsGray(this,false);
            if(this.contains(btnCancel))
            {
               this.removeChild(btnCancel);
            }
         }
         else
         {
            this.alpha = 0;
            this.addChild(btnCancel);
            if(param2 > 0)
            {
               _loc3_ = param2;
               CreateComponent.createAutoWarnBar("邪恶缠身，稍作休息，才能继续寻宝");
            }
         }
         this.alpha = 0;
         clearTime = setTimeout(delayHandler,_loc3_);
      }
      
      private function delayHandler() : void
      {
         if(this.parent)
         {
            if(itemId > 0)
            {
               this.newDispatchEvent("REMOVEMAIN");
            }
            else
            {
               MazeModelManager.getIns().updateHandler2 = updateTime;
               updateTime(MazeModelManager.getIns().remainTime);
               TweenLite.to(this,1,{"autoAlpha":1});
            }
         }
      }
      
      private function updateTime(param1:*) : void
      {
         var _loc2_:String = DateModelManager.getIns().getTimeFormatByNum(param1,":",2);
         content.text = _loc2_;
         if(param1 == 0)
         {
            this.newDispatchEvent("TIMEOVER");
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var self:* = this;
         this.againSure(0,Unify.tip(242,CommonConfig.cancelMazeCD)).backFunction = function():void
         {
            var proxy:RequestProxy = new RequestProxy();
            proxy.sendMessage("scene.playerSecondHandler.cancelTreasuresCd",function():void
            {
               clearTimeout(clearTime);
               MazeModelManager.getIns().remainTime = 1;
               UserModelManager.getIns().addSpirit(-CommonConfig.cancelMazeCD);
            });
         };
      }
      
      override public function dispose() : void
      {
         clearTimeout(clearTime);
         MazeModelManager.getIns().updateHandler2 = null;
         content = null;
      }
   }
}

