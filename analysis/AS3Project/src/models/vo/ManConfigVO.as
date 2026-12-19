package models.vo
{
   import com.game.net.vo.AssetVO;
   import com.game.utils.VoBasic;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class ManConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var resourcesId:int;
      
      public var resources:Vector.<AssetVO>;
      
      public var attack1:int;
      
      public var attack2:int;
      
      public var attack3:int;
      
      public var attack4:int;
      
      public var attack5:int;
      
      public var jumpAttack:int;
      
      public var runAttack:int;
      
      public var effect1:int;
      
      public var effect2:int;
      
      public var effect3:int;
      
      public var effect4:int;
      
      public var effect5:int;
      
      public var xpSkill:int;
      
      public var viewRange:Array;
      
      public var viewRangePatorl:int;
      
      public var viewRangeSeek:int;
      
      private var _skills:Dictionary = new Dictionary();
      
      private var _awakeSkills:Dictionary = new Dictionary();
      
      public var superArmor:int;
      
      public var aiId:int;
      
      public var protectPoint:int;
      
      public var campId:int;
      
      public var immuneStun:int = 0;
      
      public var friendlyAiId:int;
      
      public var dieHideDelay:Number = 0;
      
      public var wuDiAlpha:int;
      
      public var headBuffIconOffset:Point;
      
      public var bySuckBlood:int = 1;
      
      public function ManConfigVO()
      {
         super();
         resources = new Vector.<AssetVO>();
      }
      
      public function get awakeSkills() : Dictionary
      {
         return _awakeSkills;
      }
      
      public function buildSkills(param1:SkillConfigVO, param2:String) : void
      {
         _skills[param2] = param1;
      }
      
      public function get skills() : Dictionary
      {
         return _skills;
      }
   }
}

