package models.vo.players
{
   import com.game.utils.VoBasic;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class ItemVo extends VoBasic
   {
      
      public var id:int;
      
      public var count:int;
      
      public var itemType:String;
      
      public var key:String;
      
      public var hpMax:String;
      
      public var mpMax:String;
      
      public var atk:String;
      
      public var phyDef:String;
      
      public var magRes:String;
      
      public var reduceMagDef:String;
      
      public var hit:String;
      
      public var dodge:String;
      
      public var critical:String;
      
      public var toughness:String;
      
      public var lucky:String;
      
      public var guardian:String;
      
      public var reHP:String;
      
      public var reMP:String;
      
      public var suckBlood:String;
      
      public var backLash:String;
      
      public var growthRate:Number;
      
      public var fiveElements:String = "";
      
      public var entityId:String;
      
      public var buyTime:String;
      
      public var level:Number = 0;
      
      public var intensifyExp:Number = 0;
      
      public var titles:Array;
      
      public var xMove:String;
      
      public var fatigueMax:String;
      
      public var reFatigue:String;
      
      public var soar:String;
      
      public var sprint:String;
      
      public var time:Number = 0;
      
      public var startTime:Number = 0;
      
      public var status:Number = 0;
      
      public var face:int = 0;
      
      public var inlayInfo:Array = [];
      
      public var yiPanInfo:Array = [];
      
      public var featherInfo:Array = [];
      
      public var pos:int;

      public var bagOrder:int = -1;
      
      public var soulBeads:Object;
      
      public var soulBeadAttr:Object;
      
      public var data:Object;
      
      public var attrs:Array = [];
      
      public var isNew:Boolean = false;
      
      public var exp:Number = 0;
      
      public var atkpoint:Number = 0;
      
      public var orgData:Object = {};
      
      public function ItemVo(param1:int = 1, param2:int = 1)
      {
         super();
         this.id = param1;
         this.count = param2;
      }
      
      public function get clone() : ItemVo
      {
         var _loc1_:ItemVo = new ItemVo(id,count);
         _loc1_.buildFromObject(this.cloneToObject());
         _loc1_.orgData = this.orgData;
         return _loc1_;
      }
      
      public function get fiveElementNames() : String
      {
         var _loc5_:int = 0;
         var _loc1_:String = "";
         var _loc2_:Array = new Array("","金","木","水","火","土");
         var _loc4_:Array = fiveElements.split(",");
         _loc4_.sort(16);
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_.push(_loc2_[_loc4_[_loc5_]]);
            _loc5_++;
         }
         return _loc3_.join(",");
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(param1.hasOwnProperty("bagOrder"))
         {
            this.bagOrder = int(param1.bagOrder);
         }
         this.orgData = param1;
         if(param1.hpMax)
         {
            this.hpMax = this.round(param1.hpMax).toString();
         }
         if(param1.mpMax)
         {
            this.mpMax = this.round(param1.mpMax).toString();
         }
         if(param1.atk)
         {
            this.atk = this.round(param1.atk).toString();
         }
         if(param1.phyDef)
         {
            this.phyDef = this.round(param1.phyDef).toString();
         }
         if(param1.lucky)
         {
            this.lucky = this.round(param1.lucky).toString();
         }
         if(param1.guardian)
         {
            this.guardian = this.round(param1.guardian).toString();
         }
         if(param1.reHP)
         {
            this.reHP = this.round(param1.reHP).toString();
         }
         if(param1.reMP)
         {
            this.reMP = this.round(param1.reMP).toString();
         }
         if(param1.suckBlood)
         {
            this.suckBlood = this.round(param1.suckBlood).toString();
         }
         if(param1.backLash)
         {
            this.backLash = this.round(param1.backLash).toString();
         }
         if(param1.xMove)
         {
            this.xMove = this.round(param1.xMove).toString();
         }
         if(param1.fatigueMax)
         {
            this.fatigueMax = this.round(param1.fatigueMax).toString();
         }
         if(param1.reFatigue)
         {
            this.reFatigue = this.round(param1.reFatigue).toString();
         }
         if(param1.sprint)
         {
            this.sprint = this.round(param1.sprint).toString();
         }
         if(param1.critical)
         {
            this.critical = param1.critical.toString();
         }
         if(param1.magRes)
         {
            this.magRes = param1.magRes.toString();
         }
         if(param1.dodge)
         {
            this.dodge = param1.dodge.toString();
         }
         if(param1.reduceMagDef)
         {
            this.reduceMagDef = param1.reduceMagDef.toString();
         }
         if(param1.hit)
         {
            this.hit = param1.hit.toString();
         }
         if(param1.toughness)
         {
            this.toughness = param1.toughness.toString();
         }
         var _loc2_:Date = new Date();
         startTime = _loc2_.getTime();
      }
      
      public function round(param1:Number) : int
      {
         return Unify.roundFdInt(param1);
      }
      
      public function get resourceId() : int
      {
         var _loc1_:int = -1;
         if(face > 0)
         {
            _loc1_ = ItemVoManager.getIns().getWingFacadeVoById(face).resourceId;
         }
         return _loc1_;
      }
      
      public function setItemIdNum(param1:int, param2:int = 1) : void
      {
         this.id = param1;
         this.count = param2;
      }
      
      public function get fashionHasTime() : Boolean
      {
         return time == -1 || time > 0;
      }
      
      public function get isCanRefine() : Boolean
      {
         if(this.inlayInfo.length > 0)
         {
            Unify.alert(373);
            return false;
         }
         if(this.yiPanInfo.length > 0)
         {
            Unify.alert(374);
            return false;
         }
         return true;
      }
   }
}

