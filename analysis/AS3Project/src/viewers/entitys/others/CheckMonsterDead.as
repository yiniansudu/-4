package viewers.entitys.others
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.animation.Tween;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import models.managers.BattleModelManager;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   
   public class CheckMonsterDead implements IAnimatable
   {
      
      private var objvo:ObjectVO;
      
      private var mids:Array;
      
      private var mdead:Array;
      
      private var checks:Array;
      
      private var _time:Number = 0;
      
      public function CheckMonsterDead(param1:ObjectVO)
      {
         super();
         this.objvo = param1;
         if(this.objvo.properties.mids)
         {
            this.mdead = [];
            this.checks = [];
            this.mids = this.objvo.properties.mids.split(";");
            GameFrame.juggler.add(this);
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         this._time += param1;
         if(this._time >= 500)
         {
            this._time -= 500;
            this.checkMids();
         }
      }
      
      private function checkMids() : void
      {
         var _loc1_:Entity = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.mids.length)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mids[_loc2_]);
            if(_loc1_)
            {
               if(this.checks.indexOf(_loc1_) == -1)
               {
                  this.checks.push(_loc1_);
               }
            }
            _loc2_++;
         }
         _loc3_ = 0;
         while(_loc3_ < checks.length)
         {
            _loc1_ = checks[_loc3_];
            if(_loc1_.isDie || _loc1_.deleted)
            {
               if(this.mdead.indexOf(this.mids[_loc2_]) == -1)
               {
                  this.mdead.push(this.mids[_loc2_]);
               }
            }
            _loc3_++;
         }
         if(this.mdead.length == this.mids.length)
         {
            GameFrame.juggler.remove(this);
            if(this.objvo.properties.visibleLayers)
            {
               showLayers(this.objvo.properties.visibleLayers.split(";"),this.objvo.properties.showDuration);
            }
         }
      }
      
      private function showLayers(param1:Array, param2:Number) : void
      {
         var _loc5_:int = 0;
         var _loc4_:TMXLayer = null;
         var _loc3_:Tween = null;
         param2 ||= 1000;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = this.getBgByName(param1[_loc5_]);
            if(_loc4_)
            {
               _loc4_.visible = true;
               _loc4_.alpha = 0;
               _loc3_ = new Tween(_loc4_,param2);
               _loc3_.animate("alpha",1);
               GameFrame.juggler.add(_loc3_);
            }
            _loc5_++;
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         if(!_loc3_.layers)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.layers.length)
         {
            _loc2_ = _loc3_.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function destroy() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
      }
   }
}

