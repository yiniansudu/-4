package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.managers.BattleModelManager;
   import modules.ApplicationFacade;
   import viewers.component.Cartoon;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.man.RoleEntity;
   
   public class MinghaiBattleMap extends BattleMap
   {
      
      private var cartoon:Bitmap;
      
      private var ca2:Class;
      
      private var _top:TopLayerMediator;
      
      private var _first:Boolean;
      
      private var _daojishi:MovieClip;
      
      private var _nowTime:Number = 0;
      
      private var _toTalTime:Number = 60000;
      
      private var _isKillBySelf:Boolean;
      
      private var next:Boolean;
      
      public function MinghaiBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:Class = null;
         super.onMapComplete(param1);
         var _loc4_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         this.showCartoon = BattleModelManager.getCartoonShow(this._levInfo.id);
         if(showCartoon)
         {
            _loc2_ = _ass.getClass(_loc4_,"c1");
            ca2 = _ass.getClass(_loc4_,"c2");
            new Cartoon(null,[new _loc2_()],true,pausep,resumep1);
         }
         else
         {
            resumep1();
         }
         var _loc3_:Class = _ass.getClass(_loc4_,"daojishi");
         _daojishi = new _loc3_();
         _daojishi.x = 940 / 2;
         _daojishi.y = 100;
         tipsprite.addChild(_daojishi);
      }
      
      private function pausep() : void
      {
         pause();
         GameFrame.getCurrentFrame().pause();
      }
      
      private function resumep1() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
         if(_first == false)
         {
            _first = true;
            GameFrame.juggler.delayCall(toDie,_toTalTime);
         }
      }
      
      private function resumep() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         cartoon.bitmapData.dispose();
         cartoon.parent.removeChild(cartoon);
         resume();
         if(GameData.stage)
         {
            GameData.stage.removeEventListener("click",onClick);
         }
         if(_first == false)
         {
            _first = true;
            GameFrame.juggler.delayCall(toDie,_toTalTime);
         }
      }
      
      private function toDie() : void
      {
         var _loc1_:RoleEntity = BattleModelManager.getIns().getPlayerByEntityChar(3117) as RoleEntity;
         if(_loc1_)
         {
            _loc1_.goToDie();
            _loc1_.isKillBySelf = false;
            _isKillBySelf = true;
            ApplicationFacade.getInstance().sendNotification("cmdEntityDead",_loc1_,"_isKillBySelf");
            goInNextScreen();
         }
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         _nowTime += param1;
         if(_daojishi && _nowTime <= _toTalTime)
         {
            _daojishi.mcmask.scaleX = _nowTime / _toTalTime;
            _daojishi.mcbar.x = -140 + 300 * _daojishi.mcmask.scaleX;
         }
      }
      
      override public function goInNextScreen() : void
      {
         if(!next)
         {
            next = true;
            this.showCartoon = BattleModelManager.getCartoonShow(this._levInfo.id);
            if(showCartoon && ca2)
            {
               new Cartoon(null,[new ca2()],true,pausep,resumep);
            }
         }
         if(_isKillBySelf == false)
         {
            super.goInNextScreen();
            return;
         }
         creteExitGateway();
         _isComplete = true;
         ApplicationFacade.getInstance().sendNotification("nfAllMonsterDie");
         ApplicationFacade.getInstance().sendNotification("cmdSlowPlay");
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(_daojishi)
         {
            _daojishi = null;
         }
      }
   }
}

