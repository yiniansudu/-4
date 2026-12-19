package models.vo
{
   import com.game.net.AssetsURL;
   import com.game.utils.VoBasic;
   
   public class ResourceVO extends VoBasic
   {
      
      public var resourcesId:int;
      
      public var resourceType:int;
      
      public var battle:String;
      
      public var battle2:String;
      
      public var normal:String;
      
      public var normal1:String;
      
      public var sound:String;
      
      public var frame:int;
      
      public var icon1:String;
      
      public var icon2:String;
      
      public var icon50:String;
      
      private var _battle2:Object;
      
      public var wingChangeByRole:int;
      
      public var jsonCfgs:String;
      
      public var isItem:Boolean;
      
      public var fashionUrl:String;
      
      public var fashionShareUrl:String;
      
      public var effectDirectionFlip:int;
      
      public function ResourceVO()
      {
         super();
      }
      
      public function getManNormalURL() : String
      {
         return AssetsURL.getAssetsUrl("man/" + normal);
      }
      
      public function getManNormal1URL() : String
      {
         return AssetsURL.getAssetsUrl("man/" + normal1);
      }
      
      public function getManBattleURLS() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(AssetsURL.getAssetsUrl("man/" + normal));
         return _loc1_;
      }
      
      public function getSkillNormalURL() : String
      {
         return AssetsURL.getAssetsUrl("skill/" + normal);
      }
      
      public function getManBattleURL() : String
      {
         return AssetsURL.getAssetsUrl("man/" + battle);
      }
      
      public function getEquipEffectURL() : String
      {
         var _loc1_:String = AssetsURL.getAssetsUrl(battle);
         if(_loc1_.indexOf("equip_effects") < 0)
         {
            return null;
         }
         return _loc1_;
      }
      
      public function getManBattle2URL() : Object
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(this.battle2 && this.battle2 != "")
         {
            if(!this._battle2)
            {
               this._battle2 = [];
               _loc1_ = this.battle2.split(";");
               _loc2_ = 0;
               while(_loc2_ < _loc1_.length)
               {
                  if(_loc1_[_loc2_] != "")
                  {
                     this._battle2.push(AssetsURL.getAssetsUrl("man/" + _loc1_[_loc2_] + ""));
                  }
                  _loc2_++;
               }
            }
         }
         return this._battle2;
      }
      
      public function getSkillBattle2URL() : Object
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(this.battle2 && this.battle2 != "")
         {
            if(!this._battle2)
            {
               this._battle2 = [];
               _loc1_ = this.battle2.split(";");
               _loc2_ = 0;
               while(_loc2_ < _loc1_.length)
               {
                  if(_loc1_[_loc2_] != "")
                  {
                     this._battle2.push(AssetsURL.getAssetsUrl("skill/" + _loc1_[_loc2_] + ""));
                  }
                  _loc2_++;
               }
            }
         }
         return this._battle2;
      }
      
      public function getItemBattle2URL() : Object
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(this.battle2 && this.battle2 != "")
         {
            if(!this._battle2)
            {
               this._battle2 = [];
               _loc1_ = this.battle2.split(";");
               _loc2_ = 0;
               while(_loc2_ < _loc1_.length)
               {
                  if(_loc1_[_loc2_] != "")
                  {
                     this._battle2.push(AssetsURL.getAssetsUrl("item/" + _loc1_[_loc2_] + ""));
                  }
                  _loc2_++;
               }
            }
         }
         return this._battle2;
      }
      
      public function getItemURL() : String
      {
         return AssetsURL.getAssetsUrl("item/" + normal);
      }
      
      public function getSeedURL() : String
      {
         return AssetsURL.getAssetsUrl("item/" + battle);
      }
      
      public function getBuffBattleUrl() : String
      {
         return AssetsURL.getAssetsUrl("buff/" + battle);
      }
      
      public function getEquipURL() : String
      {
         return AssetsURL.getPropUrl(this.normal);
      }
      
      public function getPic50URL() : String
      {
         return AssetsURL.getPropUrl(this.icon50);
      }
      
      public function getEquipDropURL() : String
      {
         return AssetsURL.getPropUrl(this.battle);
      }
      
      public function getSoundUrl() : String
      {
         return AssetsURL.getAssetsUrl("music/" + sound + "");
      }
      
      public function getfashionUrl(param1:int) : String
      {
         var _loc2_:String = null;
         if(this.fashionUrl)
         {
            _loc2_ = AssetsURL.getAssetsUrl("man/" + param1 + "/equip/" + this.fashionUrl);
         }
         else if(this.fashionShareUrl)
         {
            _loc2_ = AssetsURL.getAssetsUrl(this.fashionShareUrl);
         }
         return _loc2_;
      }
   }
}

