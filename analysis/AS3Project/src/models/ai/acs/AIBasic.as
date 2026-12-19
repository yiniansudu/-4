package models.ai.acs
{
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import viewers.entitys.man.ManEntity;
   
   public class AIBasic implements IAnimatable
   {
      
      private static var _ID:int = 0;
      
      protected var target:ManEntity;
      
      protected var _nowTime:Number = 0;
      
      protected var _totalTime:Number = 0;
      
      protected var _deleted:Boolean;
      
      private var _name:int;
      
      public var parentNode:INode;
      
      private var _isPause:Boolean;
      
      public function AIBasic(param1:ManEntity)
      {
         super();
         this.target = param1;
         _name = ++_ID;
         _nowTime = 0;
         init();
      }
      
      public function get isPause() : Boolean
      {
         return _isPause;
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      public function get name() : int
      {
         return _name;
      }
      
      protected function init() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.add(this);
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
      }
      
      public function destroy() : void
      {
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         target.stopAI(this);
      }
      
      public function destroyByStop() : void
      {
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         GameFrame.juggler.remove(this);
         target.stopAI(this,true);
      }
      
      public function clear() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
      }
      
      public function pause() : void
      {
         _isPause = true;
         if(_deleted == false)
         {
            GameFrame.juggler.remove(this);
         }
      }
      
      public function start() : void
      {
         if(_deleted == false)
         {
            if(GameFrame.juggler)
            {
               GameFrame.juggler.add(this);
            }
         }
      }
   }
}

