package viewers.entitys.man
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import models.managers.LevelModelManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.NpcConfigVO;
   import modules.ApplicationFacade;
   import org.moon.TipsManager;
   
   public class NpcEntity extends ManEntity
   {
      
      private var assetItem:AssetItem;
      
      private var _npcConfig:NpcConfigVO;
      
      public function NpcEntity()
      {
         super();
      }
      
      public function get npcConfig() : NpcConfigVO
      {
         return _npcConfig;
      }
      
      override public function initialization() : void
      {
         super.initialization();
         _display.mouseEnabled = _display.mouseChildren = true;
         _display.buttonMode = true;
      }
      
      override public function draw() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Boolean = false;
         super.draw();
         _npcConfig = this._manConfigVo as NpcConfigVO;
         if(_npcConfig.visibleAfterDungeonId > 0)
         {
            if(LevelModelManager.getIns().getLevelByID(_npcConfig.visibleAfterDungeonId).passNum <= 0)
            {
               this.enabled(false);
            }
            else
            {
               this.enabled(true);
            }
         }
         else if(_npcConfig.visibleAfterLevel > 0)
         {
            _loc1_ = UserModelManager.getIns().getMaxPlayerLevel();
            if(_loc1_ < _npcConfig.visibleAfterLevel)
            {
               this.enabled(false);
            }
            else
            {
               this.enabled(true);
            }
         }
         else
         {
            this.enabled(true);
         }
         if(_npcConfig.id == 2083)
         {
            _loc2_ = RecordNewManager.getIns().safeNPC.indexOf(String(_npcConfig.id)) >= 0;
            this.enabled(_loc2_);
         }
      }
      
      protected function enabled(param1:Boolean) : void
      {
         _display.visible = param1;
         if(param1)
         {
            _display.addEventListener("click",onClick);
            _display.addEventListener("mouseOver",onClick);
            _display.addEventListener("mouseOut",onClick);
            _display.name = "npc|checkBound";
         }
         else
         {
            _display.removeEventListener("click",onClick);
            _display.removeEventListener("mouseOver",onClick);
            _display.removeEventListener("mouseOut",onClick);
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.type == "mouseOver")
         {
            if(_npcConfig.talk != "-1")
            {
               TipsManager.getIns().showSimple(TipsManager.white(_npcConfig.talk),param1.currentTarget as DisplayObject);
            }
         }
         else if(param1.type == "mouseOut")
         {
            TipsManager.getIns().removeTips();
         }
         else
         {
            Enter();
         }
      }
      
      override public function Enter() : Boolean
      {
         if(_display.visible)
         {
            ApplicationFacade.getInstance().sendNotification("cmdClickNpc",this.userVo.configVo);
            return true;
         }
         return false;
      }
      
      override protected function loadNormal() : void
      {
         getRes();
         super.loadNormal();
      }
      
      override public function destory() : void
      {
         var _loc1_:AssetItem = null;
         if(_display)
         {
            _display.removeEventListener("click",onClick);
            _display.removeEventListener("mouseOver",onClick);
            _display.removeEventListener("mouseOut",onClick);
         }
         if(this._normalUrl)
         {
            _loc1_ = AssetManager.getIns().getAsset(this._normalUrl);
            if(_loc1_)
            {
               _loc1_.destory();
            }
         }
         super.destory();
      }
      
      override public function getType() : String
      {
         return "npc";
      }
      
      override public function get position() : Vector2D
      {
         if(!_position)
         {
            _position = new Vector2D(this.display.x,this.display.y);
         }
         return super.position;
      }
   }
}

