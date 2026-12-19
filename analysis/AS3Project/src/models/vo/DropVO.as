package models.vo
{
   import com.game.utils.VoBasic;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   
   public class DropVO extends VoBasic
   {
      
      public var id:Number;
      
      public var num:Number;
      
      public var charId:int;
      
      public var itemvo:ItemVo;
      
      public var soulItemvo:ItemVo;
      
      public var name:String;
      
      public var isAutoPickup:Boolean;
      
      public function DropVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
      }
      
      public function getIsExp() : Boolean
      {
         return id == 1;
      }
      
      public function getIsFu() : Boolean
      {
         return id == 10;
      }
      
      public function getIsXP() : Boolean
      {
         return id == 3;
      }
      
      public function getIsAddSpeed() : Boolean
      {
         return id == 143400004;
      }
      
      public function getIsReFatigue() : Boolean
      {
         return id == 143400003;
      }
      
      public function getIsSpirit() : Boolean
      {
         return id == 900000001;
      }
      
      public function getIsItem() : Boolean
      {
         var _loc1_:String = id.toString();
         if(_loc1_.indexOf("69") == 0)
         {
            return false;
         }
         return id > 10 && id != 900000001 && itemvo == null && soulItemvo == null;
      }
      
      public function getIsEquip() : Boolean
      {
         var _loc1_:String = id.toString();
         if(_loc1_.indexOf("69") == 0)
         {
            return false;
         }
         return itemvo != null;
      }
      
      public function getIsSoul() : Boolean
      {
         var _loc1_:String = id.toString();
         if(_loc1_.indexOf("69") == 0)
         {
            return false;
         }
         return soulItemvo != null && id > 10 && (_loc1_.indexOf("71") == 0 || _loc1_.indexOf("72") == 0 || _loc1_.indexOf("73") == 0);
      }
      
      public function getIsFeather() : Boolean
      {
         var _loc1_:String = id.toString();
         if(_loc1_.indexOf("69") == 0)
         {
            return true;
         }
         return false;
      }
      
      public function clone() : DropVO
      {
         var _loc1_:DropVO = new DropVO();
         _loc1_.id = this.id;
         _loc1_.num = this.num;
         _loc1_.itemvo = this.itemvo;
         _loc1_.name = this.name;
         _loc1_.soulItemvo = this.soulItemvo;
         return _loc1_;
      }
      
      public function getIsLuX() : Boolean
      {
         if(id == 100000002 || id == 100000001)
         {
            return true;
         }
         return false;
      }
      
      public function getIsShou() : Boolean
      {
         return false;
      }
      
      public function toString() : String
      {
         var _loc1_:String = id + "" + num + "" + name;
         if(itemvo)
         {
            _loc1_ += itemvo.id;
         }
         return _loc1_;
      }
      
      public function getIsAddSkill() : Boolean
      {
         var _loc1_:PropVo = ItemVoManager.getIns().getPropVoById(this.id);
         if(_loc1_ && _loc1_.propType == 81)
         {
            return true;
         }
         return false;
      }
   }
}

